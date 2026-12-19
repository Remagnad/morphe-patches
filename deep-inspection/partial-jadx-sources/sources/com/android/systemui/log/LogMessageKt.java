package com.android.systemui.log;

import android.icu.text.SimpleDateFormat;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import gi.k;
import java.io.PrintWriter;
import java.util.Arrays;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class LogMessageKt {
    private static final SimpleDateFormat DATE_FORMAT = new SimpleDateFormat("MM-dd HH:mm:ss.SSS", Locale.US);

    public static final SimpleDateFormat getDATE_FORMAT() {
        return DATE_FORMAT;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void printLikeLogcat(PrintWriter printWriter, String str, String str2, String str3, String str4) {
        printWriter.print(str);
        printWriter.print(" ");
        printWriter.print(str2);
        printWriter.print(" ");
        printWriter.print(str3);
        printWriter.print(": ");
        printWriter.println(str4);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void printLikeLogcat(PrintWriter printWriter, String str, String str2, String str3, String str4, long j10, Character ch2) {
        printWriter.print(str);
        printWriter.print(" ");
        if (j10 > 0) {
            String str5 = String.format(Locale.US, "%5d ", Arrays.copyOf(new Object[]{Long.valueOf(j10)}, 1));
            k.l(str5, "format(locale, format, *args)");
            printWriter.print(str5);
        }
        printWriter.print(str2);
        printWriter.print(" ");
        printWriter.print(str3);
        if (ch2 != null) {
            printWriter.print(ch2.charValue());
        } else {
            printWriter.print(PairAppsItem.DELIMITER_USER_ID);
        }
        printWriter.print(" ");
        printWriter.println(str4);
    }
}
