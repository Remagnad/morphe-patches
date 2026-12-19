package il;

import com.sec.android.app.launcher.bnr.SCloudBnrMain;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ SCloudBnrMain f14573e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(SCloudBnrMain sCloudBnrMain, Continuation continuation) {
        super(2, continuation);
        this.f14573e = sCloudBnrMain;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f14573e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h hVar = (h) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        hVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f14573e.restoreCoverWithMain();
        return mm.n.f17980a;
    }
}
