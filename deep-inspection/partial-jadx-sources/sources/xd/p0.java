package xd;

import android.content.Intent;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class p0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25555e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f25556h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p0(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f25556h = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        p0 p0Var = new p0(this.f25556h, continuation);
        p0Var.f25555e = obj;
        return p0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        p0 p0Var = (p0) create((Intent) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        p0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String stringExtra = ((Intent) this.f25555e).getStringExtra("reason");
        r0 r0Var = this.f25556h;
        LogTagBuildersKt.info(r0Var, "received close welcome dialog reason=" + stringExtra);
        if (gi.k.d(stringExtra, "recentapps") ? true : gi.k.d(stringExtra, ActivityManagerWrapper.CLOSE_SYSTEM_WINDOWS_REASON_HOME_KEY)) {
            r0Var.j();
        }
        return mm.n.f17980a;
    }
}
