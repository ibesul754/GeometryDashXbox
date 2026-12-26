using System;
using Windows.ApplicationModel.Activation;
using Windows.UI.ViewManagement;
using Windows.UI.Xaml;
using Windows.UI.Xaml.Controls;

namespace GeometryDashXbox
{
    public sealed partial class App : Application
    {
        public static string StartupLog = "";
        public App()
        {
            InitializeComponent();
            UnhandledException += (s, e) =>
            {
                StartupLog += "\nUnhandled: " + e.Exception.GetType().Name + " " + e.Exception.Message;
                e.Handled = true;
            };
            try { ApplicationView.PreferredLaunchWindowingMode = ApplicationViewWindowingMode.FullScreen; }
            catch (Exception ex) { StartupLog += "\nPreferredLaunchWindowingMode: " + ex.GetType().Name; }
        }
        protected override void OnLaunched(LaunchActivatedEventArgs e)
        {
            var frame = Window.Current.Content as Frame;
            if (frame == null) { frame = new Frame(); Window.Current.Content = frame; }
            if (frame.Content == null) frame.Navigate(typeof(MainPage), e.Arguments);
            Window.Current.Activate();
            try { ApplicationView.GetForCurrentView().TryEnterFullScreenMode(); }
            catch (Exception ex) { StartupLog += "\nTryEnterFullScreenMode: " + ex.GetType().Name; }
        }
    }
}
