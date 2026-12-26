package com.basil.wariowaregold;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.channels.FileChannel;
import java.util.Locale;
import java.util.Map;

/** Pure Java checks shared by the Android entry point and host regression tests. */
final class LaunchChecks {
    private LaunchChecks() {}

    static int gap(int index) {
        return index == 1 ? 12 : index == 2 ? 36 : 0;
    }

    // A streamed provider can return a readable first byte but no seekable file.
    // Vanilla passes an open descriptor to native code which requires random access.
    static boolean isGame(FileChannel file, String displayName) throws IOException {
        String name = displayName == null ? "" : displayName.toLowerCase(Locale.ROOT);
        if (name.endsWith(".cia") || name.endsWith(".zip") || name.endsWith(".7z")
                || name.endsWith(".rar") || name.endsWith(".apk")) return false;
        long size = file.size();
        if (size < 0x4000) return false;
        ByteBuffer header = ByteBuffer.allocate(0x200).order(ByteOrder.LITTLE_ENDIAN);
        file.position(0);
        while (header.hasRemaining()) {
            if (file.read(header) <= 0) return false;
        }
        int signature = header.getInt(0x100);
        if (signature == 0x4843434e) { // NCCH (CXI)
            long units = Integer.toUnsignedLong(header.getInt(0x104));
            return units > 0 && units <= size / 512;
        }
        if (signature != 0x4453434e) return false; // NCSD (CCI/3DS)
        // Trimmed cards may be shorter than the declared media size.
        long start = Integer.toUnsignedLong(header.getInt(0x120));
        long count = Integer.toUnsignedLong(header.getInt(0x124));
        return start > 0 && count > 0 && start + count <= size / 512;
    }

    // Keep unknown settings/comments intact. Never fabricate an INI after a failed read.
    static String updateIni(String input, Map<String, Map<String, String>> wanted) {
        String newline = input.contains("\r\n") ? "\r\n" : "\n";
        StringBuilder result = new StringBuilder();
        String section = "";
        boolean found = false;
        for (String line : input.split("\\r?\\n", -1)) {
            String trimmed = line.trim();
            if (trimmed.startsWith("[") && trimmed.endsWith("]")) {
                appendRemaining(result, wanted.remove(section), newline);
                section = trimmed.substring(1, trimmed.length()-1);
                found |= wanted.containsKey(section);
            }
            int eq = trimmed.indexOf('=');
            Map<String,String> values = wanted.get(section);
            if (values != null && eq > 0) {
                String key = trimmed.substring(0, eq).trim();
                String value = values.remove(key);
                if (value != null) line = key + " = " + value;
            }
            result.append(line).append(newline);
        }
        if (!found) return input;
        result.setLength(result.length() - newline.length());
        if (!result.toString().endsWith(newline)) result.append(newline);
        appendRemaining(result, wanted.remove(section), newline);
        for (Map.Entry<String,Map<String,String>> extra : wanted.entrySet()) {
            result.append('[').append(extra.getKey()).append(']').append(newline);
            appendRemaining(result, extra.getValue(), newline);
        }
        return result.toString();
    }

    private static void appendRemaining(StringBuilder result, Map<String,String> values, String newline) {
        if (values == null) return;
        for (Map.Entry<String,String> entry : values.entrySet())
            result.append(entry.getKey()).append(" = ").append(entry.getValue()).append(newline);
    }
}
