package g9;

import android.util.Log;
import com.sec.android.app.launcher.R;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11805e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l f11806h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ v f11807i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(l lVar, v vVar, Continuation continuation) {
        super(2, continuation);
        this.f11806h = lVar;
        this.f11807i = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k(this.f11806h, this.f11807i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11805e;
        c9.w0 w0Var = null;
        l lVar = this.f11806h;
        if (i6 == 0) {
            uh.a.l0(obj);
            lVar.getClass();
            Flow flowTake = FlowKt.take(FlowKt.callbackFlow(new i(lVar, null)), 1);
            this.f11805e = 1;
            obj = FlowKt.firstOrNull(flowTake, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        c9.w0 w0Var2 = (c9.w0) obj;
        if (w0Var2 != null) {
            w0Var2.f4275h = this.f11807i.c().getString(R.string.search_card_cp_recommend_title, "Netflix");
            w0Var = w0Var2;
        }
        Log.d(lVar.f11850n, "queryImpl: " + w0Var);
        return w0Var;
    }
}
