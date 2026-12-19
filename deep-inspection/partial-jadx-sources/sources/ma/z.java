package ma;

import java.util.Comparator;

/* JADX INFO: loaded from: classes2.dex */
public final class z implements Comparator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17720e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Comparator f17721h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f17722i;

    public /* synthetic */ z(Comparator comparator, Object obj, int i6) {
        this.f17720e = i6;
        this.f17721h = comparator;
        this.f17722i = obj;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        int i6 = this.f17720e;
        Object obj3 = this.f17722i;
        Comparator comparator = this.f17721h;
        switch (i6) {
            case 0:
                int iCompare = comparator.compare(obj, obj2);
                return iCompare != 0 ? iCompare : ((Comparator) obj3).compare(String.valueOf(((ha.e) obj).c().getLabel().getValue()), String.valueOf(((ha.e) obj2).c().getLabel().getValue()));
            case 1:
                int iCompare2 = comparator.compare(obj, obj2);
                return iCompare2 != 0 ? iCompare2 : ((Comparator) obj3).compare(String.valueOf(((ha.e) obj).c().getLabel().getValue()), String.valueOf(((ha.e) obj2).c().getLabel().getValue()));
            default:
                int iCompare3 = comparator.compare(obj, obj2);
                if (iCompare3 != 0) {
                    return iCompare3;
                }
                hb.i0 i0Var = (hb.i0) obj3;
                return gi.k.q(Integer.valueOf(hb.i0.c(i0Var, (cb.n) obj)), Integer.valueOf(hb.i0.c(i0Var, (cb.n) obj2)));
        }
    }
}
