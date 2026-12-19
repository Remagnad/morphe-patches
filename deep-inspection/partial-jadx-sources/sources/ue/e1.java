package ue;

import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class e1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ TaskViewModel f23845e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e1(TaskViewModel taskViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23845e = taskViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e1(this.f23845e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e1 e1Var = (e1) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        e1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f23845e.f7366q.gotoScreen(HomeScreen.Normal.INSTANCE);
        return mm.n.f17980a;
    }
}
