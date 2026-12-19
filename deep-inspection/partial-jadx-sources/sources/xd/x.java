package xd;

import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarGesturesLayout;
import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ r0 f25596e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f25596e = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new x(this.f25596e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        x xVar = (x) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        xVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        NavigationBarGesturesLayout navigationBarGesturesLayout = this.f25596e.J;
        if (navigationBarGesturesLayout == null) {
            gi.k.Z("navigationBarGesturesLayout");
            throw null;
        }
        if (navigationBarGesturesLayout.A.isActive()) {
            Job.DefaultImpls.cancel$default((Job) navigationBarGesturesLayout.A, (CancellationException) null, 1, (Object) null);
            navigationBarGesturesLayout.A = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
        }
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain().plus(navigationBarGesturesLayout.A)), null, null, new h(navigationBarGesturesLayout, null), 3, null);
        return mm.n.f17980a;
    }
}
