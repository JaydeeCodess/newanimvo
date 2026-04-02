Add-Type -AssemblyName System.Drawing
$img = [System.Drawing.Image]::FromFile("IMG_6005.JPG")
$bitmap = New-Object System.Drawing.Bitmap 32,32
$graphics = [System.Drawing.Graphics]::FromImage($bitmap)
$graphics.DrawImage($img, 0, 0, 32, 32)
$bitmap.Save("favicon.png", [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bitmap.Dispose()
$img.Dispose()