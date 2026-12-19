package com.android.systemui.plugins.log;

import gi.k;

/* JADX INFO: loaded from: classes.dex */
public interface TableLogBufferBase {

    public static final class DefaultImpls {
        public static void logChange(TableLogBufferBase tableLogBufferBase, String str, String str2, String str3) {
            k.m(str, "prefix");
            k.m(str2, "columnName");
            tableLogBufferBase.logChange(str, str2, str3, false);
        }

        public static void logChange(TableLogBufferBase tableLogBufferBase, String str, String str2, boolean z2) {
            k.m(str, "prefix");
            k.m(str2, "columnName");
            tableLogBufferBase.logChange(str, str2, z2, false);
        }

        public static void logChange(TableLogBufferBase tableLogBufferBase, String str, String str2, Integer num) {
            k.m(str, "prefix");
            k.m(str2, "columnName");
            tableLogBufferBase.logChange(str, str2, num, false);
        }
    }

    void logChange(String str, String str2, Integer num);

    void logChange(String str, String str2, Integer num, boolean z2);

    void logChange(String str, String str2, String str3);

    void logChange(String str, String str2, String str3, boolean z2);

    void logChange(String str, String str2, boolean z2);

    void logChange(String str, String str2, boolean z2, boolean z3);
}
