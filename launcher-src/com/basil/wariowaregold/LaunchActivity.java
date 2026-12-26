package com.basil.wariowaregold;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.ParcelFileDescriptor;
import android.provider.DocumentsContract;
import android.provider.OpenableColumns;
import android.provider.Settings;
import android.util.AtomicFile;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

// Portrait single-game launcher, WarioWare Gold themed.
// Play is the primary button; picking the game file lives in settings.
// Settings screen writes Azahar's config.ini directly (gold themed),
// forcing portrait stacked screens on every launch.
public class LaunchActivity extends Activity {
    private static final int PICK_GAME = 42;
    private static final int PICK_FOLDER = 43;
    private static final int STORAGE_SETTINGS = 44;
    private static final int STORAGE_PERMISSION = 45;
    private static final String TAG = "WarioWareLaunch";
    private static final int READ = Intent.FLAG_GRANT_READ_URI_PERMISSION;
    private static final int WRITE = Intent.FLAG_GRANT_WRITE_URI_PERMISSION;
    private static final ExecutorService IO = Executors.newSingleThreadExecutor();

    private static final int NAVY = Color.rgb(16, 32, 80);
    private static final int GOLD = Color.rgb(255, 193, 7);
    private static final int PINK = Color.rgb(255, 64, 160);
    private static final int CYAN = Color.rgb(0, 200, 255);

    private SharedPreferences prefs;
    private TextView status;
    private boolean busy;
    private boolean launched;
    private boolean resumed;
    private Runnable onReturn;
    private Uri pendingFolder;
    private Uri pendingLaunchUri;
    private FrameLayout root;
    private LinearLayout settingsRows;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        prefs = getSharedPreferences("warioware_gold", MODE_PRIVATE);
        if (savedInstanceState != null) {
            pendingLaunchUri = savedInstanceState.getParcelable("pendingGame");
            pendingFolder = savedInstanceState.getParcelable("pendingFolder");
        }
        getWindow().getDecorView().setSystemUiVisibility(
            View.SYSTEM_UI_FLAG_FULLSCREEN | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY);
        root = new FrameLayout(this);
        root.setBackgroundColor(GOLD);
        try {
            InputStream in = getAssets().open("wwg_bg.jpg");
            Bitmap bg = BitmapFactory.decodeStream(in);
            in.close();
            if (bg != null) root.setBackground(new BitmapDrawable(getResources(), bg));
        } catch (Exception ignored) {
        }
        setContentView(root);
        showHome();
    }

    private int dp(int v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }

    private GradientDrawable rounded(int color, int radius, int strokeColor, int stroke) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(color);
        d.setCornerRadius(dp(radius));
        if (stroke > 0) d.setStroke(dp(stroke), strokeColor);
        return d;
    }

    private TextView label(String text, int size, int color) {
        TextView t = new TextView(this);
        t.setText(text);
        t.setTextSize(size);
        t.setTextColor(color);
        t.setTypeface(Typeface.DEFAULT_BOLD);
        t.setGravity(Gravity.CENTER);
        return t;
    }

    private Button goldButton(String text, int size, int bg, int fg) {
        Button b = new Button(this);
        b.setText(text);
        b.setTextSize(size);
        b.setTypeface(Typeface.DEFAULT_BOLD);
        b.setTextColor(fg);
        b.setBackground(rounded(bg, 40, Color.WHITE, 4));
        b.setPadding(dp(40), dp(14), dp(40), dp(14));
        return b;
    }

    // ---------- Home (portrait) ----------
    private void showHome() {
        root.removeAllViews();
        settingsRows = null;
        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setGravity(Gravity.CENTER_HORIZONTAL);
        col.setPadding(dp(28), dp(28), dp(28), dp(28));

        ImageView cover = new ImageView(this);
        try {
            InputStream in = getAssets().open("wwg_cover.jpg");
            cover.setImageBitmap(BitmapFactory.decodeStream(in));
            in.close();
        } catch (Exception ignored) {
        }
        cover.setScaleType(ImageView.ScaleType.FIT_CENTER);
        cover.setRotation(-2f);
        cover.setBackground(rounded(Color.WHITE, 18, NAVY, 6));
        cover.setPadding(dp(10), dp(10), dp(10), dp(10));
        col.addView(cover, new LinearLayout.LayoutParams(dp(300), dp(360)));

        LinearLayout panel = new LinearLayout(this);
        panel.setOrientation(LinearLayout.VERTICAL);
        panel.setGravity(Gravity.CENTER_HORIZONTAL);
        panel.setBackground(rounded(Color.argb(240, 16, 32, 80), 28, GOLD, 5));
        panel.setPadding(dp(32), dp(24), dp(32), dp(24));
        LinearLayout.LayoutParams panelLp = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        panelLp.setMargins(0, dp(24), 0, 0);

        panel.addView(label("WarioWare", 40, Color.WHITE));
        TextView gold = label("GOLD", 52, GOLD);
        gold.setLetterSpacing(0.25f);
        panel.addView(gold);
        panel.addView(label("300 لعبة مصغّرة!", 20, PINK));

        status = label("", 16, Color.WHITE);
        LinearLayout.LayoutParams stLp = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        stLp.setMargins(0, dp(14), 0, dp(14));
        panel.addView(status, stLp);

        Button play = goldButton("▶  العب", 34, GOLD, NAVY);
        play.setOnClickListener(v -> {
            if (busy) return;
            String saved = stringPref(prefs, "game_uri");
            begin(saved.isEmpty() ? null : Uri.parse(saved));
        });
        LinearLayout.LayoutParams playLp = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, dp(84));
        panel.addView(play, playLp);

        Button settings = goldButton("⚙  الإعدادات", 20, PINK, Color.WHITE);
        settings.setOnClickListener(v -> { if (!busy) showSettings(); });
        LinearLayout.LayoutParams setLp = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, dp(60));
        setLp.setMargins(0, dp(14), 0, 0);
        panel.addView(settings, setLp);

        col.addView(panel, panelLp);
        ScrollView scroll = new ScrollView(this);
        scroll.addView(col);
        root.addView(scroll, new FrameLayout.LayoutParams(
            FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        refreshStatus();
    }

    private void refreshStatus() {
        if (status == null) return;
        if (stringPref(citraPrefs(), "CITRA_DIRECTORY").isEmpty()) {
            status.setText("أول مرة فقط: اضغط العب وأنشئ مجلدًا سمّه WarioWareGold"
                + " لحفظ التخزينات، ثم اختر ملف اللعبة مرة واحدة");
            return;
        }
        status.setText(stringPref(prefs, "game_uri").isEmpty()
            ? "اضغط العب واختر ملف اللعبة أول مرة فقط"
            : "تم حفظ الاختيار. اضغط العب للتحقق والتشغيل");
    }

    // ---------- Settings (gold themed, writes config.ini) ----------
    private void showSettings() {
        root.removeAllViews();
        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(dp(24), dp(24), dp(24), dp(24));

        LinearLayout panel = new LinearLayout(this);
        panel.setOrientation(LinearLayout.VERTICAL);
        panel.setBackground(rounded(Color.argb(245, 16, 32, 80), 28, GOLD, 5));
        panel.setPadding(dp(28), dp(24), dp(28), dp(24));

        panel.addView(label("⚙ إعدادات WarioWare GOLD", 28, GOLD));
        TextView hint = label("تُطبّق الإعدادات عند بدء اللعبة",
            15, Color.WHITE);
        LinearLayout.LayoutParams hintLp = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        hintLp.setMargins(0, dp(8), 0, dp(18));
        panel.addView(hint, hintLp);

        settingsRows = new LinearLayout(this);
        settingsRows.setOrientation(LinearLayout.VERTICAL);
        panel.addView(settingsRows);
        buildSettingsRows();

        Button changeGame = goldButton("🎮 تغيير ملف اللعبة", 18, CYAN, NAVY);
        changeGame.setOnClickListener(v -> { if (!busy) begin(null); });
        LinearLayout.LayoutParams cgLp = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, dp(58));
        cgLp.setMargins(0, dp(20), 0, 0);
        panel.addView(changeGame, cgLp);

        Button back = goldButton("▶ رجوع للعب", 22, GOLD, NAVY);
        back.setOnClickListener(v -> { if (!busy) showHome(); });
        LinearLayout.LayoutParams backLp = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, dp(68));
        backLp.setMargins(0, dp(14), 0, 0);
        panel.addView(back, backLp);

        col.addView(panel, new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));
        ScrollView scroll = new ScrollView(this);
        scroll.addView(col);
        root.addView(scroll, new FrameLayout.LayoutParams(
            FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
    }

    private void buildSettingsRows() {
        settingsRows.removeAllViews();
        // Resolution
        addChoiceRow("الدقة الداخلية", new String[]{"2x", "3x", "4x"},
            indexOf(new int[]{2, 3, 4}, option("opt_resolution", 2)),
            i -> saveOpt("opt_resolution", new int[]{2, 3, 4}[i]));
        // Graphics API
        addChoiceRow("محرك الرسوم", new String[]{"Vulkan", "OpenGL"},
            option("opt_graphics", 1) == 2 ? 0 : 1,
            i -> saveOpt("opt_graphics", i == 0 ? 2 : 1));
        // Async shaders
        addChoiceRow("تجميع الشيدرز", new String[]{"Async سريع", "عادي"},
            option("opt_async_shaders", 0) == 1 ? 0 : 1,
            i -> saveOpt("opt_async_shaders", i == 0 ? 1 : 0));
        // Audio stretching
        addChoiceRow("تمديد الصوت", new String[]{"مفعّل", "مطفأ"},
            option("opt_audio_stretch", 1) == 1 ? 0 : 1,
            i -> saveOpt("opt_audio_stretch", i == 0 ? 1 : 0));
        // Screen gap
        addChoiceRow("الفاصل بين الشاشتين", new String[]{"بدون", "صغير", "كبير"},
            option("opt_screen_gap", 0),
            i -> saveOpt("opt_screen_gap", i));
    }

    private interface ChoiceListener { void onChoice(int index); }

    private int indexOf(int[] values, int v) {
        for (int i = 0; i < values.length; i++) if (values[i] == v) return i;
        return values.length - 1;
    }

    private void addChoiceRow(String title, String[] options, int selected,
                              ChoiceListener listener) {
        TextView t = label(title, 19, Color.WHITE);
        t.setGravity(Gravity.START);
        LinearLayout.LayoutParams tLp = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        tLp.setMargins(0, dp(14), 0, dp(8));
        settingsRows.addView(t, tLp);

        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        for (int i = 0; i < options.length; i++) {
            final int idx = i;
            boolean sel = i == selected;
            Button b = goldButton(options[i], 17, sel ? GOLD : Color.rgb(40, 60, 130),
                sel ? NAVY : Color.WHITE);
            b.setOnClickListener(v -> {
                if (busy) return;
                listener.onChoice(idx);
                buildSettingsRows();
            });
            LinearLayout.LayoutParams bLp = new LinearLayout.LayoutParams(0, dp(54), 1f);
            bLp.setMargins(dp(4), 0, dp(4), 0);
            row.addView(b, bLp);
        }
        settingsRows.addView(row);
    }

    private void saveOpt(String key, int value) {
        prefs.edit().putInt(key, value).apply();
    }

    // ---------- config.ini ----------
    private SharedPreferences citraPrefs() {
        return getSharedPreferences(getPackageName() + "_preferences", MODE_PRIVATE);
    }

    private static String stringPref(SharedPreferences store, String key) {
        Object value = store.getAll().get(key);
        return value instanceof String ? (String) value : "";
    }

    private int option(String key, int fallback) {
        Object value = prefs.getAll().get(key);
        if (!(value instanceof Integer)) return fallback;
        int n = (Integer)value;
        if ("opt_resolution".equals(key)) return n >= 2 && n <= 4 ? n : fallback;
        if ("opt_graphics".equals(key)) return n == 1 || n == 2 ? n : fallback;
        if ("opt_screen_gap".equals(key)) return n >= 0 && n <= 2 ? n : fallback;
        return n == 0 || n == 1 ? n : fallback;
    }

    private void applyConfig(File folder) throws IOException {
        File ini = new File(folder, "config/config.ini");
        if (!ini.isFile()) return; // Azahar creates its complete defaults first.
        if (!ini.getCanonicalPath().equals(ini.getAbsolutePath()) || ini.length() > 2097152)
            throw new IOException("Unexpected config path or size");
        String original = new String(Files.readAllBytes(ini.toPath()), StandardCharsets.UTF_8);
        if (original.isEmpty() || original.indexOf('\ufffd') >= 0)
            throw new IOException("Empty or unreadable config");
        Map<String, Map<String, String>> wanted = new LinkedHashMap<>();
        Map<String, String> renderer = new LinkedHashMap<>();
        renderer.put("graphics_api", String.valueOf(option("opt_graphics", 1)));
        renderer.put("resolution_factor",
            String.valueOf(option("opt_resolution", 2)));
        renderer.put("async_shader_compilation",
            option("opt_async_shaders", 0) == 1 ? "true" : "false");
        renderer.put("render_3d", "0");
        wanted.put("Renderer", renderer);
        Map<String, String> layout = new LinkedHashMap<>();
        layout.put("layout_option", "0");            // original: stacked vertical
        layout.put("screen_orientation", "1");       // portrait
        layout.put("portrait_layout_option", "0");   // top+bottom, full width
        layout.put("screen_gap",
            String.valueOf(LaunchChecks.gap(option("opt_screen_gap", 0))));
        wanted.put("Layout", layout);
        Map<String, String> audio = new LinkedHashMap<>();
        audio.put("enable_audio_stretching",
            option("opt_audio_stretch", 1) == 1 ? "true" : "false");
        wanted.put("Audio", audio);

        String updated = LaunchChecks.updateIni(original, wanted);
        if (updated.equals(original)) return;
        AtomicFile file = new AtomicFile(ini);
        FileOutputStream out = file.startWrite();
        try {
            out.write(updated.getBytes(StandardCharsets.UTF_8));
            file.finishWrite(out);
        } catch (IOException | RuntimeException e) {
            file.failWrite(out);
            throw e;
        }
    }

    @Override protected void onSaveInstanceState(Bundle out) {
        out.putParcelable("pendingGame", pendingLaunchUri);
        out.putParcelable("pendingFolder", pendingFolder);
        super.onSaveInstanceState(out);
    }

    @Override protected void onResume() {
        super.onResume();
        resumed = true;
        if (onReturn != null) {
            Runnable next = onReturn;
            onReturn = null;
            next.run();
            return;
        }
        if (launched) {
            launched = false;
            busy = false;
            refreshStatus();
        }
    }

    @Override protected void onPause() {
        resumed = false;
        super.onPause();
    }

    private void stopFlow(String message) {
        busy = false;
        pendingLaunchUri = pendingFolder = null;
        if (settingsRows != null && settingsRows.isAttachedToWindow()) showHome();
        refreshStatus();
        if (message != null) {
            status.setText(message);
            Toast.makeText(this, message, Toast.LENGTH_LONG).show();
        }
    }

    private void begin(Uri game) {
        busy = true;
        pendingLaunchUri = game;
        String saved = stringPref(citraPrefs(), "CITRA_DIRECTORY");
        pendingFolder = saved.isEmpty() ? null : Uri.parse(saved);
        if (!hasGrant(pendingFolder, true)) {
            pick(true);
        } else if (game == null || !hasGrant(game, false)) {
            pick(false);
        } else {
            prepare();
        }
    }

    private boolean hasGrant(Uri uri, boolean tree) {
        if (uri == null || !"content".equals(uri.getScheme())) return false;
        try {
            if (tree && !DocumentsContract.isTreeUri(uri)) return false;
            for (android.content.UriPermission grant : getContentResolver().getPersistedUriPermissions()) {
                if (uri.equals(grant.getUri()) && grant.isReadPermission()
                        && (!tree || grant.isWritePermission())) return true;
            }
        } catch (RuntimeException e) {
            report("grant", e);
        }
        return false;
    }

    private void pick(boolean folder) {
        busy = true;
        Intent request = new Intent(folder ? Intent.ACTION_OPEN_DOCUMENT_TREE : Intent.ACTION_OPEN_DOCUMENT);
        request.addFlags(READ | Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION);
        if (folder) request.addFlags(WRITE | Intent.FLAG_GRANT_PREFIX_URI_PERMISSION);
        else request.addCategory(Intent.CATEGORY_OPENABLE).setType("*/*");
        try {
            startActivityForResult(request, folder ? PICK_FOLDER : PICK_GAME);
        } catch (RuntimeException e) {
            report("picker", e);
            stopFlow("تعذّر فتح مدير الملفات. تأكد من تفعيل تطبيق الملفات.");
        }
    }

    @Override protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (request == STORAGE_SETTINGS) {
            resumeAfterPermission();
            return;
        }
        if (request != PICK_FOLDER && request != PICK_GAME) return;
        Uri chosen = result == RESULT_OK && data != null ? data.getData() : null;
        if (chosen == null) {
            stopFlow(null);
            return;
        }
        boolean folder = request == PICK_FOLDER;
        int required = folder ? READ | WRITE : READ;
        try {
            if ((data.getFlags() & required) != required || !"content".equals(chosen.getScheme()))
                throw new SecurityException("Missing provider grant");
            getContentResolver().takePersistableUriPermission(chosen, required);
            if (!hasGrant(chosen, folder)) throw new SecurityException("Not persisted");
        } catch (RuntimeException e) {
            report("persist", e);
            stopFlow("تعذّر حفظ الإذن. اختر من التخزين الداخلي عبر تطبيق الملفات.");
            return;
        }
        if (folder) {
            pendingFolder = chosen;
            if (!hasGrant(pendingLaunchUri, false)) {
                pick(false);
                return;
            }
        } else {
            pendingLaunchUri = chosen;
        }
        prepare();
    }

    private boolean checkGame(Uri game) throws IOException {
        String name = game.getLastPathSegment();
        try (Cursor cursor = getContentResolver().query(game,
                new String[]{OpenableColumns.DISPLAY_NAME}, null, null, null)) {
            if (cursor != null && cursor.moveToFirst()) name = cursor.getString(0);
        }
        ParcelFileDescriptor fd = getContentResolver().openFileDescriptor(game, "r");
        if (fd == null) return false;
        try (FileInputStream in = new ParcelFileDescriptor.AutoCloseInputStream(fd)) {
            return LaunchChecks.isGame(in.getChannel(), name);
        }
    }

    private File resolveFolder(Uri tree) throws Exception {
        Uri doc = DocumentsContract.buildDocumentUriUsingTree(tree, DocumentsContract.getTreeDocumentId(tree));
        try (Cursor c = getContentResolver().query(doc, new String[]{
                DocumentsContract.Document.COLUMN_MIME_TYPE, DocumentsContract.Document.COLUMN_FLAGS
        }, null, null, null)) {
            if (c == null || !c.moveToFirst()
                    || !DocumentsContract.Document.MIME_TYPE_DIR.equals(c.getString(0))
                    || (c.getInt(1) & DocumentsContract.Document.FLAG_DIR_SUPPORTS_CREATE) == 0)
                throw new IOException("No writable document tree");
        }
        // Vanilla 2126.2 resolves the SAF tree to a filesystem path in native code.
        // Use its @Keep method rather than guessing a mount point from the URI.
        Class<?> library = Class.forName("org.citra.citra_emu.NativeLibrary");
        String path = (String)library.getMethod("getNativePath", Uri.class).invoke(null, tree);
        if (path == null || !new File(path).isAbsolute()) throw new IOException("Unsupported tree");
        return new File(path).getCanonicalFile();
    }

    private void prepare() {
        final Uri folder = pendingFolder, game = pendingLaunchUri;
        if (!hasGrant(folder, true)) { pick(true); return; }
        if (!hasGrant(game, false)) { pick(false); return; }
        busy = true;
        status.setText("جارٍ التحقق من الملفات…");
        IO.execute(() -> {
            try {
                if (!checkGame(game)) {
                    post(() -> retry(false, "اختر ملف 3DS أو CCI أو CXI كاملًا من الجهاز. لا يمكن تشغيل CIA أو أرشيف مضغوط مباشرة."));
                    return;
                }
            } catch (Exception e) {
                report("game", e);
                post(() -> retry(false, "تعذّرت قراءة ملف اللعبة. اختر نسخة محلية متاحة للقراءة."));
                return;
            }
            try {
                File rootDir = resolveFolder(folder);
                if (!rootDir.isDirectory() || !rootDir.canRead() || !rootDir.canWrite()) {
                    post(() -> {
                        if (needsAccess()) explainAccess();
                        else retry(true, "تعذّرت الكتابة في مجلد البيانات. اختر مجلدًا محليًا متاحًا.");
                    });
                    return;
                }
                // Test native writes before passing the path to Azahar.
                try {
                    File probe = File.createTempFile(".wwg-", ".tmp", rootDir);
                    if (!probe.delete()) Log.w(TAG, "Could not remove storage probe");
                } catch (IOException | SecurityException e) {
                    if (!needsAccess()) throw e;
                    post(this::explainAccess);
                    return;
                }
                applyConfig(rootDir);
                post(() -> openEmulator(folder, game));
            } catch (ReflectiveOperationException | LinkageError e) {
                report("vanilla", e);
                post(() -> stopFlow("تعذّر تحميل مكوّنات Azahar. تحقق من نسخة التطبيق."));
            } catch (Exception e) {
                report("folder", e);
                post(() -> retry(true, "تعذّر فتح مجلد البيانات أو إعداداته. تحقق من المساحة واختر مجلدًا محليًا صالحًا."));
            }
        });
    }

    private void post(Runnable task) {
        runOnUiThread(() -> {
            if (isFinishing() || isDestroyed()) return;
            if (resumed) task.run();
            else onReturn = task;
        });
    }

    private void retry(boolean folder, String reason) {
        new AlertDialog.Builder(this).setMessage(reason)
            .setPositiveButton("إعادة الاختيار", (dialog, which) -> pick(folder))
            .setNegativeButton("رجوع", (dialog, which) -> stopFlow(reason))
            .setOnCancelListener(dialog -> stopFlow(reason)).show();
    }

    private boolean needsAccess() {
        return Build.VERSION.SDK_INT >= 30 ? !Environment.isExternalStorageManager()
            : checkSelfPermission(android.Manifest.permission.WRITE_EXTERNAL_STORAGE)
              != android.content.pm.PackageManager.PERMISSION_GRANTED;
    }

    private void explainAccess() {
        new AlertDialog.Builder(this)
            .setMessage("لم يتمكن Azahar Vanilla من الكتابة مباشرة في المجلد. يمكنك اختيار مجلد آخر أو فتح إعدادات إذن التخزين. على أندرويد 11 وأحدث يتيح هذا الإذن الوصول إلى جميع الملفات المشتركة، وليس مجلد اللعبة فقط.")
            .setPositiveButton("إعدادات الإذن", (dialog, which) -> {
                try {
                    if (Build.VERSION.SDK_INT >= 30) {
                        Intent intent = new Intent(Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                            Uri.parse("package:" + getPackageName()));
                        startActivityForResult(intent, STORAGE_SETTINGS);
                    } else {
                        requestPermissions(new String[]{android.Manifest.permission.WRITE_EXTERNAL_STORAGE},
                            STORAGE_PERMISSION);
                    }
                } catch (RuntimeException e) {
                    report("settings", e);
                    stopFlow("تعذّر فتح إعدادات التخزين. اختر مجلدًا آخر.");
                }
            })
            .setNeutralButton("تغيير المجلد", (dialog, which) -> pick(true))
            .setNegativeButton("إلغاء", (dialog, which) -> stopFlow(null))
            .setOnCancelListener(dialog -> stopFlow(null)).show();
    }

    @Override public void onRequestPermissionsResult(int code, String[] permissions, int[] results) {
        super.onRequestPermissionsResult(code, permissions, results);
        if (code == STORAGE_PERMISSION) resumeAfterPermission();
    }

    private void resumeAfterPermission() {
        if (needsAccess()) stopFlow("لم يتوفر إذن الكتابة. يمكنك اختيار مجلد آخر.");
        else prepare();
    }

    private void openEmulator(Uri folder, Uri game) {
        String old = stringPref(citraPrefs(), "CITRA_DIRECTORY");
        boolean changed = !folder.toString().equals(old);
        try {
            if (!hasGrant(folder, true) || !hasGrant(game, false)) {
                stopFlow("تغيّر إذن الوصول. اضغط العب لإعادة الاختيار.");
                return;
            }
            // Same entry points used by EmulationActivity.ensureUserDirectoryReady().
            // Initialization can fail synchronously well before startActivity().
            Class<?> init = Class.forName("org.citra.citra_emu.utils.DirectoryInitialization");
            boolean ready = (Boolean)init.getMethod("areCitraDirectoriesReady").invoke(null);
            if (changed && ready) {
                init.getMethod("resetCitraDirectoryState").invoke(init.getField("INSTANCE").get(null));
                ready = false;
            }
            if (changed && !citraPrefs().edit().putString("CITRA_DIRECTORY", folder.toString()).commit())
                throw new IOException("Cannot save directory");
            if (!ready) {
                init.getMethod("start").invoke(null);
                if (!(Boolean)init.getMethod("areCitraDirectoriesReady").invoke(null))
                    throw new IOException("Directory not ready");
            }
        } catch (Exception | LinkageError e) {
            report("initialization", e);
            if (changed) citraPrefs().edit().putString("CITRA_DIRECTORY", old).apply();
            retry(true, "تعذّرت تهيئة مجلد Azahar. اختر مجلد بيانات قابلًا للكتابة.");
            return;
        }
        try {
            // The Vanilla fragment owns the fd for the full emulation lifetime.
            Intent intent = new Intent(Intent.ACTION_VIEW, game);
            intent.setClassName(getPackageName(), "org.citra.citra_emu.activities.EmulationActivity");
            intent.addFlags(READ);
            intent.setClipData(android.content.ClipData.newRawUri("game", game));
            startActivity(intent);
            launched = true;
            prefs.edit().putString("game_uri", game.toString()).apply();
            pendingLaunchUri = pendingFolder = null;
        } catch (RuntimeException | LinkageError e) {
            report("launch", e);
            stopFlow("تعذّر فتح شاشة المحاكي. تحقق من تثبيت التطبيق.");
        }
    }

    private static void report(String stage, Throwable error) {
        Throwable cause = error.getCause() == null ? error : error.getCause();
        Log.e(TAG, stage + ": " + cause.getClass().getSimpleName());
    }
}
