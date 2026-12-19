package eb;

import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9280e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f9281h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ o0 f9282i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ bb.g f9283j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ List f9284k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(o0 o0Var, bb.g gVar, List list, Continuation continuation) {
        super(2, continuation);
        this.f9282i = o0Var;
        this.f9283j = gVar;
        this.f9284k = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f9282i, this.f9283j, this.f9284k, continuation);
        bVar.f9281h = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f9280e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            boolean zIsActive = CoroutineScopeKt.isActive((CoroutineScope) this.f9281h);
            o0 o0Var = this.f9282i;
            if (!zIsActive) {
                LogTagBuildersKt.info(o0Var, "skip createBitmapInBackground " + o0Var.n().d0());
                return nVar;
            }
            this.f9280e = 1;
            if (o0Var.h(this.f9283j, this.f9284k, true, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar;
    }
}
