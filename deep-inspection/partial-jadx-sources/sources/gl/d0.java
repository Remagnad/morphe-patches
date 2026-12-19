package gl;

import com.sec.android.app.launcher.Launcher;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class d0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Launcher f12277e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(Launcher launcher, Continuation continuation) {
        super(2, continuation);
        this.f12277e = launcher;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d0(this.f12277e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d0 d0Var = (d0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        d0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f12277e.f().getPackageSource().updateWidgetMap();
        return mm.n.f17980a;
    }
}
