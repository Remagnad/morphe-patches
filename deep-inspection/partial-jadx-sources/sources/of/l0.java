package of;

import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class l0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19148e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f19149h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ long f19150i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ WorkspaceCellLayout f19151j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ lf.x f19152k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(long j10, WorkspaceCellLayout workspaceCellLayout, lf.x xVar, Continuation continuation) {
        super(2, continuation);
        this.f19150i = j10;
        this.f19151j = workspaceCellLayout;
        this.f19152k = xVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l0 l0Var = new l0(this.f19150i, this.f19151j, this.f19152k, continuation);
        l0Var.f19149h = obj;
        return l0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19148e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f19149h;
            this.f19149h = coroutineScope2;
            this.f19148e = 1;
            if (DelayKt.delay(this.f19150i, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            coroutineScope = (CoroutineScope) this.f19149h;
            uh.a.l0(obj);
        }
        if (CoroutineScopeKt.isActive(coroutineScope)) {
            WorkspaceCellLayout workspaceCellLayout = this.f19151j;
            workspaceCellLayout.f7499u = null;
            workspaceCellLayout.F(this.f19152k, 2);
        }
        return mm.n.f17980a;
    }
}
