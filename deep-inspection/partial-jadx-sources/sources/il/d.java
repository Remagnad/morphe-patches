package il;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.sec.android.app.launcher.bnr.SCloudBnrFront;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14569e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SCloudBnrFront f14570h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(SCloudBnrFront sCloudBnrFront, Continuation continuation) {
        super(2, continuation);
        this.f14570h = sCloudBnrFront;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f14570h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14569e;
        if (i6 == 0) {
            uh.a.l0(obj);
            q8.g honeySpaceComponentManager = this.f14570h.getHoneySpaceComponentManager();
            this.f14569e = 1;
            if (HoneyGeneratedComponentManager.DefaultImpls.rebuildComponent$default(honeySpaceComponentManager, 0, this, 1, null) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
