package xd;

import android.animation.ValueAnimator;
import android.graphics.Rect;
import android.view.View;
import android.view.animation.PathInterpolator;
import com.android.systemui.shared.navigationbar.RegionSamplingHelper;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarGesturesLayout;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements RegionSamplingHelper.SamplingCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ NavigationBarGesturesLayout f25482a;

    public f(NavigationBarGesturesLayout navigationBarGesturesLayout) {
        this.f25482a = navigationBarGesturesLayout;
    }

    @Override // com.android.systemui.shared.navigationbar.RegionSamplingHelper.SamplingCallback
    public final Rect getSampledRegion(View view) {
        int i6 = NavigationBarGesturesLayout.D;
        return this.f25482a.h();
    }

    @Override // com.android.systemui.shared.navigationbar.RegionSamplingHelper.SamplingCallback
    public final boolean isSamplingEnabled() {
        ud.a aVar = this.f25482a.f7208v;
        if (aVar != null) {
            TaskbarViewModel taskbarViewModel = aVar.f23799v;
            return taskbarViewModel != null && ((Number) taskbarViewModel.K.getValue()).intValue() == 1 && ((Number) taskbarViewModel.I.getValue()).intValue() == 1;
        }
        gi.k.Z("dataBinding");
        throw null;
    }

    @Override // com.android.systemui.shared.navigationbar.RegionSamplingHelper.SamplingCallback
    public final void onRegionDarknessChanged(boolean z2) {
        int i6 = NavigationBarGesturesLayout.D;
        NavigationBarGesturesLayout navigationBarGesturesLayout = this.f25482a;
        navigationBarGesturesLayout.getClass();
        float f10 = z2 ? 1.0f : 0.0f;
        if (navigationBarGesturesLayout.f7195i == f10) {
            return;
        }
        navigationBarGesturesLayout.f7195i = f10;
        navigationBarGesturesLayout.f7194h.cancel();
        navigationBarGesturesLayout.f7194h.removeAllUpdateListeners();
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(f10, 1 - f10);
        gi.k.l(valueAnimatorOfFloat, "ofFloat(startFloat, 1 - startFloat)");
        navigationBarGesturesLayout.f7194h = valueAnimatorOfFloat;
        valueAnimatorOfFloat.addUpdateListener(new a7.g(8, navigationBarGesturesLayout));
        navigationBarGesturesLayout.f7194h.setDuration(1700L);
        navigationBarGesturesLayout.f7194h.setInterpolator(new PathInterpolator(0.0f, 0.0f, 0.2f, 1.0f));
        navigationBarGesturesLayout.f7194h.start();
    }
}
