package eb;

import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9532e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o0 f9533h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f9534i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f9535j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(o0 o0Var, View view, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f9533h = o0Var;
        this.f9534i = view;
        this.f9535j = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new r(this.f9533h, this.f9534i, this.f9535j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f9532e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f9532e = 1;
            if (DelayKt.delay(24L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        o0 o0Var = this.f9533h;
        LogTagBuildersKt.info(o0Var, "clicked in appTransition " + o0Var.n().d0());
        if (o0Var.e(this.f9534i)) {
            o0.x(o0Var, 0, null, this.f9535j, 7);
        }
        return mm.n.f17980a;
    }
}
