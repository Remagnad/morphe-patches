package c1;

import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import androidx.core.widget.NestedScrollView;
import com.honeyspace.transition.data.AppTransitionParams;

/* JADX INFO: loaded from: classes.dex */
public final class i implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3946e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ NestedScrollView f3947h;

    public /* synthetic */ i(NestedScrollView nestedScrollView, int i6) {
        this.f3946e = i6;
        this.f3947h = nestedScrollView;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f3946e;
        boolean z2 = false;
        NestedScrollView nestedScrollView = this.f3947h;
        switch (i6) {
            case 0:
                float f10 = NestedScrollView.f1667j0;
                nestedScrollView.getClass();
                if (nestedScrollView.M) {
                    if (nestedScrollView.getChildCount() <= 0 || !(nestedScrollView.getChildAt(0) instanceof ViewGroup)) {
                        z2 = true;
                    } else {
                        ViewGroup viewGroup = (ViewGroup) nestedScrollView.getChildAt(0);
                        if (viewGroup.getHeight() < nestedScrollView.getHeight()) {
                            Log.i("NestedScrollView", "GTT HSC not support : Small Height child");
                        } else {
                            for (int i10 = 0; i10 < viewGroup.getChildCount(); i10++) {
                                View childAt = viewGroup.getChildAt(i10);
                                if (childAt.getVisibility() != 8 && (childAt.canScrollVertically(1) || childAt.canScrollVertically(-1))) {
                                    Log.i("NestedScrollView", "GTT HSC not support : Some child view can scroll index: " + i10 + " " + childAt);
                                }
                            }
                            z2 = true;
                        }
                    }
                    nestedScrollView.L = z2;
                    nestedScrollView.I = z2;
                    return;
                }
                return;
            case 1:
                nestedScrollView.x(0 - nestedScrollView.getScrollX(), 0 - nestedScrollView.getScrollY(), AppTransitionParams.TransitionParams.CLOSING_TRANSITION_DURATION_MS);
                return;
            case 2:
                float f11 = NestedScrollView.f1667j0;
                nestedScrollView.getClass();
                throw null;
            case 3:
                float f12 = NestedScrollView.f1667j0;
                nestedScrollView.getClass();
                throw null;
            case 4:
                nestedScrollView.setupGoToTop(0);
                return;
            default:
                nestedScrollView.f1682k.onAbsorb(10000);
                nestedScrollView.invalidate();
                return;
        }
    }
}
