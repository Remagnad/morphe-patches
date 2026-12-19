package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class h1 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11770e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l1 f11771h;

    public /* synthetic */ h1(l1 l1Var, int i6) {
        this.f11770e = i6;
        this.f11771h = l1Var;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f11770e;
        l1 l1Var = this.f11771h;
        switch (i6) {
            case 0:
                i4.e.t("hideApps: ", ((Boolean) obj).booleanValue(), l1Var.f11860q);
                int i10 = l1Var.f11861r;
                l1Var.f11861r = i10 + 1;
                Object objEmit = l1Var.f11735j.emit(Boxing.boxInt(i10), continuation);
                return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : nVar;
            default:
                android.support.v4.media.e.x("gridXFlow: ", ((Number) obj).intValue(), l1Var.f11860q);
                int i11 = l1Var.f11861r;
                l1Var.f11861r = i11 + 1;
                Object objEmit2 = l1Var.f11735j.emit(Boxing.boxInt(i11), continuation);
                return objEmit2 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit2 : nVar;
        }
    }
}
