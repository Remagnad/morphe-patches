package androidx.dynamicanimation.animation;

import android.os.Looper;
import android.util.AndroidRuntimeException;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public abstract class k implements a {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final e f1919m = new e("scaleX", 8);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final e f1920n = new e("scaleY", 9);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final e f1921o = new e("rotation", 10);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final e f1922p = new e("rotationX", 11);

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final e f1923q = new e("rotationY", 12);

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final e f1924r = new e("alpha", 2);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f1925a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f1926b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f1927c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f1928d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final o f1929e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f1930f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f1931g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f1932h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f1933i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f1934j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f1935k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f1936l;

    public k(p pVar) {
        this.f1925a = 0.0f;
        this.f1926b = Float.MAX_VALUE;
        this.f1927c = false;
        this.f1930f = false;
        this.f1931g = Float.MAX_VALUE;
        this.f1932h = -3.4028235E38f;
        this.f1933i = 0L;
        this.f1935k = new ArrayList();
        this.f1936l = new ArrayList();
        this.f1928d = null;
        this.f1929e = new f(pVar);
        this.f1934j = 1.0f;
    }

    public final void a(h hVar) {
        ArrayList arrayList = this.f1935k;
        if (arrayList.contains(hVar)) {
            return;
        }
        arrayList.add(hVar);
    }

    public final void b(i iVar) {
        if (this.f1930f) {
            throw new UnsupportedOperationException("Error: Update listeners must be added beforethe animation.");
        }
        ArrayList arrayList = this.f1936l;
        if (arrayList.contains(iVar)) {
            return;
        }
        arrayList.add(iVar);
    }

    public final void c() {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            throw new AndroidRuntimeException("Animations may only be canceled on the main thread");
        }
        if (this.f1930f) {
            d(true);
        }
    }

    public final void d(boolean z2) {
        ArrayList arrayList;
        int i6 = 0;
        this.f1930f = false;
        ThreadLocal threadLocal = d.f1908g;
        if (threadLocal.get() == null) {
            threadLocal.set(new d());
        }
        d dVar = (d) threadLocal.get();
        dVar.f1909a.remove(this);
        ArrayList arrayList2 = dVar.f1910b;
        int iIndexOf = arrayList2.indexOf(this);
        if (iIndexOf >= 0) {
            arrayList2.set(iIndexOf, null);
            dVar.f1914f = true;
        }
        this.f1933i = 0L;
        this.f1927c = false;
        while (true) {
            arrayList = this.f1935k;
            if (i6 >= arrayList.size()) {
                break;
            }
            if (arrayList.get(i6) != null) {
                ((h) arrayList.get(i6)).onAnimationEnd(this, z2, this.f1926b, this.f1925a);
            }
            i6++;
        }
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                return;
            }
            if (arrayList.get(size) == null) {
                arrayList.remove(size);
            }
        }
    }

    public final void e(float f10) {
        if (f10 <= 0.0f) {
            throw new IllegalArgumentException("Minimum visible change must be positive.");
        }
        this.f1934j = f10;
        h(f10 * 0.75f);
    }

    public final void f(float f10) {
        ArrayList arrayList;
        this.f1929e.setValue(this.f1928d, f10);
        int i6 = 0;
        while (true) {
            arrayList = this.f1936l;
            if (i6 >= arrayList.size()) {
                break;
            }
            if (arrayList.get(i6) != null) {
                ((i) arrayList.get(i6)).a(this, this.f1926b, this.f1925a);
            }
            i6++;
        }
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                return;
            }
            if (arrayList.get(size) == null) {
                arrayList.remove(size);
            }
        }
    }

    public final void g(float f10) {
        this.f1926b = f10;
        this.f1927c = true;
    }

    public abstract void h(float f10);

    public void i() {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            throw new AndroidRuntimeException("Animations may only be started on the main thread");
        }
        boolean z2 = this.f1930f;
        if (z2 || z2) {
            return;
        }
        this.f1930f = true;
        if (!this.f1927c) {
            this.f1926b = this.f1929e.getValue(this.f1928d);
        }
        float f10 = this.f1926b;
        if (f10 > this.f1931g || f10 < this.f1932h) {
            throw new IllegalArgumentException("Starting value need to be in between min value and max value");
        }
        ThreadLocal threadLocal = d.f1908g;
        if (threadLocal.get() == null) {
            threadLocal.set(new d());
        }
        d dVar = (d) threadLocal.get();
        ArrayList arrayList = dVar.f1910b;
        if (arrayList.size() == 0) {
            if (dVar.f1912d == null) {
                dVar.f1912d = new c(dVar.f1911c);
            }
            dVar.f1912d.n();
        }
        if (arrayList.contains(this)) {
            return;
        }
        arrayList.add(this);
    }

    public abstract boolean j(long j10);

    public k(Object obj, o oVar) {
        this.f1925a = 0.0f;
        this.f1926b = Float.MAX_VALUE;
        this.f1927c = false;
        this.f1930f = false;
        this.f1931g = Float.MAX_VALUE;
        this.f1932h = -3.4028235E38f;
        this.f1933i = 0L;
        this.f1935k = new ArrayList();
        this.f1936l = new ArrayList();
        this.f1928d = obj;
        this.f1929e = oVar;
        if (oVar != f1921o && oVar != f1922p && oVar != f1923q) {
            if (oVar == f1924r) {
                this.f1934j = 0.00390625f;
                return;
            } else if (oVar != f1919m && oVar != f1920n) {
                this.f1934j = 1.0f;
                return;
            } else {
                this.f1934j = 0.00390625f;
                return;
            }
        }
        this.f1934j = 0.1f;
    }
}
