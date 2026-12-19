package o9;

import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.JobKt;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f18620e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k0 f18621h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f18622i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(k0 k0Var, String str, Continuation continuation) {
        super(2, continuation);
        this.f18621h = k0Var;
        this.f18622i = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b0(this.f18621h, this.f18622i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18620e;
        String str = this.f18622i;
        k0 k0Var = this.f18621h;
        if (i6 == 0) {
            uh.a.l0(obj);
            k0Var.f18684i.b(str);
            ArrayList arrayListA = k0Var.f18683h.a(k0Var.f18682e, str, k0.b(k0Var));
            if (JobKt.isActive(getContext())) {
                l9.d dVar = new l9.d(k0Var.f18689n, arrayListA);
                this.f18620e = 1;
                if (dVar.g(k0Var.f18694s, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return mm.n.f17980a;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        CoroutineScope coroutineScope = k0Var.f18687l;
        if (coroutineScope != null) {
            BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new v(k0Var, str, null), 3, null);
        }
        return mm.n.f17980a;
    }
}
