package g9;

import android.util.Log;
import java.util.Set;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class a3 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11648e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ d3 f11649h;

    public /* synthetic */ a3(d3 d3Var, int i6) {
        this.f11648e = i6;
        this.f11649h = d3Var;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f11648e;
        d3 d3Var = this.f11649h;
        switch (i6) {
            case 0:
                i4.e.t("Pref changed: Setting ", ((Boolean) obj).booleanValue(), d3Var.f11717o);
                int i10 = d3Var.f11716n;
                d3Var.f11716n = i10 + 1;
                Object objEmit = d3Var.f11735j.emit(Boxing.boxInt(i10), continuation);
                return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : nVar;
            default:
                Set set = (Set) obj;
                Log.i(d3Var.f11717o, "invalidate card: " + set);
                String str = d3Var.f11732e;
                if (!set.contains(str)) {
                    return nVar;
                }
                d3Var.f11715m.a(str, false);
                int i11 = d3Var.f11716n;
                d3Var.f11716n = i11 + 1;
                Object objEmit2 = d3Var.f11735j.emit(Boxing.boxInt(i11), continuation);
                return objEmit2 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit2 : nVar;
        }
    }
}
