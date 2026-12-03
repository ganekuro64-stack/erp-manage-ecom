param(
    [Parameter(Mandatory=$true)][string]$InputDir,
    [Parameter(Mandatory=$true)][string]$OutputDir,
    [string]$Filter = "*.jpg"
)

Add-Type -AssemblyName System.Drawing

$csharp = @"
using System;
using System.Drawing;
using System.Drawing.Imaging;
using System.Drawing.Drawing2D;

public class EyeTracker {
    public class Metrics {
        public string FileName;
        public double DesignAttentionPct;
        public double PropDistractionPct;
        public double DesignInternalContrast;
        public double DesignColorPop;
        public double PeakDesignX;
        public double PeakDesignY;
        public double PeakGlobalX;
        public double PeakGlobalY;
    }

    private static Color JetColor(double v) {
        v = Math.Max(0.0, Math.Min(1.0, v));
        double r = Math.Min(1.0, Math.Max(0.0, 1.5 - Math.Abs(4.0 * v - 3.0)));
        double g = Math.Min(1.0, Math.Max(0.0, 1.5 - Math.Abs(4.0 * v - 2.0)));
        double b = Math.Min(1.0, Math.Max(0.0, 1.5 - Math.Abs(4.0 * v - 1.0)));
        return Color.FromArgb((int)(r * 255), (int)(g * 255), (int)(b * 255));
    }

    public static Metrics AnalyzeAndRender(string imgPath, out Bitmap heatmapBmp, out Bitmap mobileCard) {
        using (Bitmap orig = new Bitmap(imgPath)) {
            int N = 160;
            double[,] L = new double[N, N];
            double[,] RG = new double[N, N];
            double[,] BY = new double[N, N];

            using (Bitmap small = new Bitmap(orig, new Size(N, N))) {
                for (int y = 0; y < N; y++) {
                    for (int x = 0; x < N; x++) {
                        Color c = small.GetPixel(x, y);
                        double r = c.R / 255.0, g = c.G / 255.0, b = c.B / 255.0;
                        L[x, y] = 0.299 * r + 0.587 * g + 0.114 * b;
                        RG[x, y] = Math.Abs(r - g);
                        BY[x, y] = Math.Abs(0.5 * (r + g) - b);
                    }
                }
            }

            // Compute integral images for fast multi-scale center-surround (Itti-Koch approximation)
            double[,] intL = new double[N + 1, N + 1];
            double[,] intRG = new double[N + 1, N + 1];
            double[,] intBY = new double[N + 1, N + 1];
            for (int y = 0; y < N; y++) {
                for (int x = 0; x < N; x++) {
                    intL[x + 1, y + 1] = L[x, y] + intL[x, y + 1] + intL[x + 1, y] - intL[x, y];
                    intRG[x + 1, y + 1] = RG[x, y] + intRG[x, y + 1] + intRG[x + 1, y] - intRG[x, y];
                    intBY[x + 1, y + 1] = BY[x, y] + intBY[x, y + 1] + intBY[x + 1, y] - intBY[x, y];
                }
            }

            Func<double[,], int, int, int, double> boxAvg = (integ, cx, cy, rad) => {
                int x1 = Math.Max(0, cx - rad), y1 = Math.Max(0, cy - rad);
                int x2 = Math.Min(N - 1, cx + rad), y2 = Math.Min(N - 1, cy + rad);
                double area = (x2 - x1 + 1) * (y2 - y1 + 1);
                double sum = integ[x2 + 1, y2 + 1] - integ[x1, y2 + 1] - integ[x2 + 1, y1] + integ[x1, y1];
                return sum / area;
            };

            double[,] sal = new double[N, N];
            int[] surrounds = new int[] { 6, 14, 28 };
            for (int y = 1; y < N - 1; y++) {
                for (int x = 1; x < N - 1; x++) {
                    // Local gradient / spatial edge energy
                    double gx = L[x + 1, y] - L[x - 1, y];
                    double gy = L[x, y + 1] - L[x, y - 1];
                    double edge = Math.Sqrt(gx * gx + gy * gy);

                    double csL = 0, csC = 0;
                    double fineL = boxAvg(intL, x, y, 2);
                    double fineRG = boxAvg(intRG, x, y, 2);
                    double fineBY = boxAvg(intBY, x, y, 2);
                    foreach (int r in surrounds) {
                        csL += Math.Abs(fineL - boxAvg(intL, x, y, r));
                        csC += Math.Abs(fineRG - boxAvg(intRG, x, y, r)) + Math.Abs(fineBY - boxAvg(intBY, x, y, r));
                    }

                    // Foveal center bias (human gaze starts near center of product card)
                    double dx = (x / (double)N - 0.5) / 0.38;
                    double dy = (y / (double)N - 0.48) / 0.38;
                    double centerBias = 0.55 + 0.45 * Math.Exp(-0.5 * (dx * dx + dy * dy));

                    sal[x, y] = (0.38 * csL + 0.34 * csC + 0.48 * edge) * centerBias;
                }
            }

            // Smooth saliency map (foveal Gaussian-like box blur)
            double[,] intSal = new double[N + 1, N + 1];
            for (int y = 0; y < N; y++)
                for (int x = 0; x < N; x++)
                    intSal[x + 1, y + 1] = sal[x, y] + intSal[x, y + 1] + intSal[x + 1, y] - intSal[x, y];

            double[,] smooth = new double[N, N];
            double maxSal = 1e-9, minSal = 1e9;
            for (int y = 0; y < N; y++) {
                for (int x = 0; x < N; x++) {
                    double v = boxAvg(intSal, x, y, 6);
                    smooth[x, y] = v;
                    if (v > maxSal) maxSal = v;
                    if (v < minSal) minSal = v;
                }
            }

            double totalHighSal = 1e-9, designSal = 0, propSal = 0;
            double peakGlobal = -1, pgx = 0.5, pgy = 0.5;
            double peakDesign = -1, pdx = 0.5, pdy = 0.44;

            // Design ROI on front crown (3/4 cap framing): x in [0.27, 0.67], y in [0.31, 0.58]
            // Stool/Prop lower glare ROI: y in [0.64, 0.96]
            double sumDesignL = 0, sumDesignL2 = 0, sumDesignColor = 0;
            int cntDesign = 0;

            for (int y = 0; y < N; y++) {
                for (int x = 0; x < N; x++) {
                    double norm = (smooth[x, y] - minSal) / (maxSal - minSal + 1e-9);
                    smooth[x, y] = norm;
                    double weight = Math.Pow(norm, 2.2); // Suprathreshold fixation probability
                    totalHighSal += weight;

                    double nx = x / (double)N, ny = y / (double)N;
                    if (norm > peakGlobal) { peakGlobal = norm; pgx = nx; pgy = ny; }

                    if (nx >= 0.27 && nx <= 0.67 && ny >= 0.31 && ny <= 0.58) {
                        designSal += weight;
                        if (norm > peakDesign) { peakDesign = norm; pdx = nx; pdy = ny; }
                        double l255 = L[x, y] * 255.0;
                        sumDesignL += l255;
                        sumDesignL2 += l255 * l255;
                        sumDesignColor += (RG[x, y] + BY[x, y]) * 255.0;
                        cntDesign++;
                    }
                    if (ny >= 0.64 && ny <= 0.96) {
                        propSal += weight;
                    }
                }
            }

            double meanL = sumDesignL / Math.Max(1, cntDesign);
            double stdL = Math.Sqrt(Math.Max(0, sumDesignL2 / Math.Max(1, cntDesign) - meanL * meanL));

            // Render overlay heatmap at 360x360
            int outSz = 360;
            heatmapBmp = new Bitmap(outSz, outSz);
            using (Graphics g = Graphics.FromImage(heatmapBmp)) {
                g.InterpolationMode = InterpolationMode.HighQualityBicubic;
                g.SmoothingMode = SmoothingMode.AntiAlias;
                g.DrawImage(orig, 0, 0, outSz, outSz);

                using (Bitmap overlay = new Bitmap(N, N)) {
                    for (int y = 0; y < N; y++) {
                        for (int x = 0; x < N; x++) {
                            double v = smooth[x, y];
                            int alpha = (int)(Math.Pow(v, 1.35) * 185 + 25);
                            Color jc = JetColor(Math.Pow(v, 1.15));
                            overlay.SetPixel(x, y, Color.FromArgb(Math.Min(215, alpha), jc.R, jc.G, jc.B));
                        }
                    }
                    g.DrawImage(overlay, 0, 0, outSz, outSz);
                }

                // Draw #1 Global Fixation crosshair
                int gx1 = (int)(pgx * outSz), gy1 = (int)(pgy * outSz);
                using (Pen p = new Pen(Color.White, 2.5f)) {
                    g.DrawEllipse(p, gx1 - 12, gy1 - 12, 24, 24);
                }
                using (SolidBrush b = new SolidBrush(Color.FromArgb(220, 20, 20, 20))) {
                    g.FillRectangle(b, gx1 + 10, gy1 - 12, 28, 18);
                }
                using (Font f = new Font("Arial", 9, FontStyle.Bold)) {
                    g.DrawString("#1", f, Brushes.Yellow, gx1 + 13, gy1 - 11);
                }
            }

            // Render 180x180 Etsy mobile search card
            mobileCard = new Bitmap(180, 180);
            using (Graphics gm = Graphics.FromImage(mobileCard)) {
                gm.InterpolationMode = InterpolationMode.HighQualityBicubic;
                gm.DrawImage(orig, 0, 0, 180, 180);
            }

            return new Metrics {
                FileName = System.IO.Path.GetFileName(imgPath),
                DesignAttentionPct = Math.Round(designSal * 100.0 / totalHighSal, 1),
                PropDistractionPct = Math.Round(propSal * 100.0 / totalHighSal, 1),
                DesignInternalContrast = Math.Round(stdL, 1),
                DesignColorPop = Math.Round(sumDesignColor / Math.Max(1, cntDesign), 1),
                PeakDesignX = Math.Round(pdx, 2),
                PeakDesignY = Math.Round(pdy, 2),
                PeakGlobalX = Math.Round(pgx, 2),
                PeakGlobalY = Math.Round(pgy, 2)
            };
        }
    }
}
"@

Add-Type -TypeDefinition $csharp -ReferencedAssemblies System.Drawing

if (!(Test-Path $OutputDir)) { New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null }

$files = Get-ChildItem -Path $InputDir -Filter $Filter | Sort-Object LastWriteTime
if ($files.Count -eq 0) {
    Write-Error "No matching files found."
    exit 1
}

$results = @()
$heatmaps = @()
$mobiles = @()
$originals = @()

foreach ($f in $files) {
    $hm = $null
    $mc = $null
    $m = [EyeTracker]::AnalyzeAndRender($f.FullName, [ref]$hm, [ref]$mc)
    $results += $m
    $heatmaps += $hm
    $mobiles += $mc
    $origThumb = New-Object System.Drawing.Bitmap(360, 360)
    $go = [System.Drawing.Graphics]::FromImage($origThumb)
    $go.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $src = [System.Drawing.Bitmap]::FromFile($f.FullName)
    $go.DrawImage($src, 0, 0, 360, 360)
    $src.Dispose()
    $go.Dispose()
    $originals += $origThumb
}

# Build Composite Heatmap Board (2 columns of pairs: Original + Heatmap per item)
[int]$n = $results.Count
$cols = 2
$rows = [int][Math]::Ceiling($n / 2.0)
$pairW = 740
$pairH = 405
$boardW = $cols * $pairW + 30
$boardH = $rows * $pairH + 60

$board = New-Object System.Drawing.Bitmap($boardW, $boardH)
$gb = [System.Drawing.Graphics]::FromImage($board)
$gb.Clear([System.Drawing.Color]::FromArgb(18, 20, 24))
$titleFont = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
$labelFont = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
$gb.DrawString("ETSY EYE-TRACKING SALIENCY AUDIT (First-3s Gaze Fixation Heatmap & ROI Attention Share)", $titleFont, [System.Drawing.Brushes]::White, 20, 15)

for ($i = 0; $i -lt $n; $i++) {
    $r = [int][Math]::Floor($i / $cols)
    $c = $i % $cols
    $bx = 20 + $c * $pairW
    $by = 55 + $r * $pairH
    $m = $results[$i]

    $gb.DrawImage($originals[$i], $bx, $by + 28, 350, 350)
    $gb.DrawImage($heatmaps[$i], $bx + 360, $by + 28, 350, 350)

    $caption = "Sample #$($i+1) | Design Focus: $($m.DesignAttentionPct)% | Stool Glare Distraction: $($m.PropDistractionPct)% | Internal Contrast: $($m.DesignInternalContrast)"
    $brush = if ($m.DesignAttentionPct -ge 36 -and $m.DesignInternalContrast -ge 25) { [System.Drawing.Brushes]::LightGreen } else { [System.Drawing.Brushes]::Gold }
    $gb.DrawString($caption, $labelFont, $brush, $bx, $by + 5)
}

$heatmapOut = Join-Path $OutputDir "eye_tracking_heatmap_grid.png"
$board.Save($heatmapOut, [System.Drawing.Imaging.ImageFormat]::Png)
$gb.Dispose()
$board.Dispose()

# Build Etsy Mobile 2-Column Search Simulation (realistic 180px phone width cards)
$mobRows = [int][Math]::Ceiling($n / 2.0)
$mobW = 410
$mobH = $mobRows * 235 + 55
$mobBoard = New-Object System.Drawing.Bitmap($mobW, $mobH)
$gm2 = [System.Drawing.Graphics]::FromImage($mobBoard)
$gm2.Clear([System.Drawing.Color]::White)
$mobTitle = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$mobPrice = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Regular)
$gm2.DrawString("Etsy Mobile App Search View (180px Thumbnail Test)", $mobTitle, [System.Drawing.Brushes]::Black, 15, 14)

for ($i = 0; $i -lt $n; $i++) {
    $r = [int][Math]::Floor($i / 2)
    $c = $i % 2
    $mx = 15 + $c * 195
    $my = 45 + $r * 235
    $gm2.DrawImage($mobiles[$i], $mx, $my, 180, 180)
    $gm2.DrawString("Custom Embroidered Vintage Cap...", $mobPrice, [System.Drawing.Brushes]::DimGray, $mx, $my + 184)
    $gm2.DrawString("USD 34.90  ★ 4.9 (128)", $mobTitle, [System.Drawing.Brushes]::Black, $mx, $my + 201)
}

$mobOut = Join-Path $OutputDir "etsy_mobile_180px_grid.png"
$mobBoard.Save($mobOut, [System.Drawing.Imaging.ImageFormat]::Png)
$gm2.Dispose()
$mobBoard.Dispose()

foreach ($b in $heatmaps) { $b.Dispose() }
foreach ($b in $mobiles) { $b.Dispose() }
foreach ($b in $originals) { $b.Dispose() }

$results | ConvertTo-Json -Depth 3
