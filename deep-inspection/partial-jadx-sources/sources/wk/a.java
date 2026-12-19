package wk;

import android.content.Context;
import android.util.Log;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static volatile a f25068g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f25069a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public e f25070b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public g f25071c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public i f25072d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public j f25073e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public m f25074f;

    public a(Context context) {
        this.f25069a = context;
        Log.i("Edge.CocktailBarApplication", "initManager");
        this.f25070b = (e) a(0);
        g gVar = (g) a(4);
        this.f25071c = gVar;
        e eVar = this.f25070b;
        i iVar = (i) a(1);
        iVar.f25095f = eVar;
        iVar.f25096g = gVar;
        this.f25072d = iVar;
        this.f25073e = (j) a(2);
        this.f25074f = (m) a(3);
        this.f25070b.c();
        this.f25071c.getClass();
        this.f25072d.getClass();
        this.f25073e.getClass();
        m mVar = this.f25074f;
        if (mVar.f25112e != null) {
            return;
        }
        k kVar = new k(mVar);
        mVar.f25112e = kVar;
        mVar.f25111d.registerDisplayListener(kVar, null);
    }

    public static e b(Context context) {
        return c(context).f25070b;
    }

    public static a c(Context context) {
        if (f25068g == null) {
            synchronized (a.class) {
                if (f25068g == null) {
                    f25068g = new a(context);
                }
            }
        }
        return f25068g;
    }

    public static g d(Context context) {
        return c(context).f25071c;
    }

    public static i e(Context context) {
        return c(context).f25072d;
    }

    public static j f(Context context) {
        return c(context).f25073e;
    }

    public static void g() {
        synchronized (a.class) {
            f25068g = null;
        }
    }

    public final f a(int i6) {
        Context context = this.f25069a;
        if (i6 == 0) {
            return new e(context);
        }
        if (i6 == 1) {
            return new i(context);
        }
        if (i6 == 2) {
            return new j();
        }
        if (i6 == 3) {
            return new m(context);
        }
        if (i6 == 4) {
            return new g(context);
        }
        throw new IllegalArgumentException("createManager : id is invalid. ");
    }
}
