package com.basil.wariowaregold;

import android.app.Activity;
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
import android.os.Bundle;
import android.provider.DocumentsContract;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

// Portrait single-game launcher, WarioWare Gold themed.
// Play is the primary button; picking the game file lives in settings.
// Settings screen writes Azahar's config.ini directly (gold themed),
// forcing portrait stacked screens on every launch.
public class LaunchActivity extends Activity {
    private static final int PICK_GAME = 42;
    private static final int PICK_FOLDER = 43;
    private static final int AFTER_FOLDER_NONE = 0;
    private static final int AFTER_FOLDER_PICK_GAME = 1;
    private static final int AFTER_FOLDER_LAUNCH = 2;

    private static final int NAVY = Color.rgb(16, 32, 80);
    private static final int GOLD = Color.rgb(255, 193, 7);
    private static final int PINK = Color.rgb(255, 64, 160);
    private static final int CYAN = Color.rgb(0, 200, 255);

    private SharedPreferences prefs;
    private TextView status;
    private int afterFolder = AFTER_FOLDER_NONE;
    private Uri pendingLaunchUri;
    private FrameLayout root;
    private LinearLayout settingsRows;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        prefs = getSharedPreferences("warioware_gold", MODE_PRIVATE);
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
            String saved = prefs.getString("game_uri", null);
            if (saved == null) {
                // First run only: folder (once) then game file (once),
                // then straight into the game. Later launches never ask.
                pickGameFlow();
            } else {
                launchGame(Uri.parse(saved));
            }
        });
        LinearLayout.LayoutParams playLp = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, dp(84));
        panel.addView(play, playLp);

        Button settings = goldButton("⚙  الإعدادات", 20, PINK, Color.WHITE);
        settings.setOnClickListener(v -> showSettings());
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
        if (!hasCitraDirectory()) {
            status.setText("أول مرة فقط: اضغط العب وأنشئ مجلدًا سمّه WarioWareGold"
                + " لحفظ التخزينات، ثم اختر ملف اللعبة مرة واحدة");
            return;
        }
        status.setText(prefs.getString("game_uri", null) == null
            ? "اضغط العب واختر ملف اللعبة أول مرة فقط"
            : "اللعبة جاهزة — الشاشتان فوق بعض بالطول");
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
        TextView hint = label("تُحفظ مباشرة في إعدادات المحاكي — الشاشتان بالطول دائمًا",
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
        changeGame.setOnClickListener(v -> pickGameFlow());
        LinearLayout.LayoutParams cgLp = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, dp(58));
        cgLp.setMargins(0, dp(20), 0, 0);
        panel.addView(changeGame, cgLp);

        Button back = goldButton("▶ رجوع للعب", 22, GOLD, NAVY);
        back.setOnClickListener(v -> showHome());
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
            indexOf(new int[]{2, 3, 4}, prefs.getInt("opt_resolution", 2)),
            i -> saveOpt("opt_resolution", new int[]{2, 3, 4}[i]));
        // Graphics API
        addChoiceRow("محرك الرسوم", new String[]{"Vulkan", "OpenGL"},
            prefs.getInt("opt_graphics", 1) == 2 ? 0 : 1,
            i -> saveOpt("opt_graphics", i == 0 ? 2 : 1));
        // Async shaders
        addChoiceRow("تجميع الشيدرز", new String[]{"Async سريع", "عادي"},
            prefs.getInt("opt_async_shaders", 0) == 1 ? 0 : 1,
            i -> saveOpt("opt_async_shaders", i == 0 ? 1 : 0));
        // Audio stretching
        addChoiceRow("تمديد الصوت", new String[]{"مفعّل", "مطفأ"},
            prefs.getInt("opt_audio_stretch", 1) == 1 ? 0 : 1,
            i -> saveOpt("opt_audio_stretch", i == 0 ? 1 : 0));
        // Screen gap
        addChoiceRow("الفاصل بين الشاشتين", new String[]{"بدون", "صغير", "كبير"},
            prefs.getInt("opt_screen_gap", 0),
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
        applyConfig();
    }

    // ---------- config.ini ----------
    private SharedPreferences citraPrefs() {
        return getSharedPreferences(getPackageName() + "_preferences", MODE_PRIVATE);
    }

    private boolean hasCitraDirectory() {
        String dir = citraPrefs().getString("CITRA_DIRECTORY", "");
        if (dir == null || dir.trim().isEmpty()) return false;
        // A stale tree grant sends EmulationActivity into generic Azahar
        // setup (or worse); re-ask for the folder instead.
        for (android.content.UriPermission perm :
                getContentResolver().getPersistedUriPermissions()) {
            if (perm.isWritePermission()
                    && perm.getUri().toString().equals(dir)) return true;
        }
        return false;
    }

    // Writes our keys into <user dir>/config/config.ini, preserving the rest.
    // Portrait stacked screens are forced on every launch.
    private void applyConfig() {
        if (!hasCitraDirectory()) return;
        try {
            Uri tree = Uri.parse(citraPrefs().getString("CITRA_DIRECTORY", ""));
            String rootId = DocumentsContract.getTreeDocumentId(tree);
            String configDirId = findOrCreateDir(tree, rootId, "config");
            if (configDirId == null) return;
            String iniId = findChild(tree, configDirId, "config.ini");
            if (iniId == null) return; // native creates full config on first launch
            Uri iniUri = DocumentsContract.buildDocumentUriUsingTree(tree, iniId);

            Map<String, Map<String, String>> wanted = new LinkedHashMap<>();
            Map<String, String> renderer = new LinkedHashMap<>();
            renderer.put("graphics_api", String.valueOf(prefs.getInt("opt_graphics", 1)));
            renderer.put("resolution_factor",
                String.valueOf(prefs.getInt("opt_resolution", 2)));
            renderer.put("async_shader_compilation",
                prefs.getInt("opt_async_shaders", 0) == 1 ? "true" : "false");
            renderer.put("render_3d", "0");
            wanted.put("Renderer", renderer);
            Map<String, String> layout = new LinkedHashMap<>();
            layout.put("layout_option", "0");            // original: stacked vertical
            layout.put("screen_orientation", "1");       // portrait
            layout.put("portrait_layout_option", "0");   // top+bottom, full width
            layout.put("screen_gap",
                String.valueOf(new int[]{0, 12, 36}[prefs.getInt("opt_screen_gap", 0)]));
            wanted.put("Layout", layout);
            Map<String, String> audio = new LinkedHashMap<>();
            audio.put("enable_audio_stretching",
                prefs.getInt("opt_audio_stretch", 1) == 1 ? "true" : "false");
            wanted.put("Audio", audio);

            List<String> lines = new ArrayList<>();
            try (InputStream in = getContentResolver().openInputStream(iniUri);
                 BufferedReader r = new BufferedReader(new InputStreamReader(in))) {
                String line;
                while ((line = r.readLine()) != null) lines.add(line);
            } catch (Exception ignored) {
            }

            String section = "";
            List<String> out = new ArrayList<>();
            for (String line : lines) {
                String trimmed = line.trim();
                if (trimmed.startsWith("[") && trimmed.endsWith("]")) {
                    section = trimmed.substring(1, trimmed.length() - 1);
                    out.add(line);
                    continue;
                }
                int eq = trimmed.indexOf('=');
                if (eq > 0 && wanted.containsKey(section)) {
                    String key = trimmed.substring(0, eq).trim();
                    if (wanted.get(section).containsKey(key)) {
                        out.add(key + " = " + wanted.get(section).remove(key));
                        continue;
                    }
                }
                out.add(line);
            }
            for (Map.Entry<String, Map<String, String>> e : wanted.entrySet()) {
                if (e.getValue().isEmpty()) continue;
                out.add("[" + e.getKey() + "]");
                for (Map.Entry<String, String> kv : e.getValue().entrySet()) {
                    out.add(kv.getKey() + " = " + kv.getValue());
                }
            }
            StringBuilder sb = new StringBuilder();
            for (String line : out) sb.append(line).append("\n");
            try (OutputStream os = getContentResolver().openOutputStream(iniUri, "wt")) {
                if (os != null) os.write(sb.toString().getBytes("UTF-8"));
            }
        } catch (Exception ignored) {
            // Defaults in the APK are already portrait; config is a bonus.
        }
    }

    private String findChild(Uri tree, String parentId, String name) {
        Uri children = DocumentsContract.buildChildDocumentsUriUsingTree(tree, parentId);
        try (Cursor c = getContentResolver().query(children,
                new String[]{DocumentsContract.Document.COLUMN_DOCUMENT_ID,
                    DocumentsContract.Document.COLUMN_DISPLAY_NAME}, null, null, null)) {
            if (c != null) {
                while (c.moveToNext()) {
                    if (name.equals(c.getString(1))) return c.getString(0);
                }
            }
        } catch (Exception ignored) {
        }
        return null;
    }

    private String findOrCreateDir(Uri tree, String parentId, String name) {
        String existing = findChild(tree, parentId, name);
        if (existing != null) return existing;
        try {
            Uri created = DocumentsContract.createDocument(getContentResolver(),
                DocumentsContract.buildDocumentUriUsingTree(tree, parentId),
                DocumentsContract.Document.MIME_TYPE_DIR, name);
            return created == null ? null : DocumentsContract.getDocumentId(created);
        } catch (Exception e) {
            return null;
        }
    }

    // ---------- First-run picking ----------
    private void pickGameFlow() {
        if (hasCitraDirectory()) {
            pickGame();
        } else {
            afterFolder = AFTER_FOLDER_PICK_GAME;
            pendingLaunchUri = null;
            pickFolder();
        }
    }

    private void pickFolder() {
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT_TREE);
        intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION
            | Intent.FLAG_GRANT_WRITE_URI_PERMISSION
            | Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION
            | Intent.FLAG_GRANT_PREFIX_URI_PERMISSION);
        startActivityForResult(intent, PICK_FOLDER);
    }

    private void pickGame() {
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("*/*");
        intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION
            | Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION);
        startActivityForResult(intent, PICK_GAME);
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == PICK_FOLDER) {
            Uri folder = (resultCode == RESULT_OK && data != null) ? data.getData() : null;
            if (folder == null) {
                afterFolder = AFTER_FOLDER_NONE;
                pendingLaunchUri = null;
                Toast.makeText(this,
                    "اختر مجلدًا مرة واحدة (سمّه WarioWareGold)، ثم اضغط العب",
                    Toast.LENGTH_LONG).show();
                showHome();
                return;
            }
            try {
                getContentResolver().takePersistableUriPermission(folder,
                    Intent.FLAG_GRANT_READ_URI_PERMISSION
                        | Intent.FLAG_GRANT_WRITE_URI_PERMISSION);
            } catch (Exception ignored) {
            }
            citraPrefs().edit().putString("CITRA_DIRECTORY", folder.toString()).commit();
            applyConfig();
            int next = afterFolder;
            Uri pending = pendingLaunchUri;
            afterFolder = AFTER_FOLDER_NONE;
            pendingLaunchUri = null;
            if (next == AFTER_FOLDER_PICK_GAME) {
                pickGame();
            } else if (next == AFTER_FOLDER_LAUNCH && pending != null) {
                launchGame(pending);
            } else {
                showHome();
            }
            return;
        }
        if (requestCode == PICK_GAME && resultCode == RESULT_OK && data != null) {
            Uri uri = data.getData();
            if (uri != null) {
                try {
                    getContentResolver().takePersistableUriPermission(
                        uri, Intent.FLAG_GRANT_READ_URI_PERMISSION);
                } catch (Exception ignored) {
                }
                prefs.edit().putString("game_uri", uri.toString()).apply();
                launchGame(uri);
            }
        }
    }

    private boolean isReadable(Uri uri) {
        try (InputStream in = getContentResolver().openInputStream(uri)) {
            return in != null && in.read() != -1;
        } catch (Throwable e) {
            return false;
        }
    }

    private void launchGame(Uri uri) {
        if (!hasCitraDirectory()) {
            afterFolder = AFTER_FOLDER_LAUNCH;
            pendingLaunchUri = uri;
            pickFolder();
            return;
        }
        // Validate persisted permissions first: EmulationFragment opens the
        // file descriptor without catching SecurityException, so a stale
        // grant crashes the app on Play instead of asking again.
        if (!isReadable(uri)) {
            Toast.makeText(this, "انتهت صلاحية ملف اللعبة، اختره مرة ثانية",
                Toast.LENGTH_LONG).show();
            pickGame();
            return;
        }
        applyConfig();
        try {
            Intent intent = new Intent(Intent.ACTION_VIEW);
            intent.setClassName(getPackageName(),
                "org.citra.citra_emu.activities.EmulationActivity");
            intent.setData(uri);
            intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            intent.setClipData(android.content.ClipData.newRawUri("game", uri));
            startActivity(intent);
        } catch (Throwable e) {
            Toast.makeText(this, "تعذر تشغيل اللعبة، غيّر الملف من الإعدادات",
                Toast.LENGTH_LONG).show();
            showHome();
        }
    }
}
