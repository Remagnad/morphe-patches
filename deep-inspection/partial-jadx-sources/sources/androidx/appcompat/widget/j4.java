package androidx.appcompat.widget;

import android.graphics.Point;
import com.samsung.android.lib.episode.EternalContract;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class j4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f1117a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f1118b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f1119c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object f1120d;

    public j4() {
    }

    public j4(ha.o oVar, boolean z2, boolean z3, int i6) {
        z2 = (i6 & 2) != 0 ? false : z2;
        z3 = (i6 & 4) != 0 ? false : z3;
        gi.k.m(oVar, EternalContract.EXTRA_DEVICE_TYPE);
        this.f1119c = oVar;
        this.f1117a = z2;
        this.f1118b = z3;
        HashMap map = new HashMap();
        this.f1120d = map;
        int iOrdinal = ((ha.o) this.f1119c).ordinal();
        if (iOrdinal != 0) {
            if (iOrdinal == 1) {
                map.put(new Point(5, 5), new ha.b(0.011f, 0.0f, 0.015f));
                map.put(new Point(6, 5), new ha.b(0.006f, 0.0f, 0.015f));
                map.put(new Point(8, 5), new ha.b(0.006f, 0.0f, 0.015f));
                map.put(new Point(10, 5), new ha.b(0.033f, 0.0f, 0.015f));
                return;
            }
            if (iOrdinal == 2) {
                if (this.f1117a) {
                    map.put(new Point(3, 5), new ha.b(0.02f, 0.0f, 0.032f));
                    map.put(new Point(4, 5), new ha.b(0.02f, 0.0f, 0.032f));
                    map.put(new Point(5, 5), new ha.b(0.02f, 0.0f, 0.032f));
                    map.put(new Point(4, 6), new ha.b(0.02f, 0.0f, 0.032f));
                    map.put(new Point(5, 6), new ha.b(0.02f, 0.0f, 0.032f));
                    return;
                }
                if (this.f1118b) {
                    map.put(new Point(3, 5), new ha.b(0.005f, 0.037f, 0.067f));
                    map.put(new Point(4, 5), new ha.b(0.005f, 0.037f, 0.067f));
                    map.put(new Point(5, 5), new ha.b(0.005f, 0.037f, 0.067f));
                    map.put(new Point(4, 6), new ha.b(0.007f, 0.02f, 0.067f));
                    map.put(new Point(5, 6), new ha.b(0.007f, 0.02f, 0.067f));
                    return;
                }
                map.put(new Point(4, 5), new ha.b(0.02f, 0.0f, 0.032f));
                map.put(new Point(5, 5), new ha.b(0.02f, 0.0f, 0.032f));
                map.put(new Point(4, 6), new ha.b(0.02f, 0.0f, 0.032f));
                map.put(new Point(5, 6), new ha.b(0.02f, 0.0f, 0.032f));
                map.put(new Point(6, 5), new ha.b(0.02f, 0.028f, 0.027f));
                map.put(new Point(6, 6), new ha.b(0.023f, 0.0f, 0.027f));
                return;
            }
            if (iOrdinal != 3) {
                return;
            }
        }
        map.put(new Point(4, 5), new ha.b(0.005f, 0.037f, 0.067f));
        map.put(new Point(5, 5), new ha.b(0.005f, 0.037f, 0.067f));
        map.put(new Point(4, 6), new ha.b(0.007f, 0.02f, 0.067f));
        map.put(new Point(5, 6), new ha.b(0.007f, 0.02f, 0.067f));
    }

    public final void a(String... strArr) {
        if (!this.f1117a) {
            throw new IllegalStateException("no cipher suites for cleartext connections");
        }
        if (strArr.length == 0) {
            throw new IllegalArgumentException("At least one cipher suite is required");
        }
        this.f1119c = (String[]) strArr.clone();
    }

    public final void b(nn.g... gVarArr) {
        if (!this.f1117a) {
            throw new IllegalStateException("no cipher suites for cleartext connections");
        }
        String[] strArr = new String[gVarArr.length];
        for (int i6 = 0; i6 < gVarArr.length; i6++) {
            strArr[i6] = gVarArr[i6].f18400a;
        }
        a(strArr);
    }

    public final ha.b c(Point point) {
        ha.b bVar;
        gi.k.m(point, "grid");
        Object obj = ((HashMap) this.f1120d).get(point);
        if (obj == null) {
            int iOrdinal = ((ha.o) this.f1119c).ordinal();
            if (iOrdinal == 0) {
                bVar = new ha.b(0.005f, 0.037f, 0.067f);
            } else if (iOrdinal == 1) {
                bVar = new ha.b(0.006f, 0.0f, 0.015f);
            } else if (iOrdinal != 2) {
                if (iOrdinal != 3) {
                    throw new androidx.fragment.app.y();
                }
                bVar = new ha.b(0.005f, 0.037f, 0.067f);
            } else if (this.f1117a) {
                bVar = new ha.b(0.02f, 0.0f, 0.032f);
            } else {
                bVar = this.f1118b ? new ha.b(0.007f, 0.02f, 0.067f) : new ha.b(0.02f, 0.028f, 0.027f);
            }
            obj = bVar;
        }
        return (ha.b) obj;
    }

    public final void d(String... strArr) {
        if (!this.f1117a) {
            throw new IllegalStateException("no TLS versions for cleartext connections");
        }
        if (strArr.length == 0) {
            throw new IllegalArgumentException("At least one TLS version is required");
        }
        this.f1120d = (String[]) strArr.clone();
    }

    public final void e(nn.e0... e0VarArr) {
        if (!this.f1117a) {
            throw new IllegalStateException("no TLS versions for cleartext connections");
        }
        String[] strArr = new String[e0VarArr.length];
        for (int i6 = 0; i6 < e0VarArr.length; i6++) {
            strArr[i6] = e0VarArr[i6].f18376e;
        }
        d(strArr);
    }

    public j4(boolean z2) {
        this.f1117a = z2;
    }

    public j4(nn.i iVar) {
        this.f1117a = iVar.f18410a;
        this.f1119c = iVar.f18412c;
        this.f1120d = iVar.f18413d;
        this.f1118b = iVar.f18411b;
    }
}
