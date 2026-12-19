package hb;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.PackageOperation;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13057e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f13058h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ PackageOperation f13059i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ i(i0 i0Var, PackageOperation packageOperation, int i6) {
        super(1);
        this.f13057e = i6;
        this.f13058h = i0Var;
        this.f13059i = packageOperation;
    }

    public final void a(cb.n nVar) {
        int i6 = this.f13057e;
        PackageOperation packageOperation = this.f13059i;
        i0 i0Var = this.f13058h;
        switch (i6) {
            case 0:
                gi.k.m(nVar, ParserConstants.TAG_ITEM);
                LogTagBuildersKt.info(i0Var, "Package changed [REMOVED]: " + packageOperation + " " + i0Var.d0());
                i0Var.f13071j.remove(nVar);
                i0Var.R().c(nVar, "package changed");
                i0.Z0(i0Var, uh.a.O(nVar));
                break;
            case 1:
            default:
                gi.k.m(nVar, "updateItem");
                LogTagBuildersKt.info(i0Var, "Package changed [UPDATED]: " + packageOperation + " " + i0Var.d0());
                i0Var.R().b(nVar, i0Var.f13069i);
                i0.d(i0Var);
                break;
            case 2:
                gi.k.m(nVar, "it");
                LogTagBuildersKt.info(i0Var, "Package changed [ICON UPDATED]: " + packageOperation + " " + i0Var.d0());
                i0.d(i0Var);
                break;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f13057e) {
            case 0:
                a((cb.n) obj);
                break;
            case 1:
                AppItem appItem = (AppItem) obj;
                gi.k.m(appItem, "appItem");
                i0 i0Var = this.f13058h;
                LogTagBuildersKt.info(i0Var, "Package changed [PROMISED]: " + this.f13059i + " " + i0Var.d0());
                appItem.updatePromiseItem(i0Var.V());
                i0.d(i0Var);
                break;
            case 2:
                a((cb.n) obj);
                break;
            default:
                a((cb.n) obj);
                break;
        }
        return nVar;
    }
}
