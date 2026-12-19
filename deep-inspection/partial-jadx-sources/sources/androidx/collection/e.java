package androidx.collection;

import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LinkedHashMap f1415a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1416b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f1417c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f1418d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1419e;

    public e(int i6) {
        if (i6 <= 0) {
            throw new IllegalArgumentException("maxSize <= 0");
        }
        this.f1417c = i6;
        this.f1415a = new LinkedHashMap(0, 0.75f, true);
    }

    public void a(boolean z2, Object obj, Object obj2, Object obj3) {
    }

    public final Object b(Object obj) {
        if (obj == null) {
            throw new NullPointerException("key == null");
        }
        synchronized (this) {
            Object obj2 = this.f1415a.get(obj);
            if (obj2 != null) {
                this.f1418d++;
                return obj2;
            }
            this.f1419e++;
            return null;
        }
    }

    public final Object c(Object obj, Object obj2) {
        Object objPut;
        if (obj == null || obj2 == null) {
            throw new NullPointerException("key == null || value == null");
        }
        synchronized (this) {
            this.f1416b += d(obj, obj2);
            objPut = this.f1415a.put(obj, obj2);
            if (objPut != null) {
                this.f1416b -= d(obj, objPut);
            }
        }
        if (objPut != null) {
            a(false, obj, objPut, obj2);
        }
        f(this.f1417c);
        return objPut;
    }

    public final int d(Object obj, Object obj2) {
        int iE = e(obj, obj2);
        if (iE >= 0) {
            return iE;
        }
        throw new IllegalStateException("Negative size: " + obj + "=" + obj2);
    }

    public int e(Object obj, Object obj2) {
        return 1;
    }

    public final void f(int i6) {
        Object key;
        Object value;
        while (true) {
            synchronized (this) {
                if (this.f1416b < 0 || (this.f1415a.isEmpty() && this.f1416b != 0)) {
                    break;
                }
                if (this.f1416b > i6 && !this.f1415a.isEmpty()) {
                    Map.Entry entry = (Map.Entry) this.f1415a.entrySet().iterator().next();
                    key = entry.getKey();
                    value = entry.getValue();
                    this.f1415a.remove(key);
                    this.f1416b -= d(key, value);
                }
                return;
            }
            a(true, key, value, null);
        }
        throw new IllegalStateException(getClass().getName() + ".sizeOf() is reporting inconsistent results!");
    }

    public final synchronized String toString() {
        int i6;
        int i10;
        i6 = this.f1418d;
        i10 = this.f1419e + i6;
        return String.format(Locale.US, "LruCache[maxSize=%d,hits=%d,misses=%d,hitRate=%d%%]", Integer.valueOf(this.f1417c), Integer.valueOf(this.f1418d), Integer.valueOf(this.f1419e), Integer.valueOf(i10 != 0 ? (i6 * 100) / i10 : 0));
    }
}
