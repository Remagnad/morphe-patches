package of;

import android.content.Context;
import android.view.View;
import com.honeyspace.sdk.source.entity.AddToHomeSharedEventData;
import com.honeyspace.ui.common.util.EditLockPopup;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class v3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19316e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19317h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v3(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19317h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        v3 v3Var = new v3(this.f19317h, continuation);
        v3Var.f19316e = obj;
        return v3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((v3) create((AddToHomeSharedEventData) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        AddToHomeSharedEventData addToHomeSharedEventData = (AddToHomeSharedEventData) this.f19316e;
        b5 b5Var = this.f19317h;
        View rootView = b5Var.getRootView();
        mm.n nVar = mm.n.f17980a;
        if (rootView == null || !b5Var.f18973r.getWorkspaceLock().getValue().booleanValue()) {
            WorkspaceViewModel.w(b5Var.k(), addToHomeSharedEventData.getItems(), b5Var.h().getDefaultRank().getValue().intValue(), addToHomeSharedEventData.getUpdate(), addToHomeSharedEventData.getSnapToPage(), null, addToHomeSharedEventData.getLoggingId(), 48);
            return nVar;
        }
        EditLockPopup editLockPopup = EditLockPopup.INSTANCE;
        Context context = b5Var.getContext();
        View rootView2 = rootView.getRootView();
        gi.k.l(rootView2, "view.rootView");
        EditLockPopup.createAndShow$default(editLockPopup, context, rootView2, false, null, 12, null);
        return nVar;
    }
}
