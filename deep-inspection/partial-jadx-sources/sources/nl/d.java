package nl;

import android.view.SurfaceControlViewHost;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ m f18233e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(m mVar, Continuation continuation) {
        super(2, continuation);
        this.f18233e = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f18233e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d dVar = (d) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        dVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        m mVar = this.f18233e;
        LogTagBuildersKt.info(mVar, "destroyHoney: finished");
        Honey honey = mVar.f18286r;
        if (honey != null) {
            honey.onDestroy();
        }
        mVar.f18286r = null;
        SurfaceControlViewHost surfaceControlViewHost = mVar.f18287s;
        if (surfaceControlViewHost != null) {
            surfaceControlViewHost.release();
        }
        mVar.f18287s = null;
        return mm.n.f17980a;
    }
}
