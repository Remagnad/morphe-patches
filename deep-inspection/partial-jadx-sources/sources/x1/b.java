package x1;

import android.os.Build;
import android.util.Log;
import dn.n;
import gi.k;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final boolean f25136a;

    /* JADX WARN: Code duplicated, block: B:6:0x0035  */
    static {
        boolean z2;
        String str = Build.TYPE;
        k.l(str, "TYPE");
        Locale locale = Locale.ROOT;
        k.l(locale, "ROOT");
        String lowerCase = str.toLowerCase(locale);
        k.l(lowerCase, "this as java.lang.String).toLowerCase(locale)");
        if (!n.h0(lowerCase, "debug", false)) {
            k.l(str, "TYPE");
            k.l(locale, "ROOT");
            String lowerCase2 = str.toLowerCase(locale);
            k.l(lowerCase2, "this as java.lang.String).toLowerCase(locale)");
            z2 = k.d(lowerCase2, "eng");
        }
        f25136a = z2;
    }

    public static final void a(a aVar, String str) {
        k.m(aVar, "<this>");
        k.m(str, "msg");
        if (f25136a) {
            Log.d("SeslAppPicker[1.0.43-sesl6]." + aVar.getLogTag(), str);
        }
    }

    public static final void b(a aVar, String str) {
        k.m(aVar, "<this>");
        k.m(str, "msg");
        Log.e("SeslAppPicker[1.0.43-sesl6]." + aVar.getLogTag(), str);
    }

    public static final void c(a aVar, String str) {
        k.m(aVar, "<this>");
        k.m(str, "msg");
        Log.i("SeslAppPicker[1.0.43-sesl6]." + aVar.getLogTag(), str);
    }

    public static final void d(a aVar, String str) {
        k.m(aVar, "<this>");
        k.m(str, "msg");
        Log.w("SeslAppPicker[1.0.43-sesl6]." + aVar.getLogTag(), str);
    }
}
