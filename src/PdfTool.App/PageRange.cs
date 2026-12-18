using System.Text.RegularExpressions;

namespace PdfTool.App;

public static class PageRange
{
    static readonly Regex Token = new(
        @"^(?:(?<a>r?\d+|z)(?:-(?<b>r?\d+|z))?)(?::(?<f>odd|even))?$|^(?<f2>odd|even)$",
        RegexOptions.IgnoreCase | RegexOptions.Compiled);

    // Expands a spec such as "1-3,7,r2,10-z,odd" into ordered 1-based pages.
    // 'z' is the last page, 'rN' counts from the end, descending ranges are kept descending.
    public static List<int> Expand(string spec, int total)
    {
        if (total < 1) throw new FormatException("The file has no pages.");
        if (string.IsNullOrWhiteSpace(spec))
            return Enumerable.Range(1, total).ToList();

        var pages = new List<int>();
        foreach (var raw in spec.Replace(" ", "").Split(',', StringSplitOptions.RemoveEmptyEntries))
        {
            var m = Token.Match(raw);
            if (!m.Success) throw new FormatException($"'{raw}' is not a valid page selection.");

            List<int> part;
            if (m.Groups["f2"].Success)
            {
                part = Enumerable.Range(1, total).ToList();
                Filter(part, m.Groups["f2"].Value);
            }
            else
            {
                var from = Resolve(m.Groups["a"].Value, total, raw);
                var to = m.Groups["b"].Success ? Resolve(m.Groups["b"].Value, total, raw) : from;
                part = from <= to
                    ? Enumerable.Range(from, to - from + 1).ToList()
                    : Enumerable.Range(to, from - to + 1).Reverse().ToList();
                if (m.Groups["f"].Success) Filter(part, m.Groups["f"].Value);
            }
            pages.AddRange(part);
        }
        if (pages.Count == 0) throw new FormatException("No pages were selected.");
        return pages;
    }

    public static List<int> Complement(IEnumerable<int> selected, int total)
    {
        var set = selected.ToHashSet();
        return Enumerable.Range(1, total).Where(p => !set.Contains(p)).ToList();
    }

    static void Filter(List<int> pages, string kind)
    {
        var odd = kind.Equals("odd", StringComparison.OrdinalIgnoreCase);
        pages.RemoveAll(p => (p % 2 == 1) != odd);
    }

    static int Resolve(string t, int total, string raw)
    {
        t = t.ToLowerInvariant();
        int n = t == "z" ? total
              : t[0] == 'r' ? total - int.Parse(t[1..]) + 1
              : int.Parse(t);
        if (n < 1 || n > total)
            throw new FormatException($"'{raw}' is outside the document (1-{total}).");
        return n;
    }
}
