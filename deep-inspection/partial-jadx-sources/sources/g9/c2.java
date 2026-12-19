package g9;

import android.util.Log;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class c2 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11700e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g2 f11701h;

    public /* synthetic */ c2(g2 g2Var, int i6) {
        this.f11700e = i6;
        this.f11701h = g2Var;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f11700e;
        g2 g2Var = this.f11701h;
        switch (i6) {
            case 0:
                i4.e.t("Pref changed: History ", ((Boolean) obj).booleanValue(), g2Var.f11761n);
                int i10 = g2Var.f11760m;
                g2Var.f11760m = i10 + 1;
                Object objEmit = g2Var.f11735j.emit(Boxing.boxInt(i10), continuation);
                return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : nVar;
            default:
                ((Number) obj).intValue();
                Log.i(g2Var.f11761n, "History deleted");
                int i11 = g2Var.f11760m;
                g2Var.f11760m = i11 + 1;
                Object objEmit2 = g2Var.f11735j.emit(Boxing.boxInt(i11), continuation);
                return objEmit2 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit2 : nVar;
        }
    }
}
