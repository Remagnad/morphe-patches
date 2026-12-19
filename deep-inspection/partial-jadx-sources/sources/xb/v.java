package xb;

import android.view.LayoutInflater;
import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.honeypots.homescreen.droptargetbar.CancelDropTarget;
import com.honeyspace.ui.honeypots.homescreen.droptargetbar.CancelDropTargetBar;
import com.sec.android.app.launcher.R;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f25388e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m0 f25389h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(m0 m0Var, Continuation continuation) {
        super(2, continuation);
        this.f25389h = m0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        v vVar = new v(this.f25389h, continuation);
        vVar.f25388e = ((Boolean) obj).booleanValue();
        return vVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        v vVar = (v) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        vVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f25388e;
        m0 m0Var = this.f25389h;
        LogTagBuildersKt.info(m0Var, "IsShowDropTargetBar " + z2);
        if (m0Var.getRootView() != null) {
            if (z2) {
                rb.a aVar = m0Var.I;
                if (aVar != null && aVar.f21570e.getOnHidden() == null) {
                    View view = m0Var.getView();
                    View root = aVar.getRoot();
                    gi.k.l(root, "dropTargetBar.root");
                    ViewExtensionKt.removeView(view, root);
                }
                LayoutInflater layoutInflater = m0Var.getLayoutInflater();
                int i6 = rb.a.f21569i;
                rb.a aVar2 = (rb.a) ViewDataBinding.inflateInternal(layoutInflater, R.layout.drop_target_bar, null, false, DataBindingUtil.getDefaultComponent());
                FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -2);
                View view2 = m0Var.getView();
                View root2 = aVar2.getRoot();
                gi.k.l(root2, "root");
                ViewExtensionKt.addView(view2, root2, layoutParams);
                aVar2.setLifecycleOwner(m0Var);
                m0Var.I = aVar2;
                m0Var.getView().postDelayed(new g(m0Var, 1), 1L);
            } else {
                rb.a aVar3 = m0Var.I;
                if (aVar3 != null) {
                    u uVar = new u(aVar3, m0Var);
                    CancelDropTargetBar cancelDropTargetBar = aVar3.f21571h;
                    cancelDropTargetBar.getClass();
                    CancelDropTarget cancelDropTarget = cancelDropTargetBar.f6883i;
                    if (cancelDropTarget == null) {
                        gi.k.Z("dropTarget");
                        throw null;
                    }
                    i1.a aVar4 = new i1.a(16, cancelDropTargetBar, uVar);
                    if (cancelDropTarget.f6870e || cancelDropTarget.f6874k) {
                        cancelDropTarget.f6879p = aVar4;
                    } else {
                        aVar4.mo181invoke();
                    }
                }
            }
        }
        return mm.n.f17980a;
    }
}
