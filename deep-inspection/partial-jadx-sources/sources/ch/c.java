package ch;

import android.os.Build;
import android.util.Log;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final boolean f4606a = "eng".equals(Build.TYPE);

    public static void a(String str, String str2) {
        if (!f4606a || str2 == null) {
            return;
        }
        Log.d("[SCLIB_2.4.0]".concat(str), str2);
    }

    public static void b(String str, String str2, Exception exc) {
        Locale locale = Locale.US;
        Object[] objArr = new Object[2];
        objArr[0] = str2;
        objArr[1] = exc == null ? "" : Log.getStackTraceString(exc);
        Log.e("[SCLIB_2.4.0]SCLOUD_ERR-".concat(str), String.format(locale, "%s %s", objArr));
    }

    public static void c(String str, String str2) {
        if (str2 != null) {
            Log.i("[SCLIB_2.4.0]".concat(str), str2);
        }
    }
}
