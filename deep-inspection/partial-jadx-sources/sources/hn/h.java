package hn;

import cn.n;
import com.android.systemui.flags.FlagManager;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import jc.q1;
import nm.o;
import nm.r;
import nm.u;

/* JADX INFO: loaded from: classes2.dex */
public final class h implements g, jn.k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashSet f13968a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String[] f13969b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g[] f13970c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List[] f13971d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Map f13972e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final g[] f13973f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final mm.j f13974g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f13975h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final k f13976i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f13977j;

    public h(String str, k kVar, int i6, List list, a aVar) {
        gi.k.m(str, "serialName");
        this.f13975h = str;
        this.f13976i = kVar;
        this.f13977j = i6;
        o oVar = aVar.f13948a;
        ArrayList arrayList = aVar.f13949b;
        gi.k.m(arrayList, "<this>");
        HashSet hashSet = new HashSet(zn.a.Q(n.u0(arrayList, 12)));
        nm.m.T0(arrayList, hashSet);
        this.f13968a = hashSet;
        int i10 = 0;
        Object[] array = arrayList.toArray(new String[0]);
        if (array == null) {
            throw new NullPointerException("null cannot be cast to non-null type kotlin.Array<T>");
        }
        this.f13969b = (String[]) array;
        this.f13970c = tm.a.n(aVar.f13951d);
        Object[] array2 = aVar.f13952e.toArray(new List[0]);
        if (array2 == null) {
            throw new NullPointerException("null cannot be cast to non-null type kotlin.Array<T>");
        }
        this.f13971d = (List[]) array2;
        ArrayList arrayList2 = aVar.f13953f;
        gi.k.m(arrayList2, "<this>");
        boolean[] zArr = new boolean[arrayList2.size()];
        Iterator it = arrayList2.iterator();
        while (it.hasNext()) {
            zArr[i10] = ((Boolean) it.next()).booleanValue();
            i10++;
        }
        String[] strArr = this.f13969b;
        gi.k.m(strArr, "<this>");
        nm.i<r> iVar = new nm.i(new gf.a(19, strArr));
        ArrayList arrayList3 = new ArrayList(n.u0(iVar, 10));
        for (r rVar : iVar) {
            arrayList3.add(new mm.f(rVar.f18317b, Integer.valueOf(rVar.f18316a)));
        }
        this.f13972e = u.y0(arrayList3);
        this.f13973f = tm.a.n(list);
        this.f13974g = gi.k.G(new gf.a(22, this));
    }

    @Override // hn.g
    public final String a() {
        return this.f13975h;
    }

    @Override // jn.k
    public final Set b() {
        return this.f13968a;
    }

    @Override // hn.g
    public final boolean c() {
        return false;
    }

    @Override // hn.g
    public final int d(String str) {
        gi.k.m(str, FlagManager.EXTRA_NAME);
        Integer num = (Integer) this.f13972e.get(str);
        if (num != null) {
            return num.intValue();
        }
        return -3;
    }

    @Override // hn.g
    public final k e() {
        return this.f13976i;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof h) {
            g gVar = (g) obj;
            if (!(!gi.k.d(this.f13975h, gVar.a())) && Arrays.equals(this.f13973f, ((h) obj).f13973f)) {
                int iF = gVar.f();
                int i6 = this.f13977j;
                if (i6 == iF) {
                    for (int i10 = 0; i10 < i6; i10++) {
                        g[] gVarArr = this.f13970c;
                        if (!(!gi.k.d(gVarArr[i10].a(), gVar.h(i10).a())) && !(!gi.k.d(gVarArr[i10].e(), gVar.h(i10).e()))) {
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
        return this.f13977j;
    }

    @Override // hn.g
    public final String g(int i6) {
        return this.f13969b[i6];
    }

    @Override // hn.g
    public final g h(int i6) {
        return this.f13970c[i6];
    }

    public final int hashCode() {
        return ((Number) this.f13974g.getValue()).intValue();
    }

    public final String toString() {
        return nm.m.M0(k9.c.X0(0, this.f13977j), ", ", i4.e.k(new StringBuilder(), this.f13975h, '('), ")", new q1(23, this), 24);
    }
}
