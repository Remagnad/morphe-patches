package y0;

import android.view.View;
import android.view.ViewGroup;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.RestrictedSuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class d1 extends RestrictedSuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25844e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f25845h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f25846i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d1(View view, Continuation continuation) {
        super(2, continuation);
        this.f25846i = view;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d1 d1Var = new d1(this.f25846i, continuation);
        d1Var.f25845h = obj;
        return d1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d1) create((cn.l) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        cn.l lVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f25844e;
        View view = this.f25846i;
        if (i6 != 0) {
            if (i6 == 1) {
                lVar = (cn.l) this.f25845h;
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        lVar = (cn.l) this.f25845h;
        this.f25845h = lVar;
        this.f25844e = 1;
        if (lVar.a(view, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        if (view instanceof ViewGroup) {
            b1 b1VarH = k9.a.H((ViewGroup) view);
            this.f25845h = null;
            this.f25844e = 2;
            if (lVar.b(b1VarH, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }
}
