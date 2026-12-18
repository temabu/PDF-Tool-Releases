using PdfSharp.Drawing;
using PdfSharp.Pdf;
using PdfSharp.Pdf.IO;
using QRCoder;

namespace PdfTool.App;

public static class QrWatermarkPdf
{
    public static void Create(string sourcePdf, int pageNumber, string url, string position, string size, string outputPdf)
    {
        using var source = PdfReader.Open(sourcePdf, PdfDocumentOpenMode.Import);
        if (pageNumber < 1 || pageNumber > source.Pages.Count)
            throw new ArgumentOutOfRangeException(nameof(pageNumber), "The selected page does not exist.");

        var sourcePage = source.Pages[pageNumber - 1];
        var crop = sourcePage.EffectiveCropBoxReadOnly;
        var width = crop.Width;
        var height = crop.Height;
        if (sourcePage.Rotate is 90 or 270)
            (width, height) = (height, width);
        if (width <= 0 || height <= 0)
            throw new InvalidOperationException("Could not determine the size of the selected PDF page.");

        var fraction = size switch
        {
            "small" => 0.05,
            "medium" => 0.10,
            "large" => 0.15,
            _ => throw new ArgumentException("Select a valid QR code size.", nameof(size))
        };
        var shorterSide = Math.Min(width, height);
        var side = shorterSide * fraction;
        var margin = shorterSide * 0.02;
        using var generator = new QRCodeGenerator();
        using var code = generator.CreateQrCode(url, QRCodeGenerator.ECCLevel.M);
        var modules = code.ModuleMatrix;
        var cell = side / modules.Count;

        using var document = new PdfDocument { Version = 14 };
        document.Options.NoCompression = true;
        document.Options.CompressContentStreams = false;
        var page = document.AddPage();
        page.Width = XUnit.FromPoint(width);
        page.Height = XUnit.FromPoint(height);
        using (var graphics = XGraphics.FromPdfPage(page))
        {
            const string caption = "[Weblink to latest version]";
            const double gap = 2;
            var font = WatermarkPdf.CaptionFont();
            var textSize = graphics.MeasureString(caption, font);
            var blockWidth = Math.Max(side, textSize.Width);
            var blockHeight = side + gap + textSize.Height;
            if (blockWidth + 2 * margin > width || blockHeight + 2 * margin > height)
                throw new InvalidOperationException("The selected page is too small for the QR code and its caption.");
            var (blockX, y) = position switch
            {
                "top-left" => (margin, margin),
                "top-right" => (width - margin - blockWidth, margin),
                "bottom-left" => (margin, height - margin - blockHeight),
                "bottom-right" => (width - margin - blockWidth, height - margin - blockHeight),
                "centre" => ((width - blockWidth) / 2, (height - side) / 2),
                _ => throw new ArgumentException("Select a valid QR code position.", nameof(position))
            };
            if (y + blockHeight > height)
                throw new InvalidOperationException("The selected page is too small for the QR code and its caption.");
            var x = blockX + (blockWidth - side) / 2;
            graphics.DrawRectangle(XBrushes.White, blockX, y, blockWidth, blockHeight);
            for (var row = 0; row < modules.Count; row++)
                for (var column = 0; column < modules.Count; column++)
                    if (modules[row][column])
                        graphics.DrawRectangle(XBrushes.Black, x + column * cell, y + row * cell, cell, cell);
            graphics.DrawString(caption, font, XBrushes.Black,
                new XRect(blockX, y + side + gap, blockWidth, textSize.Height), XStringFormats.TopCenter);
        }
        WatermarkPdf.SaveUncompressed(document, outputPdf);
    }
}
