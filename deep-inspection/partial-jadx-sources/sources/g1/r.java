package g1;

import android.view.View;
import java.util.concurrent.CancellationException;

/* JADX INFO: loaded from: classes.dex */
public final class r extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final r f11522h = new r(0);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final r f11523i = new r(1);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final r f11524j = new r(2);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final r f11525k = new r(3);

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final r f11526l = new r(4);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final r f11527m = new r(5);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final r f11528n = new r(6);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final r f11529o = new r(7);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final r f11530p = new r(8);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11531e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ r(int i6) {
        super(2);
        this.f11531e = i6;
    }

    public final Boolean a(ha.e eVar, ha.e eVar2) {
        switch (this.f11531e) {
            case 2:
                gi.k.m(eVar, "viewItem");
                gi.k.m(eVar2, "adapterItem");
                return Boolean.valueOf(eVar.c().getId() == eVar2.c().getId());
            case 3:
                gi.k.m(eVar, "<anonymous parameter 0>");
                gi.k.m(eVar2, "<anonymous parameter 1>");
                return Boolean.FALSE;
            default:
                gi.k.m(eVar, "viewItem");
                gi.k.m(eVar2, "adapterItem");
                return Boolean.valueOf(eVar.c().getId() == eVar2.c().getId());
        }
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f11531e) {
            case 0:
                p pVar = (p) obj;
                Throwable cancellationException = (Throwable) obj2;
                gi.k.m(pVar, "msg");
                if (pVar instanceof o) {
                    o oVar = (o) pVar;
                    if (cancellationException == null) {
                        cancellationException = new CancellationException("DataStore scope was cancelled before updateData could complete");
                    }
                    oVar.f11518b.completeExceptionally(cancellationException);
                }
                return nVar;
            case 1:
                gi.k.m((View) obj2, "<anonymous parameter 1>");
                return nVar;
            case 2:
                return a((ha.e) obj, (ha.e) obj2);
            case 3:
                return a((ha.e) obj, (ha.e) obj2);
            case 4:
                return a((ha.e) obj, (ha.e) obj2);
            case 5:
                ((Number) obj).intValue();
                return nVar;
            case 6:
                return Integer.valueOf(gi.k.o(((cd.e) obj).f4532a.f4541m, ((cd.e) obj2).f4532a.f4541m));
            case 7:
                ((Number) obj).intValue();
                return nVar;
            default:
                ui.i iVar = (ui.i) obj;
                ui.i iVar2 = (ui.i) obj2;
                gi.k.m(iVar, "old");
                gi.k.m(iVar2, "new");
                return Boolean.valueOf(gi.k.d(iVar.f24129g, iVar2.f24129g) && iVar.f24130h == iVar2.f24130h && iVar.f24131i == iVar2.f24131i);
        }
    }
}
