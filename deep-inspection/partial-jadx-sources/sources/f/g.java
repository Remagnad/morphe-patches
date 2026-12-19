package f;

import android.view.View;
import android.widget.ImageView;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.ui.common.taskbar.TaskbarVisibilityController;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarButtonsLayout;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class g implements View.OnLayoutChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9968e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f9969h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f9970i;

    public /* synthetic */ g(LogTag logTag, Object obj, int i6) {
        this.f9968e = i6;
        this.f9969h = logTag;
        this.f9970i = obj;
    }

    @Override // android.view.View.OnLayoutChangeListener
    public final void onLayoutChange(View view, int i6, int i10, int i11, int i12, int i13, int i14, int i15, int i16) {
        int i17 = this.f9968e;
        int i18 = 1;
        Object obj = this.f9970i;
        Object obj2 = this.f9969h;
        switch (i17) {
            case 0:
                view.post(new androidx.activity.e(1, this));
                return;
            case 1:
                View view2 = (View) obj2;
                if (view2.getVisibility() == 0) {
                    int i19 = z6.i.f26232y;
                    ((z6.i) obj).e(view2);
                    return;
                }
                return;
            case 2:
                gi.k.m(view, "view");
                view.removeOnLayoutChangeListener(this);
                ImageView imageView = (ImageView) obj;
                ((i8.g) obj2).f14139s = imageView;
                imageView.setVisibility(8);
                return;
            default:
                gi.k.m(view, "view");
                view.removeOnLayoutChangeListener(this);
                xd.r0 r0Var = (xd.r0) obj2;
                ud.a aVar = (ud.a) obj;
                View root = aVar.getRoot();
                gi.k.l(root, "root");
                yd.b bVar = new yd.b(root, aVar, r0Var.l(), r0Var.k());
                r0Var.L = bVar;
                bVar.b();
                aVar.f23790m.addOnLayoutChangeListener(new xd.n(r0Var, 0));
                aVar.f23794q.addOnLayoutChangeListener(new xd.n(r0Var, i18));
                r0Var.p(0, true);
                xd.r0.f(r0Var);
                xd.r0.b(r0Var);
                xd.r0.c(r0Var);
                xd.r0.e(r0Var);
                FlowKt.launchIn(FlowKt.onEach(r0Var.l().X, new xd.h0(r0Var, null)), r0Var.getHoneyPotScope());
                FlowKt.launchIn(FlowKt.onEach(r0Var.f25575u.getIconSource().getIconCacheResetForTaskbar(), new xd.t(r0Var, null)), r0Var.getHoneyPotScope());
                if (!r0Var.T && r0Var.n()) {
                    xd.r0.g(r0Var);
                }
                NavigationBarButtonsLayout navigationBarButtonsLayout = r0Var.F;
                if (navigationBarButtonsLayout == null) {
                    gi.k.Z("navigationBarButtonsLayout");
                    throw null;
                }
                navigationBarButtonsLayout.post(new android.support.v4.media.j(r0Var, aVar, 7));
                if (!((Boolean) r0Var.l().f7259p.getValue()).booleanValue()) {
                    FlowKt.launchIn(FlowKt.onEach(r0Var.l().G, new xd.q(r0Var, null)), r0Var.getHoneyPotScope());
                    if (Rune.Companion.getHOME_SUPPORT_FLOATING_TASKBAR()) {
                        FlowKt.launchIn(FlowKt.onEach(r0Var.l().Z, new xd.r(r0Var, null)), r0Var.getHoneyPotScope());
                    }
                }
                xd.r0.d(r0Var);
                TaskbarVisibilityController.updateVisibility$default(r0Var.f25576v, false, 0L, 3, null);
                return;
        }
    }

    public /* synthetic */ g(Object obj, View view, int i6) {
        this.f9968e = i6;
        this.f9970i = obj;
        this.f9969h = view;
    }
}
