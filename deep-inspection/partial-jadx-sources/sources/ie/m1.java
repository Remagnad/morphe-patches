package ie;

import com.honeyspace.ui.honeypots.tasklist.presentation.TaskListContainerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class m1 extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ mm.f f14408e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ boolean f14409h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ q1 f14410i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ de.a f14411j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m1(q1 q1Var, de.a aVar, Continuation continuation) {
        super(3, continuation);
        this.f14410i = q1Var;
        this.f14411j = aVar;
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        boolean zBooleanValue = ((Boolean) obj2).booleanValue();
        m1 m1Var = new m1(this.f14410i, this.f14411j, (Continuation) obj3);
        m1Var.f14408e = (mm.f) obj;
        m1Var.f14409h = zBooleanValue;
        mm.n nVar = mm.n.f17980a;
        m1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        mm.f fVar = this.f14408e;
        boolean z2 = this.f14409h;
        q1 q1Var = this.f14410i;
        q1Var.w = z2;
        q1Var.f14456z = new mm.f(Boxing.boxFloat(q1Var.getContext().getResources().getFloat(((Number) fVar.f17966e).intValue())), Boxing.boxFloat(q1Var.getContext().getResources().getFloat(((Number) fVar.f17967h).intValue())));
        TaskListContainerView taskListContainerView = q1Var.A;
        if (taskListContainerView != null) {
            taskListContainerView.b(q1.a(q1Var), this.f14411j, q1Var.f14454x, z2, q1Var.f14455y, q1Var.f14456z);
            return mm.n.f17980a;
        }
        gi.k.Z("containerView");
        throw null;
    }
}
