package hc;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class b3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f13217e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k3 f13218h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b3(k3 k3Var, Continuation continuation) {
        super(2, continuation);
        this.f13218h = k3Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b3 b3Var = new b3(this.f13218h, continuation);
        b3Var.f13217e = ((Number) obj).intValue();
        return b3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b3 b3Var = (b3) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        b3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f13217e;
        RunningTaskViewModel runningTaskViewModelD = this.f13218h.d();
        runningTaskViewModelD.getClass();
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(runningTaskViewModelD), null, null, new jc.k1(runningTaskViewModelD, i6, null), 3, null);
        return mm.n.f17980a;
    }
}
