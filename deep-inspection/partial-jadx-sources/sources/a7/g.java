package a7;

import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.view.ViewGroup;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.gesture.presentation.RecentEnteringAnimationHelper;
import com.honeyspace.gesture.presentation.ScrollScaleUpAnimationHelper;
import com.honeyspace.transition.anim.ContentsAnimator;
import com.honeyspace.ui.common.taskScene.TaskSceneView;
import com.honeyspace.ui.common.tips.TaskbarRecentTips;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarGesturesLayout;
import com.honeyspace.ui.honeypots.taskbar.presentation.TaskbarView;
import com.samsung.app.honeyspace.edge.ui.view.CocktailSettingView;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f170e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f171h;

    public /* synthetic */ g(int i6, Object obj) {
        this.f170e = i6;
        this.f171h = obj;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f170e;
        Object obj = this.f171h;
        switch (i6) {
            case 0:
                i iVar = (i) obj;
                iVar.getClass();
                iVar.f208d.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
                break;
            case 1:
                RecentEnteringAnimationHelper.animateToRecent$lambda$7$lambda$4$lambda$3((RecentEnteringAnimationHelper) obj, valueAnimator);
                break;
            case 2:
                RecentEnteringAnimationHelper.animateToRecent$lambda$7$lambda$6$lambda$5((TaskSceneView) obj, valueAnimator);
                break;
            case 3:
                ScrollScaleUpAnimationHelper.startTaskListScaleUpAnimation$lambda$4$lambda$3$lambda$2((ScrollScaleUpAnimationHelper) obj, valueAnimator);
                break;
            case 4:
                ContentsAnimator.create$lambda$3$lambda$0((ContentsAnimator) obj, valueAnimator);
                break;
            case 5:
                TaskbarRecentTips.hide$lambda$9$lambda$7((TaskbarRecentTips) obj, valueAnimator);
                break;
            case 6:
                TaskbarTips.hide$lambda$4((TaskbarTips) obj, valueAnimator);
                break;
            case 7:
                ViewGroup viewGroup = (ViewGroup) obj;
                gi.k.m(viewGroup, "$viewGroup");
                gi.k.m(valueAnimator, "animation");
                ViewGroup.LayoutParams layoutParams = viewGroup.getLayoutParams();
                Object animatedValue = valueAnimator.getAnimatedValue();
                gi.k.k(animatedValue, "null cannot be cast to non-null type kotlin.Int");
                layoutParams.width = ((Integer) animatedValue).intValue();
                viewGroup.requestLayout();
                break;
            case 8:
                NavigationBarGesturesLayout.a((NavigationBarGesturesLayout) obj, valueAnimator);
                break;
            case 9:
                ud.a aVar = (ud.a) obj;
                gi.k.m(aVar, "$binding");
                gi.k.m(valueAnimator, "animator");
                TaskbarView taskbarView = aVar.f23794q;
                gi.k.l(taskbarView, "binding.taskBar");
                Object animatedValue2 = valueAnimator.getAnimatedValue();
                gi.k.k(animatedValue2, "null cannot be cast to non-null type kotlin.Float");
                ViewExtensionKt.setScale(taskbarView, ((Float) animatedValue2).floatValue());
                break;
            case 10:
                ie.f fVar = (ie.f) obj;
                int i10 = ie.f.f14344u;
                gi.k.m(fVar, "this$0");
                gi.k.m(valueAnimator, "value");
                Object animatedValue3 = valueAnimator.getAnimatedValue();
                gi.k.k(animatedValue3, "null cannot be cast to non-null type kotlin.Float");
                fVar.getTaskListViewModel().v(1 - ((Float) animatedValue3).floatValue());
                break;
            case 11:
                ie.u uVar = (ie.u) obj;
                gi.k.m(uVar, "this$0");
                gi.k.m(valueAnimator, "it");
                Object animatedValue4 = valueAnimator.getAnimatedValue();
                gi.k.k(animatedValue4, "null cannot be cast to non-null type kotlin.Float");
                uVar.a(((Float) animatedValue4).floatValue());
                break;
            case 12:
                qe.k kVar = (qe.k) obj;
                gi.k.m(kVar, "this$0");
                gi.k.m(valueAnimator, "valueAnimator");
                ObjectAnimator objectAnimator = kVar.f20898o;
                if (objectAnimator != null) {
                    Object animatedValue5 = valueAnimator.getAnimatedValue();
                    gi.k.k(animatedValue5, "null cannot be cast to non-null type kotlin.Float");
                    objectAnimator.setCurrentFraction(((Float) animatedValue5).floatValue());
                }
                break;
            case 13:
                al.b bVar = (al.b) obj;
                int i11 = al.b.f516h;
                bVar.getClass();
                bVar.e(((Float) valueAnimator.getAnimatedValue()).floatValue());
                break;
            default:
                CocktailSettingView cocktailSettingView = (CocktailSettingView) obj;
                int i12 = CocktailSettingView.f8093k;
                cocktailSettingView.getClass();
                cocktailSettingView.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
                break;
        }
    }
}
