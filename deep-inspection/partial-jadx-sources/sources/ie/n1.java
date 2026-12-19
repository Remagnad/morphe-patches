package ie;

import com.honeyspace.ui.honeypots.tasklist.presentation.TaskListContainerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class n1 extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f14420e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ int f14421h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ q1 f14422i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ de.a f14423j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n1(q1 q1Var, de.a aVar, Continuation continuation) {
        super(3, continuation);
        this.f14422i = q1Var;
        this.f14423j = aVar;
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        int iIntValue = ((Number) obj).intValue();
        int iIntValue2 = ((Number) obj2).intValue();
        n1 n1Var = new n1(this.f14422i, this.f14423j, (Continuation) obj3);
        n1Var.f14420e = iIntValue;
        n1Var.f14421h = iIntValue2;
        mm.n nVar = mm.n.f17980a;
        n1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f14420e;
        int i10 = this.f14421h;
        q1 q1Var = this.f14422i;
        q1Var.f14454x = i6;
        q1Var.f14455y = i10;
        TaskListContainerView taskListContainerView = q1Var.A;
        if (taskListContainerView != null) {
            taskListContainerView.b(q1.a(q1Var), this.f14423j, i6, q1Var.w, i10, q1Var.f14456z);
            return mm.n.f17980a;
        }
        gi.k.Z("containerView");
        throw null;
    }
}
