package hb;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.common.trace.TraceUtils;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13157e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f13158h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i0 f13159i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f13160j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(int i6, i0 i0Var, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f13158h = i6;
        this.f13159i = i0Var;
        this.f13160j = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        u uVar = new u(this.f13158h, this.f13159i, this.f13160j, continuation);
        uVar.f13157e = obj;
        return uVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        u uVar = (u) create((Outcome) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        uVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Outcome outcome = (Outcome) this.f13157e;
        boolean z2 = outcome instanceof Outcome.Start;
        i0 i0Var = this.f13159i;
        if (z2) {
            TraceUtils.INSTANCE.setTag("folder load start " + this.f13158h, new t(0, i0Var));
        } else if (outcome instanceof Outcome.Success) {
            i0Var.getClass();
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(i0Var), null, null, new h(i0Var, this.f13160j, null), 3, null);
        } else if (outcome instanceof Outcome.Failure) {
            i0Var.f13075l.setValue(Boxing.boxBoolean(false));
            i0Var.f13096v0 = null;
            LogTagBuildersKt.errorInfo(i0Var, "load failed: " + i0Var.d0());
        } else if (outcome instanceof Outcome.Progress) {
            cb.n nVar = (cb.n) ((Outcome.Progress) outcome).getData();
            if (nVar != null) {
                i0Var.getClass();
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(i0Var), null, null, new f(nVar, i0Var, null), 3, null);
            }
        } else {
            boolean z3 = outcome instanceof Outcome.PartialComplete;
        }
        return mm.n.f17980a;
    }
}
