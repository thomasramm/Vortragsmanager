using System;
using System.Diagnostics;
using System.Globalization;
using System.IO;
using System.Net;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Documents;
using System.Windows.Media;
using Vortragsmanager.DataModels;

namespace Vortragsmanager.Module
{
    internal static class News
    {
        private const string Url = "https://raw.githubusercontent.com/thomasramm/Vortragsmanager/master/news.md";
        private const string DateFormat = "yyyy-MM-dd";

        public static async Task ShowAsync(Window owner)
        {
            try
            {
                var content = await Task.Run(Download);
                if (!owner.IsVisible || string.IsNullOrWhiteSpace(content))
                    return;

                using (var reader = new StringReader(content))
                {
                    var date = reader.ReadLine().Trim();
                    if (!DateTime.TryParseExact(date, DateFormat, CultureInfo.InvariantCulture,
                        DateTimeStyles.None, out var published))
                        return;

                    if (DateTime.TryParseExact(DataContainer.ConfirmedNewsDate, DateFormat,
                        CultureInfo.InvariantCulture, DateTimeStyles.None, out var confirmed)
                        && published <= confirmed)
                        return;

                    var body = reader.ReadToEnd().Trim();
                    if (body.Length > 0 && ShowDialog(owner, body))
                        DataContainer.ConfirmedNewsDate = date;
                }
            }
            catch (Exception ex)
            {
                Log.Error(nameof(News), ex.Message);
            }
        }

        private static string Download()
        {
            var request = WebRequest.CreateHttp(Url);
            request.Timeout = 5000;
            request.ReadWriteTimeout = 5000;
            using (var response = request.GetResponse())
            using (var reader = new StreamReader(response.GetResponseStream(), Encoding.UTF8))
            {
                var buffer = new char[32769];
                var count = reader.ReadBlock(buffer, 0, buffer.Length);
                return count < buffer.Length ? new string(buffer, 0, count) : null;
            }
        }

        private static bool ShowDialog(Window owner, string body)
        {
            var dialog = new DevExpress.Xpf.Core.ThemedWindow
            {
                Owner = owner,
                Title = "Neuigkeiten zum Vortragsmanager",
                WindowStartupLocation = WindowStartupLocation.CenterOwner,
                Width = 620,
                Height = 580,
                MaxWidth = SystemParameters.WorkArea.Width,
                MaxHeight = SystemParameters.WorkArea.Height,
                ShowInTaskbar = false
            };
            dialog.SetResourceReference(Control.BackgroundProperty, "Background");
            dialog.SetResourceReference(Control.ForegroundProperty, "TextColor");
            var layout = new DockPanel { Margin = new Thickness(22) };
            var footer = new DockPanel { Margin = new Thickness(0, 16, 0, 0) };
            var hide = new CheckBox { Content = "Nicht mehr anzeigen", VerticalAlignment = VerticalAlignment.Center };
            hide.SetResourceReference(Control.ForegroundProperty, "TextColor");
            var close = new Button { Content = "Schließen", IsDefault = true, IsCancel = true, Padding = new Thickness(18, 6, 18, 6) };
            DockPanel.SetDock(close, Dock.Right);
            footer.Children.Add(close);
            footer.Children.Add(hide);
            DockPanel.SetDock(footer, Dock.Bottom);
            layout.Children.Add(footer);

            var paragraphs = new StackPanel();
            foreach (var line in body.Split('\n'))
            {
                var text = line.Trim();
                if (text.Length > 0)
                    paragraphs.Children.Add(FormatLine(text));
            }
            layout.Children.Add(new ScrollViewer { Content = paragraphs, VerticalScrollBarVisibility = ScrollBarVisibility.Auto });
            dialog.Content = layout;
            dialog.ShowDialog();
            return hide.IsChecked == true;
        }

        private static TextBlock FormatLine(string text)
        {
            var block = new TextBlock
            {
                TextWrapping = TextWrapping.Wrap,
                FontSize = 15,
                Margin = new Thickness(0, 0, 10, 12)
            };
            block.SetResourceReference(TextBlock.ForegroundProperty, "TextColor");
            if (text.StartsWith("# ") || text.StartsWith("## "))
            {
                block.FontSize = text.StartsWith("# ") ? 23 : 18;
                block.FontWeight = FontWeights.SemiBold;
                text = text.TrimStart('#', ' ');
            }

            foreach (var part in Regex.Split(text, @"(\*\*[^*]+\*\*|\[[^\]]+\]\([^)]+\))"))
            {
                if (part.StartsWith("**") && part.EndsWith("**") && part.Length > 4)
                    block.Inlines.Add(new Bold(new Run(part.Substring(2, part.Length - 4))));
                else
                {
                    var match = Regex.Match(part, @"^\[([^\]]+)\]\(([^)]+)\)$");
                    if (match.Success && Uri.TryCreate(match.Groups[2].Value, UriKind.Absolute, out var uri)
                        && (uri.Scheme == Uri.UriSchemeHttps || uri.Scheme == Uri.UriSchemeMailto))
                    {
                        var link = new Hyperlink(new Run(match.Groups[1].Value)) { NavigateUri = uri };
                        link.SetResourceReference(TextElement.ForegroundProperty, "TextHighlight");
                        link.RequestNavigate += (sender, args) =>
                        {
                            try
                            {
                                Process.Start(new ProcessStartInfo(args.Uri.AbsoluteUri) { UseShellExecute = true });
                            }
                            catch (System.ComponentModel.Win32Exception)
                            {
                                MessageBox.Show("Link konnte nicht geöffnet werden.\n" + args.Uri);
                            }
                        };
                        block.Inlines.Add(link);
                    }
                    else
                        block.Inlines.Add(new Run(part));
                }
            }
            return block;
        }
    }
}
