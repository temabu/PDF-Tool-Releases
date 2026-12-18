using PdfSharp.Drawing;
using PdfSharp.Pdf;
using PdfSharp.Pdf.IO;

namespace PdfTool.App;

public static class CustomWatermarkPdf
{
    public static void Create(string sourcePdf, string text, string outputPdf)
    {
        using var source = PdfReader.Open(sourcePdf, PdfDocumentOpenMode.Import);
        if (source.Pages.Count == 0) throw new InvalidOperationException("The selected PDF has no pages.");

        var sourcePage = source.Pages[0];
        var width = sourcePage.Width.Point;
        var height = sourcePage.Height.Point;
        if (sourcePage.Elements.GetInteger("/Rotate") is 90 or 270)
            (width, height) = (height, width);
        if (width <= 0 || height <= 0)
            throw new InvalidOperationException("Could not determine the size of the first PDF page.");

        var aspect = Math.Max(width, height) / Math.Min(width, height);
        var angle = aspect >= 1.6 ? 28d : 40d;
        const double maxFontSize = 64;
        const double measurementFontSize = 100;
        const double safePageFraction = 0.85;

        using var document = new PdfDocument { Version = 14 };
        document.Options.NoCompression = true;
        var page = document.AddPage();
        page.Width = XUnit.FromPoint(width);
        page.Height = XUnit.FromPoint(height);

        using var graphics = XGraphics.FromPdfPage(page);
        var measurementFont = WatermarkPdf.CustomFont(measurementFontSize);
        var measured = graphics.MeasureString(text, measurementFont);
        var radians = angle * Math.PI / 180;
        var cosine = Math.Abs(Math.Cos(radians));
        var sine = Math.Abs(Math.Sin(radians));
        var rotatedWidth = cosine * measured.Width + sine * measured.Height;
        var rotatedHeight = sine * measured.Width + cosine * measured.Height;
        var fitScale = Math.Min(width * safePageFraction / rotatedWidth, height * safePageFraction / rotatedHeight);
        var fontSize = Math.Min(maxFontSize, measurementFontSize * fitScale);
        if (fontSize < 1)
            throw new InvalidOperationException("The custom watermark text is too long to fit on the first page.");

        var font = WatermarkPdf.CustomFont(fontSize);
        var textSize = graphics.MeasureString(text, font);
        var color = XColor.FromArgb(96, 125, 139);
        color.A = 0.24;
        var brush = new XSolidBrush(color);
        graphics.RotateAtTransform(-angle, new XPoint(width / 2, height / 2));
        graphics.DrawString(text, font, brush,
            new XRect((width - textSize.Width) / 2, (height - textSize.Height) / 2, textSize.Width, textSize.Height),
            XStringFormats.Center);
        WatermarkPdf.SaveUncompressed(document, outputPdf);
    }
}
