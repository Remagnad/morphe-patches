package f6;

import android.animation.ValueAnimator;
import android.util.Log;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.appbar.SeslImmersiveScrollBehavior;

/* JADX INFO: loaded from: classes.dex */
public final class l implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int[] f10363e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ CoordinatorLayout f10364h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppBarLayout f10365i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ SeslImmersiveScrollBehavior f10366j;

    public l(SeslImmersiveScrollBehavior seslImmersiveScrollBehavior, int[] iArr, CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout) {
        this.f10366j = seslImmersiveScrollBehavior;
        this.f10363e = iArr;
        this.f10364h = coordinatorLayout;
        this.f10365i = appBarLayout;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        SeslImmersiveScrollBehavior seslImmersiveScrollBehavior = this.f10366j;
        if (seslImmersiveScrollBehavior.L == null) {
            Log.e("SeslImmersiveScrollBehavior", "mTargetView is null");
            return;
        }
        int iIntValue = ((Integer) valueAnimator.getAnimatedValue()).intValue();
        int i6 = seslImmersiveScrollBehavior.f4993b0 - iIntValue;
        this.f10363e[0] = i6;
        seslImmersiveScrollBehavior.L.scrollBy(0, -i6);
        seslImmersiveScrollBehavior.y(this.f10364h, this.f10365i, iIntValue);
        seslImmersiveScrollBehavior.f4993b0 = iIntValue;
    }
}
