package nl;

import android.content.Context;
import android.hardware.display.DisplayManager;
import android.view.SurfaceControlViewHost;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f18228e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m f18229h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(m mVar, Continuation continuation) {
        super(2, continuation);
        this.f18229h = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a(this.f18229h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18228e;
        m mVar = this.f18229h;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f18228e = 1;
            if (mVar.f(this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        Context context = mVar.f18275e;
        Object systemService = context.getSystemService("display");
        gi.k.k(systemService, "null cannot be cast to non-null type android.hardware.display.DisplayManager");
        mVar.f18287s = new SurfaceControlViewHost(context, ((DisplayManager) systemService).getDisplay(mVar.f18284p), mVar.f18281m);
        return mm.n.f17980a;
    }
}
