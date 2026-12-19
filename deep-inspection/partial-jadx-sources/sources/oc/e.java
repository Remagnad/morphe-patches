package oc;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.util.Property;
import android.view.View;
import android.view.animation.LinearInterpolator;
import android.view.animation.PathInterpolator;
import com.honeyspace.common.Rune;
import com.honeyspace.ui.honeypots.overlayapps.presentation.OverlayAppsContainerView;
import eb.k1;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class e {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final long f18872g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final LinearInterpolator f18873h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final PathInterpolator f18874i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final PathInterpolator f18875j;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f18876a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int[] f18877b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int[] f18878c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CoroutineScope f18879d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k f18880e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final f f18881f;

    static {
        f18872g = Rune.Companion.getSUPPORT_REALTIME_BLUR() ? 100L : 200L;
        f18873h = new LinearInterpolator();
        f18874i = new PathInterpolator(0.33f, 0.0f, 0.67f, 1.0f);
        f18875j = new PathInterpolator(0.22f, 0.25f, 0.0f, 1.0f);
    }

    public e(OverlayAppsContainerView overlayAppsContainerView, int[] iArr, int[] iArr2, CoroutineScope coroutineScope, k kVar, f fVar) {
        gi.k.m(iArr, "buttonPos");
        gi.k.m(iArr2, "buttonSize");
        gi.k.m(coroutineScope, "scope");
        this.f18876a = overlayAppsContainerView;
        this.f18877b = iArr;
        this.f18878c = iArr2;
        this.f18879d = coroutineScope;
        this.f18880e = kVar;
        this.f18881f = fVar;
    }

    public final void a(boolean z2) {
        long j10;
        float f10;
        this.f18881f.a();
        int[] iArr = this.f18877b;
        int i6 = iArr[0];
        int[] iArr2 = this.f18878c;
        float f11 = (iArr2[0] / 2) + i6;
        View view = this.f18876a;
        view.setPivotX(f11);
        int i10 = 1;
        view.setPivotY((iArr2[1] / 2) + iArr[1]);
        float f12 = 0.5f;
        float f13 = 0.0f;
        float f14 = 1.0f;
        if (z2) {
            j10 = f18872g;
            f10 = 1.0f;
        } else {
            j10 = 0;
            f10 = 0.0f;
            f13 = 1.0f;
            f14 = 0.5f;
            f12 = 1.0f;
        }
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view, (Property<View, Float>) View.ALPHA, f13, f10);
        objectAnimatorOfFloat.setDuration(z2 ? 250L : 200L);
        PathInterpolator pathInterpolator = f18874i;
        objectAnimatorOfFloat.setInterpolator(z2 ? f18873h : pathInterpolator);
        ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(view, View.SCALE_X.getName(), f12, f14);
        ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(view, View.SCALE_Y.getName(), f12, f14);
        objectAnimatorOfFloat3.addUpdateListener(new k1(z2, i10, this));
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.playTogether(objectAnimatorOfFloat2, objectAnimatorOfFloat3);
        animatorSet.setDuration(z2 ? 450L : 200L);
        if (z2) {
            pathInterpolator = f18875j;
        }
        animatorSet.setInterpolator(pathInterpolator);
        AnimatorSet animatorSet2 = new AnimatorSet();
        animatorSet2.setStartDelay(j10);
        animatorSet2.playTogether(objectAnimatorOfFloat, animatorSet);
        animatorSet2.addListener(new d(this, z2));
        animatorSet2.start();
    }
}
