using System;
using System.IO;
using System.IO.Compression;
using System.Threading.Tasks;
using Windows.Storage;
using Windows.Storage.AccessCache;
using Windows.Storage.Pickers;
using Windows.System;
using Windows.UI.Core;
using Windows.UI.Xaml;
using Windows.UI.Xaml.Controls;
using Windows.UI.Xaml.Input;

namespace GeometryDashXbox
{
    public sealed partial class MainPage : Page
    {
        private const string Token = "GeometryDashGameFolder";
        private StorageFolder _folder;
        private StorageFile _exe;

        public MainPage()
        {
            InitializeComponent();
            Loaded += async (s, e) =>
            {
                PlayButton.Focus(FocusState.Programmatic);
                if (!string.IsNullOrEmpty(App.StartupLog))
                    AppendStatus("ملاحظات إقلاع:" + App.StartupLog);
                await RestoreFolderAsync();
            };
            // Controller / keyboard / mouse: A or Enter = Play, Y = pick folder.
            // XY focus navigation handles D-pad/stick between the two buttons.
            KeyDown += async (s, e) =>
            {
                if (e.Key == VirtualKey.GamepadY) await PickFolderAsync();
            };
        }

        private void AppendStatus(string text)
        {
            if (string.IsNullOrWhiteSpace(text)) return;
            StatusText.Text = string.IsNullOrEmpty(StatusText.Text)
                ? text : StatusText.Text + "\n" + text;
        }

        private async Task RestoreFolderAsync()
        {
            try
            {
                if (!StorageApplicationPermissions.FutureAccessList.ContainsItem(Token))
                    return;
                _folder = await StorageApplicationPermissions.FutureAccessList.GetFolderAsync(Token);
                await ValidateAsync(showOk: true);
            }
            catch (Exception ex)
            {
                AppendStatus("تعذّرت استعادة مجلد اللعبة المحفوظ (" + ex.GetType().Name +
                             "). اختر المجلد من جديد.");
            }
        }

        private async Task<bool> ValidateAsync(bool showOk)
        {
            _exe = null;
            if (_folder == null) return false;
            FolderText.Text = "مجلد اللعبة: " + _folder.Path;

            var exe = await _folder.TryGetItemAsync("GeometryDash.exe") as StorageFile;
            if (exe == null)
            {
                AppendStatus("المجلد المختار لا يحتوي GeometryDash.exe. اختر مجلد اللعبة الرئيسي الذي فيه ملف التشغيل ومجلد Resources.");
                return false;
            }
            var resources = await _folder.TryGetItemAsync("Resources") as StorageFolder;
            if (resources == null)
            {
                AppendStatus("وجدت GeometryDash.exe لكن مجلد Resources ناقص. ارفع مجلد اللعبة كاملًا لا ملف التشغيل وحده.");
                return false;
            }
            _exe = exe;
            if (showOk)
                AppendStatus("ملفات اللعبة الأساسية موجودة: GeometryDash.exe ومجلد Resources.");
            return true;
        }

        private async Task PickFolderAsync()
        {
            try
            {
                var picker = new FolderPicker
                {
                    SuggestedStartLocation = PickerLocationId.ComputerFolder
                };
                picker.FileTypeFilter.Add("*");
                var folder = await picker.PickSingleFolderAsync();
                if (folder == null)
                {
                    AppendStatus("أُلغي اختيار المجلد.");
                    return;
                }
                _folder = folder;
                // Persistent permission so the folder survives restarts/updates.
                StorageApplicationPermissions.FutureAccessList.AddOrReplace(Token, folder);
                AppendStatus("حُفظ مجلد اللعبة: " + folder.Path);
                await ValidateAsync(showOk: true);
            }
            catch (Exception ex)
            {
                AppendStatus("فشل اختيار المجلد: " + ex.GetType().Name + " " + ex.Message);
            }
        }

        private async void PickButton_Click(object sender, RoutedEventArgs e)
        {
            await PickFolderAsync();
            PlayButton.Focus(FocusState.Programmatic);
        }

        private async void ZipButton_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                var picker = new FileOpenPicker
                {
                    SuggestedStartLocation = PickerLocationId.ComputerFolder
                };
                picker.FileTypeFilter.Add(".zip");
                var zip = await picker.PickSingleFileAsync();
                if (zip == null) { AppendStatus("أُلغي اختيار zip."); return; }

                AppendStatus("فك ضغط " + zip.Name + " داخل بيانات التطبيق...");
                var local = ApplicationData.Current.LocalFolder;
                var game = await local.CreateFolderAsync("Game", CreationCollisionOption.ReplaceExisting);
                using (var stream = await zip.OpenStreamForReadAsync())
                using (var archive = new ZipArchive(stream, ZipArchiveMode.Read))
                {
                    int count = 0;
                    foreach (var entry in archive.Entries)
                    {
                        if (string.IsNullOrEmpty(entry.Name)) continue;
                        // Guard against zip-slip paths.
                        var parts = entry.FullName.Replace('\\', '/').Split('/');
                        StorageFolder dir = game;
                        for (int i = 0; i < parts.Length - 1; i++)
                        {
                            if (parts[i] == ".." || parts[i] == "." || parts[i].Length == 0) continue;
                            dir = await dir.CreateFolderAsync(parts[i], CreationCollisionOption.OpenIfExists);
                        }
                        var file = await dir.CreateFileAsync(entry.Name, CreationCollisionOption.ReplaceExisting);
                        using (var src = entry.Open())
                        using (var dst = await file.OpenStreamForWriteAsync())
                        {
                            await src.CopyToAsync(dst);
                        }
                        count++;
                    }
                    AppendStatus("فُكّت " + count + " ملفًا.");
                }
                // Zip may contain the game folder itself or its contents.
                _folder = game;
                if (await game.TryGetItemAsync("GeometryDash.exe") == null)
                {
                    foreach (var sub in await game.GetFoldersAsync())
                    {
                        if (await sub.TryGetItemAsync("GeometryDash.exe") != null)
                        {
                            _folder = sub;
                            break;
                        }
                    }
                }
                StorageApplicationPermissions.FutureAccessList.AddOrReplace(Token, _folder);
                await ValidateAsync(showOk: true);
            }
            catch (Exception ex)
            {
                AppendStatus("فشل فك zip: " + ex.GetType().Name + " " + ex.Message);
            }
            PlayButton.Focus(FocusState.Programmatic);
        }

        private async void PlayButton_Click(object sender, RoutedEventArgs e)
        {
            if (_folder == null || _exe == null)
            {
                await PickFolderAsync();
                if (_exe == null) return;
            }
            if (!await ValidateAsync(showOk: false)) return;

            AppendStatus("محاولة تشغيل GeometryDash.exe من المجلد المختار...");
            try
            {
                bool launched = await Launcher.LaunchFileAsync(_exe);
                AppendStatus(launched
                    ? "قبل النظام طلب التشغيل."
                    : "رفض النظام تشغيل الملف. حدّ صريح: UWP على Xbox لا يستطيع تشغيل EXE ويندوز أصلي (Win32) داخل الحاوية، فاللانشر يجهّز المجلد ويتحقق منه لكنه لا يحوّل اللعبة إلى UWP.");
            }
            catch (Exception ex)
            {
                AppendStatus("فشل التشغيل: " + ex.GetType().Name + " " + ex.Message +
                             " — UWP على Xbox لا يشغّل EXE ويندوز أصليًا.");
            }
        }
    }
}
