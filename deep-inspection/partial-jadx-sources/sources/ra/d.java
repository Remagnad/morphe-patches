package ra;

import android.animation.ValueAnimator;
import android.graphics.PointF;
import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.ui.common.drag.DragVIProvider;
import com.honeyspace.ui.honeypots.appscreen.presentation.AppscreenContainerView;
import com.honeyspace.ui.honeypots.homescreen.presentation.HomeView;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class d implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21464e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f21465h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ DragVIProvider f21466i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ PointF f21467j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ boolean f21468k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ PointF f21469l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ FrameLayout f21470m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ FrameLayout f21471n;

    public /* synthetic */ d(View view, DragVIProvider dragVIProvider, FrameLayout frameLayout, PointF pointF, boolean z2, FrameLayout frameLayout2, PointF pointF2, int i6) {
        this.f21464e = i6;
        this.f21465h = view;
        this.f21466i = dragVIProvider;
        this.f21470m = frameLayout;
        this.f21467j = pointF;
        this.f21468k = z2;
        this.f21471n = frameLayout2;
        this.f21469l = pointF2;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f21464e;
        FrameLayout frameLayout = this.f21471n;
        FrameLayout frameLayout2 = this.f21470m;
        switch (i6) {
            case 0:
                AppscreenContainerView.a(this.f21465h, this.f21466i, (AppscreenContainerView) frameLayout2, this.f21467j, this.f21468k, (AppscreenContainerView) frameLayout, this.f21469l, valueAnimator);
                break;
            default:
                HomeView.b(this.f21465h, this.f21466i, (HomeView) frameLayout2, this.f21467j, this.f21468k, (HomeView) frameLayout, this.f21469l, valueAnimator);
                break;
        }
    }
}
