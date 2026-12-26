package com.basil.wariowaregold;

import java.io.RandomAccessFile;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.Map;

public final class LaunchChecksTest {
    static int tests;
    private static void check(boolean value, String message) {
        if (!value) throw new AssertionError(message);
        tests++;
    }

    static Map<String,Map<String,String>> settings() {
        Map<String,Map<String,String>> m = new LinkedHashMap<>();
        Map<String,String> renderer = new LinkedHashMap<>();
        renderer.put("graphics_api","1");
        renderer.put("resolution_factor","2");
        m.put("Renderer",renderer);
        Map<String,String> layout = new LinkedHashMap<>();
        layout.put("screen_gap","12");
        m.put("Layout",layout);
        return m;
    }

    public static void main(String[] args) throws Exception {
        // Only synthetic headers. No game, keys, application assets or emulator required.
        Path temp = Files.createTempFile("wwg-test-", ".bin");
        try (RandomAccessFile f = new RandomAccessFile(temp.toFile(), "rw")) {
            check(!LaunchChecks.isGame(f.getChannel(), "file.3ds"), "empty");
            f.setLength(32768);
            check(!LaunchChecks.isGame(f.getChannel(), "file.3ds"), "bad signature");
            f.seek(256);
            f.writeBytes("NCSD");
            f.writeInt(Integer.reverseBytes(8192)); // bigger than trimmed card
            f.seek(0x120);
            f.writeInt(Integer.reverseBytes(32));
            f.writeInt(Integer.reverseBytes(32));
            check(LaunchChecks.isGame(f.getChannel(), "CARD.3DS"), "trimmed card");
            check(LaunchChecks.isGame(f.getChannel(), "game.cci"), "cci");
            check(!LaunchChecks.isGame(f.getChannel(), "copied.CIA"), "CIA");
            check(!LaunchChecks.isGame(f.getChannel(), "archive.zip"), "archive");
            f.setLength(32000);
            check(!LaunchChecks.isGame(f.getChannel(), "card.3ds"), "truncated partition");
            f.seek(0x124);
            f.writeInt(-1);
            check(!LaunchChecks.isGame(f.getChannel(), "card.3ds"), "unsigned overflow");
            f.seek(256);
            f.writeBytes("NCCH");
            f.writeInt(Integer.reverseBytes(48));
            check(LaunchChecks.isGame(f.getChannel(), "file.cxi"), "cxi");
            f.setLength(22000);
            check(!LaunchChecks.isGame(f.getChannel(), "file.cxi"), "short cxi");
        } finally {
            Files.deleteIfExists(temp);
        }
        check(LaunchChecks.gap(-1)==0 && LaunchChecks.gap(999)==0, "gap bounds");
        check(LaunchChecks.gap(1)==12 && LaunchChecks.gap(2)==36, "gaps");
        String before = "[Renderer]\r\ngraphics_api = 2\r\n; keep\r\n[Other]\r\nkeep=ok\r\n";
        String after = LaunchChecks.updateIni(before, settings());
        check(after.contains("graphics_api = 1\r\n; keep\r\nresolution_factor = 2\r\n[Other]"), "merge");
        check(after.contains("[Other]\r\nkeep=ok\r\n[Layout]\r\nscreen_gap = 12"), "preserve");
        check(after.equals(LaunchChecks.updateIni(after, settings())), "idempotent");
        check(LaunchChecks.updateIni("", settings()).isEmpty(), "empty ini");
        check(LaunchChecks.updateIni("invalid", settings()).equals("invalid"), "malformed ini");
        System.out.println(tests+" checks passed");
    }
}
