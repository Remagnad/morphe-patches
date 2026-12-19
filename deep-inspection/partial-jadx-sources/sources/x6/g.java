package x6;

import android.R;
import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.content.Context;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.WindowManager;
import android.view.animation.AnimationUtils;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25179e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m f25180h;

    public /* synthetic */ g(m mVar, int i6) {
        this.f25179e = i6;
        this.f25180h = mVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Context context;
        int i6 = this.f25179e;
        int i10 = 1;
        m mVar = this.f25180h;
        switch (i6) {
            case 0:
                if (mVar.f25201c != null && (context = mVar.f25200b) != null) {
                    WindowManager windowManager = (WindowManager) context.getSystemService("window");
                    DisplayMetrics displayMetrics = new DisplayMetrics();
                    windowManager.getDefaultDisplay().getRealMetrics(displayMetrics);
                    int i11 = displayMetrics.heightPixels;
                    int[] iArr = new int[2];
                    l lVar = mVar.f25201c;
                    lVar.getLocationOnScreen(iArr);
                    int height = (i11 - (lVar.getHeight() + iArr[1])) + ((int) lVar.getTranslationY());
                    if (height < mVar.f25209k) {
                        ViewGroup.LayoutParams layoutParams = lVar.getLayoutParams();
                        if (!(layoutParams instanceof ViewGroup.MarginLayoutParams)) {
                            Log.w(m.f25198s, "Unable to apply gesture inset because layout params are not MarginLayoutParams");
                        } else {
                            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                            marginLayoutParams.bottomMargin = (mVar.f25209k - height) + marginLayoutParams.bottomMargin;
                            lVar.requestLayout();
                        }
                        break;
                    }
                }
                break;
            case 1:
                mVar.c(3);
                break;
            default:
                l lVar2 = mVar.f25201c;
                if (lVar2 != null) {
                    ViewParent parent = lVar2.getParent();
                    int i12 = 0;
                    l lVar3 = mVar.f25201c;
                    if (parent != null) {
                        lVar3.setVisibility(0);
                    }
                    if (lVar3.getAnimationMode() != 1) {
                        int height2 = lVar3.getHeight();
                        ViewGroup.LayoutParams layoutParams2 = lVar3.getLayoutParams();
                        if (layoutParams2 instanceof ViewGroup.MarginLayoutParams) {
                            height2 += ((ViewGroup.MarginLayoutParams) layoutParams2).bottomMargin;
                        }
                        lVar3.setTranslationY(height2);
                        ValueAnimator valueAnimator = new ValueAnimator();
                        valueAnimator.setIntValues(height2, 0);
                        valueAnimator.setInterpolator(e6.a.f9220b);
                        valueAnimator.setDuration(250L);
                        valueAnimator.addListener(new c(mVar, i12));
                        valueAnimator.addUpdateListener(new d(mVar, height2));
                        valueAnimator.start();
                    } else {
                        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
                        valueAnimatorOfFloat.setInterpolator(e6.a.f9219a);
                        valueAnimatorOfFloat.addUpdateListener(new b(mVar, i12));
                        ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(0.8f, 1.0f);
                        valueAnimatorOfFloat2.setInterpolator(e6.a.f9222d);
                        valueAnimatorOfFloat2.addUpdateListener(new b(mVar, i10));
                        AnimatorSet animatorSet = new AnimatorSet();
                        animatorSet.playTogether(valueAnimatorOfFloat);
                        animatorSet.setInterpolator(AnimationUtils.loadInterpolator(mVar.f25200b, R.interpolator.decelerate_quad));
                        animatorSet.setDuration(500L);
                        animatorSet.addListener(new c(mVar, i10));
                        animatorSet.start();
                    }
                    break;
                }
                break;
        }
    }
}
