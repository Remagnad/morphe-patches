package f;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import java.lang.ref.WeakReference;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public abstract class w {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final s0 f10110e = new s0(new t0(0), 0);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final int f10111h = -100;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static Boolean f10112i = null;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static boolean f10113j = false;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static Object f10114k = null;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static Context f10115l = null;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final androidx.collection.c f10116m = new androidx.collection.c();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final Object f10117n = new Object();

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final Object f10118o = new Object();

    public static Object b() {
        Context context;
        Object obj = f10114k;
        if (obj != null) {
            return obj;
        }
        if (f10115l == null) {
            Iterator it = f10116m.iterator();
            while (it.hasNext()) {
                w wVar = (w) ((WeakReference) it.next()).get();
                if (wVar != null && (context = ((l0) wVar).f10044q) != null) {
                    f10115l = context;
                    break;
                }
            }
        }
        Context context2 = f10115l;
        if (context2 != null) {
            f10114k = context2.getSystemService("locale");
        }
        return f10114k;
    }

    public static boolean e(Context context) {
        if (f10112i == null) {
            try {
                int i6 = r0.f10098e;
                Bundle bundle = context.getPackageManager().getServiceInfo(new ComponentName(context, (Class<?>) r0.class), q0.a() | 128).metaData;
                if (bundle != null) {
                    f10112i = Boolean.valueOf(bundle.getBoolean("autoStoreLocales"));
                }
            } catch (PackageManager.NameNotFoundException unused) {
                Log.d("AppCompatDelegate", "Checking for metadata for AppLocalesMetadataHolderService : Service not found");
                f10112i = Boolean.FALSE;
            }
        }
        return f10112i.booleanValue();
    }

    public static void j(w wVar) {
        synchronized (f10117n) {
            Iterator it = f10116m.iterator();
            while (it.hasNext()) {
                w wVar2 = (w) ((WeakReference) it.next()).get();
                if (wVar2 == wVar || wVar2 == null) {
                    it.remove();
                }
            }
        }
    }

    public abstract void a(View view, ViewGroup.LayoutParams layoutParams);

    public abstract void c();

    public abstract void d();

    public abstract void f();

    public abstract void g();

    public abstract void i();

    public abstract boolean l(int i6);

    public abstract void m(int i6);

    public abstract void n(View view);

    public abstract void o(View view, ViewGroup.LayoutParams layoutParams);

    public abstract void p(CharSequence charSequence);

    public abstract j.c q(j.b bVar);
}
