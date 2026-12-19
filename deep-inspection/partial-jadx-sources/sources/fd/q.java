package fd;

import android.view.View;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ View f11118e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y f11119h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(View view, y yVar, Continuation continuation) {
        super(2, continuation);
        this.f11118e = view;
        this.f11119h = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q(this.f11118e, this.f11119h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        q qVar = (q) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        qVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ViewExtensionKt.removeFromParent(this.f11118e);
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f11119h.f11163k, HomeScreen.Drag.INSTANCE, 0.0f, false, false, false, false, false, 450L, 0.0f, 382, null);
        return mm.n.f17980a;
    }
}
