package a4;

import android.graphics.Rect;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Map f86c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Map f87d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Map f88e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public List f89f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public androidx.collection.l f90g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public androidx.collection.d f91h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f92i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Rect f93j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f94k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f95l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f96m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f97n;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e0 f84a = new e0();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashSet f85b = new HashSet();

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f98o = 0;

    public final void a(String str) {
        m4.b.b(str);
        this.f85b.add(str);
    }

    public final float b() {
        return (long) (((this.f95l - this.f94k) / this.f96m) * 1000.0f);
    }

    public final f4.h c(String str) {
        int size = this.f89f.size();
        for (int i6 = 0; i6 < size; i6++) {
            f4.h hVar = (f4.h) this.f89f.get(i6);
            String str2 = hVar.f10331a;
            boolean z2 = true;
            if (!str2.equalsIgnoreCase(str) && (!str2.endsWith("\r") || !str2.substring(0, str2.length() - 1).equalsIgnoreCase(str))) {
                z2 = false;
            }
            if (z2) {
                return hVar;
            }
        }
        return null;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("LottieComposition:\n");
        Iterator it = this.f92i.iterator();
        while (it.hasNext()) {
            sb2.append(((i4.f) it.next()).a("\t"));
        }
        return sb2.toString();
    }
}
