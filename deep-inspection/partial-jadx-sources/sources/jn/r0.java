package jn;

import com.android.systemui.flags.FlagManager;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Set;
import jc.q1;

/* JADX INFO: loaded from: classes2.dex */
public class r0 implements hn.g, k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f15828a = -1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String[] f15829b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List[] f15830c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean[] f15831d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final mm.j f15832e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final mm.j f15833f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final mm.j f15834g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final mm.j f15835h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f15836i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final v f15837j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f15838k;

    public r0(String str, v vVar, int i6) {
        this.f15836i = str;
        this.f15837j = vVar;
        this.f15838k = i6;
        String[] strArr = new String[i6];
        int i10 = 0;
        for (int i11 = 0; i11 < i6; i11++) {
            strArr[i11] = "[UNINITIALIZED]";
        }
        this.f15829b = strArr;
        int i12 = this.f15838k;
        this.f15830c = new List[i12];
        this.f15831d = new boolean[i12];
        this.f15832e = gi.k.G(new q0(this, 2));
        this.f15833f = gi.k.G(new q0(this, 1));
        this.f15834g = gi.k.G(new q0(this, 3));
        this.f15835h = gi.k.G(new q0(this, i10));
    }

    @Override // hn.g
    public final String a() {
        return this.f15836i;
    }

    @Override // jn.k
    public final Set b() {
        return ((Map) this.f15832e.getValue()).keySet();
    }

    @Override // hn.g
    public final boolean c() {
        return false;
    }

    @Override // hn.g
    public final int d(String str) {
        gi.k.m(str, FlagManager.EXTRA_NAME);
        Integer num = (Integer) ((Map) this.f15832e.getValue()).get(str);
        if (num != null) {
            return num.intValue();
        }
        return -3;
    }

    @Override // hn.g
    public final hn.k e() {
        return hn.l.f13980a;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof r0) {
            hn.g gVar = (hn.g) obj;
            if (!(!gi.k.d(this.f15836i, gVar.a())) && Arrays.equals(j(), ((r0) obj).j())) {
                int iF = gVar.f();
                int i6 = this.f15838k;
                if (i6 == iF) {
                    for (int i10 = 0; i10 < i6; i10++) {
                        if (!(!gi.k.d(h(i10).a(), gVar.h(i10).a())) && !(!gi.k.d(h(i10).e(), gVar.h(i10).e()))) {
                        }
                    }
                    return true;
                }
            }
        }
        return false;
    }

    @Override // hn.g
    public final int f() {
        return this.f15838k;
    }

    @Override // hn.g
    public final String g(int i6) {
        return this.f15829b[i6];
    }

    @Override // hn.g
    public final hn.g h(int i6) {
        return ((gn.b[]) this.f15833f.getValue())[i6].getDescriptor();
    }

    public int hashCode() {
        return ((Number) this.f15835h.getValue()).intValue();
    }

    public final void i(String str) {
        int i6 = this.f15828a + 1;
        this.f15828a = i6;
        this.f15829b[i6] = str;
        this.f15831d[i6] = true;
        this.f15830c[i6] = null;
    }

    public final hn.g[] j() {
        return (hn.g[]) this.f15834g.getValue();
    }

    public final String toString() {
        return nm.m.M0(((Map) this.f15832e.getValue()).entrySet(), ", ", i4.e.k(new StringBuilder(), this.f15836i, '('), ")", new q1(24, this), 24);
    }
}
