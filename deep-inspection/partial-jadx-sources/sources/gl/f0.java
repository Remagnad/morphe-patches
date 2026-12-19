package gl;

import android.content.Intent;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.sec.android.app.launcher.Launcher;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class f0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Launcher f12281e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f0(Launcher launcher, Continuation continuation) {
        super(2, continuation);
        this.f12281e = launcher;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f0(this.f12281e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f0 f0Var = (f0) create((Intent) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        f0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        LogTagBuildersKt.info(this.f12281e, "received close all broad cast");
        ActivityManagerWrapper.getInstance().removeAllRecentTasks();
        return mm.n.f17980a;
    }
}
