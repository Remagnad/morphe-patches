package xb;

import android.os.Bundle;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.data.SharedDataConstants;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class d0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ m0 f25311e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(m0 m0Var, Continuation continuation) {
        super(2, continuation);
        this.f25311e = m0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d0(this.f25311e, continuation);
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
        Bundle bundle;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        m0 m0Var = this.f25311e;
        m0Var.c().runPendingUninstall();
        vb.a aVar = m0Var.B;
        if (aVar != null) {
            aVar.k();
        }
        boolean z2 = false;
        m0Var.setHasChangedToNormalWhileHomeIsNotShown(false);
        m0Var.f().setPaused(false);
        MutableStateFlow state = HoneySharedDataKt.getState(m0Var.f25352e, SharedDataConstants.WORKSPACE_SHARED_STATE);
        if (state != null && (bundle = (Bundle) state.getValue()) != null && bundle.getBoolean(SharedDataConstants.WORKSPACE_IS_DISCOVER_PAGE_TOTALLY_SHOWN)) {
            z2 = true;
        }
        if (!z2) {
            m0Var.f().updateSpayHandler();
        }
        return mm.n.f17980a;
    }
}
