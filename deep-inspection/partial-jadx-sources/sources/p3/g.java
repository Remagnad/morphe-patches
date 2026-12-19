package p3;

import android.view.KeyEvent;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.view.animation.AnimationSet;
import com.google.android.material.tabs.SeslTabRoundRectIndicator;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.android.sdk.cover.ScoverState;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Animation.AnimationListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f19623a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ KeyEvent.Callback f19624b;

    public /* synthetic */ g(KeyEvent.Callback callback, int i6) {
        this.f19623a = i6;
        this.f19624b = callback;
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationEnd(Animation animation) {
        k kVar;
        int i6 = this.f19623a;
        KeyEvent.Callback callback = this.f19624b;
        switch (i6) {
            case 0:
                n nVar = (n) callback;
                if (!nVar.f19634i) {
                    nVar.j();
                } else {
                    nVar.I.setAlpha(ScoverState.TYPE_NFC_SMART_COVER);
                    nVar.I.start();
                    if (nVar.M && (kVar = nVar.f19633h) != null) {
                        ((cl.k) kVar).a();
                    }
                    nVar.f19646u = nVar.B.getTop();
                }
                break;
            case 1:
                ((SeslTabRoundRectIndicator) callback).f5238e = null;
                break;
            case 2:
                AnimationSet animationSet = new AnimationSet(true);
                animationSet.setFillAfter(true);
                AlphaAnimation alphaAnimation = new AlphaAnimation(1.0f, 0.0f);
                alphaAnimation.setDuration(400L);
                alphaAnimation.setFillAfter(true);
                animationSet.addAnimation(alphaAnimation);
                ((z6.i) callback).f26247u.startAnimation(alphaAnimation);
                break;
            default:
                gi.k.m(animation, "animation");
                ci.b bVar = (ci.b) callback;
                LogTagBuildersKt.info(bVar, "onAnimationEnd()");
                int i10 = ci.b.f4608l;
                bVar.a().setVisibility(8);
                bVar.dismiss();
                break;
        }
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationRepeat(Animation animation) {
        switch (this.f19623a) {
            case 0:
            case 1:
            case 2:
                break;
            default:
                gi.k.m(animation, "animation");
                break;
        }
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationStart(Animation animation) {
        switch (this.f19623a) {
            case 0:
            case 1:
            case 2:
                break;
            default:
                gi.k.m(animation, "animation");
                break;
        }
    }
}
