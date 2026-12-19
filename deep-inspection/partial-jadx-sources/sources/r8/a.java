package r8;

import android.view.animation.Interpolator;
import android.view.animation.PathInterpolator;
import com.honeyspace.gesture.presentation.EmptyMessagePanel;
import com.honeyspace.gesture.presentation.GestureTaskListView;
import com.honeyspace.gesture.presentation.RecentEnteringAnimationHelper;
import com.honeyspace.transition.anim.Interpolators;
import com.honeyspace.ui.common.util.FastRecyclerViewAnimUtil;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Interpolator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21330a;

    public /* synthetic */ a(int i6) {
        this.f21330a = i6;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // android.animation.TimeInterpolator
    public final float getInterpolation(float f10) {
        float f11;
        float f12;
        switch (this.f21330a) {
            case 0:
                f11 = f10 - 1.0f;
                f12 = f11 * f11;
                return (f12 * f11) + 1;
            case 1:
                f11 = f10 - 1.0f;
                f12 = f11 * f11 * f11 * f11;
                return (f12 * f11) + 1;
            case 2:
                return EmptyMessagePanel.getDisappearingEmptyMessagePanelWithAnimation$lambda$5$lambda$1(f10);
            case 3:
                return GestureTaskListView.scrollInterpolator$lambda$0(f10);
            case 4:
                return RecentEnteringAnimationHelper.scrollInterpolator$lambda$0(f10);
            case 5:
                return Interpolators.clampToProgress$lambda$0(f10);
            case 6:
                return FastRecyclerViewAnimUtil.SCROLL$lambda$0(f10);
            case 7:
                PathInterpolator pathInterpolator = je.b.f15498a;
                f11 = f10 - 1.0f;
                f12 = f11 * f11;
                return (f12 * f11) + 1;
            default:
                PathInterpolator pathInterpolator2 = je.b.f15498a;
                f11 = f10 - 1.0f;
                f12 = f11 * f11 * f11 * f11;
                return (f12 * f11) + 1;
        }
    }
}
