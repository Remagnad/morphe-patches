package t4;

import com.android.launcher3.LauncherFacadeProviderID;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22751e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ LauncherFacadeProviderID f22752h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(LauncherFacadeProviderID launcherFacadeProviderID, Continuation continuation) {
        super(2, continuation);
        this.f22752h = launcherFacadeProviderID;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g(this.f22752h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22751e;
        if (i6 == 0) {
            uh.a.l0(obj);
            q8.g gVar = (q8.g) this.f22752h.f4817k.getValue();
            this.f22751e = 1;
            if (HoneyGeneratedComponentManager.DefaultImpls.rebuildComponent$default(gVar, 0, this, 1, null) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }
}
