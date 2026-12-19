package h0;

import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static int f12617f;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f12619b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f12620c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f12618a = new ArrayList();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ArrayList f12621d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f12622e = -1;

    public m(int i6) {
        this.f12619b = -1;
        int i10 = f12617f;
        f12617f = i10 + 1;
        this.f12619b = i10;
        this.f12620c = i6;
    }

    public final void a(ArrayList arrayList) {
        int size = this.f12618a.size();
        if (this.f12622e != -1 && size > 0) {
            for (int i6 = 0; i6 < arrayList.size(); i6++) {
                m mVar = (m) arrayList.get(i6);
                if (this.f12622e == mVar.f12619b) {
                    c(this.f12620c, mVar);
                }
            }
        }
        if (size == 0) {
            arrayList.remove(this);
        }
    }

    public final int b(e0.d dVar, int i6) {
        int iN;
        int iN2;
        ArrayList arrayList = this.f12618a;
        if (arrayList.size() == 0) {
            return 0;
        }
        g0.f fVar = (g0.f) ((g0.e) arrayList.get(0)).S;
        dVar.t();
        fVar.b(dVar, false);
        for (int i10 = 0; i10 < arrayList.size(); i10++) {
            ((g0.e) arrayList.get(i10)).b(dVar, false);
        }
        if (i6 == 0 && fVar.f11411y0 > 0) {
            k9.a.c(fVar, dVar, arrayList, 0);
        }
        if (i6 == 1 && fVar.f11412z0 > 0) {
            k9.a.c(fVar, dVar, arrayList, 1);
        }
        try {
            dVar.p();
        } catch (Exception e3) {
            e3.printStackTrace();
        }
        this.f12621d = new ArrayList();
        for (int i11 = 0; i11 < arrayList.size(); i11++) {
            this.f12621d.add(new bg.b((g0.e) arrayList.get(i11), dVar));
        }
        if (i6 == 0) {
            iN = e0.d.n(fVar.H);
            iN2 = e0.d.n(fVar.J);
            dVar.t();
        } else {
            iN = e0.d.n(fVar.I);
            iN2 = e0.d.n(fVar.K);
            dVar.t();
        }
        return iN2 - iN;
    }

    public final void c(int i6, m mVar) {
        Iterator it = this.f12618a.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            int i10 = mVar.f12619b;
            if (!zHasNext) {
                this.f12622e = i10;
                return;
            }
            g0.e eVar = (g0.e) it.next();
            ArrayList arrayList = mVar.f12618a;
            if (!arrayList.contains(eVar)) {
                arrayList.add(eVar);
            }
            if (i6 == 0) {
                eVar.f11388m0 = i10;
            } else {
                eVar.f11390n0 = i10;
            }
        }
    }

    public final String toString() {
        String str;
        StringBuilder sb2 = new StringBuilder();
        int i6 = this.f12620c;
        if (i6 == 0) {
            str = "Horizontal";
        } else if (i6 == 1) {
            str = "Vertical";
        } else {
            str = i6 == 2 ? "Both" : "Unknown";
        }
        sb2.append(str);
        sb2.append(" [");
        String strL = com.honeyspace.ui.common.parser.a.l(sb2, this.f12619b, "] <");
        for (g0.e eVar : this.f12618a) {
            StringBuilder sbQ = com.honeyspace.ui.common.parser.a.q(strL, " ");
            sbQ.append(eVar.f11376g0);
            strL = sbQ.toString();
        }
        return com.honeyspace.ui.common.parser.a.j(strL, " >");
    }
}
