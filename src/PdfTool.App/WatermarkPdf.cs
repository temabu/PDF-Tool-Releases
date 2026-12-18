using System.Reflection;
using PdfSharp.Drawing;
using PdfSharp.Fonts;
using PdfSharp.Pdf;
using PdfSharp.Pdf.IO;

namespace PdfTool.App;

internal static class WatermarkPdf
{
    const string CustomFamily = "DejaVu Sans";
    const string CustomFace = "DejaVuSans-Bold";
    const string CustomResource = "PdfTool.App.Fonts.DejaVuSans-Bold.ttf";
    const string CaptionFamily = "Arial";
    const string CaptionFace = "Arial-Regular";
    static readonly Lazy<byte[]> CustomFontData = new(LoadCustomFont);
    static readonly Lazy<byte[]> CaptionFontData = new(() =>
        File.ReadAllBytes(Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.Fonts), "arial.ttf")));

    static WatermarkPdf() => GlobalFontSettings.FontResolver = new WatermarkFontResolver();

    public static XFont CustomFont(double size) => CreateFont(CustomFamily, size, XFontStyleEx.Bold);

    public static XFont CaptionFont() => CreateFont(CaptionFamily, 8, XFontStyleEx.Regular);

    static XFont CreateFont(string family, double size, XFontStyleEx style) =>
        new(family, size, style, new XPdfFontOptions(PdfFontEncoding.Unicode, PdfFontEmbedding.TryComputeSubset));

    public static void SaveUncompressed(PdfDocument document, string outputPdf)
    {
        using var buffer = new MemoryStream();
        document.Save(buffer, false);
        buffer.Position = 0;
        using var template = PdfReader.Open(buffer, PdfDocumentOpenMode.Modify);
        template.Options.NoCompression = true;
        template.Options.CompressContentStreams = false;
        // Font streams ignore NoCompression during creation in PDFsharp 6.2.4.
        foreach (var item in template.Internals.GetAllObjects())
            if (item is PdfDictionary dictionary && dictionary.Stream is not null &&
                dictionary.Stream.IsFiltered() && !dictionary.Stream.TryUncompress())
                throw new InvalidOperationException("Could not decode the generated watermark PDF stream.");
        template.Save(outputPdf);
    }

    static byte[] LoadCustomFont()
    {
        using var stream = Assembly.GetExecutingAssembly().GetManifestResourceStream(CustomResource)
            ?? throw new InvalidOperationException("The bundled DejaVu Sans Bold font resource is missing.");
        using var buffer = new MemoryStream();
        stream.CopyTo(buffer);
        return buffer.ToArray();
    }

    sealed class WatermarkFontResolver : IFontResolver
    {
        public FontResolverInfo? ResolveTypeface(string familyName, bool bold, bool italic)
        {
            if (familyName.Equals(CustomFamily, StringComparison.OrdinalIgnoreCase) && bold && !italic)
                return new FontResolverInfo(CustomFace);
            if (familyName.Equals(CaptionFamily, StringComparison.OrdinalIgnoreCase) && !bold && !italic)
                return new FontResolverInfo(CaptionFace);
            return null;
        }

        public byte[]? GetFont(string faceName) => faceName switch
        {
            CustomFace => CustomFontData.Value,
            CaptionFace => CaptionFontData.Value,
            _ => null
        };
    }
}
