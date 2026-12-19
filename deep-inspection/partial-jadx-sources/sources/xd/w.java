package xd;

import android.view.ViewGroup;
import android.widget.RelativeLayout;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarButtonsLayout;
import com.sec.android.app.launcher.R;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class w extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f25591e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f25592h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f25592h = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        w wVar = new w(this.f25592h, continuation);
        wVar.f25591e = ((Number) obj).intValue();
        return wVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        w wVar = (w) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        wVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f25591e;
        r0 r0Var = this.f25592h;
        NavigationBarButtonsLayout navigationBarButtonsLayout = r0Var.F;
        if (navigationBarButtonsLayout == null) {
            gi.k.Z("navigationBarButtonsLayout");
            throw null;
        }
        ViewGroup.LayoutParams layoutParams = navigationBarButtonsLayout.getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams");
        RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) layoutParams;
        if (i6 != 0) {
            layoutParams2.removeRule(1);
            layoutParams2.addRule(0, R.id.right_contextual_button);
            NavigationBarButtonsLayout navigationBarButtonsLayout2 = r0Var.F;
            if (navigationBarButtonsLayout2 == null) {
                gi.k.Z("navigationBarButtonsLayout");
                throw null;
            }
            navigationBarButtonsLayout2.setLayoutParams(layoutParams2);
        } else {
            layoutParams2.removeRule(0);
            layoutParams2.addRule(1, R.id.left_contextual_button);
            NavigationBarButtonsLayout navigationBarButtonsLayout3 = r0Var.F;
            if (navigationBarButtonsLayout3 == null) {
                gi.k.Z("navigationBarButtonsLayout");
                throw null;
            }
            navigationBarButtonsLayout3.setLayoutParams(layoutParams2);
        }
        NavigationBarButtonsLayout navigationBarButtonsLayout4 = r0Var.F;
        if (navigationBarButtonsLayout4 == null) {
            gi.k.Z("navigationBarButtonsLayout");
            throw null;
        }
        navigationBarButtonsLayout4.requestLayout();
        r0Var.i(true);
        return mm.n.f17980a;
    }
}
