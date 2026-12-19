package y0;

import android.animation.ValueAnimator;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import androidx.viewpager2.widget.ViewPager2;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.gesture.inputconsumer.AssistantInputConsumer;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.AnimatableRecyclerView;
import com.honeyspace.transition.anim.RevealOutlineAnimation;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.samsung.app.honeyspace.edge.controller.traystate.TrayStateController;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g1 implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25855e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f25856h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f25857i;

    public /* synthetic */ g1(int i6, Object obj, Object obj2) {
        this.f25855e = i6;
        this.f25856h = obj;
        this.f25857i = obj2;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f25855e;
        Object obj = this.f25857i;
        Object obj2 = this.f25856h;
        switch (i6) {
            case 0:
                ((View) ((f.c1) ((f.u0) obj2).f10108h).f9935d.getParent()).invalidate();
                break;
            case 1:
                AssistantInputConsumer.onMotionEvent$lambda$1$lambda$0((AssistantInputConsumer) obj2, (ValueAnimator) obj, valueAnimator);
                break;
            case 2:
                ViewGroup.LayoutParams layoutParams = (ViewGroup.LayoutParams) obj2;
                View view = (View) obj;
                int i10 = AnimatableRecyclerView.f6339h;
                gi.k.m(view, "$view");
                Object animatedValue = valueAnimator.getAnimatedValue();
                gi.k.k(animatedValue, "null cannot be cast to non-null type kotlin.Int");
                layoutParams.height = ((Integer) animatedValue).intValue();
                view.setLayoutParams(layoutParams);
                break;
            case 3:
                RevealOutlineAnimation.createRevealAnimator$lambda$0((RevealOutlineAnimation) obj2, (View) obj, valueAnimator);
                break;
            case 4:
                eb.n1 n1Var = (eb.n1) obj2;
                HoneyState honeyState = (HoneyState) obj;
                gi.k.m(n1Var, "this$0");
                gi.k.m(honeyState, "$state");
                gi.k.m(valueAnimator, "anim");
                n1Var.f9488i.n(honeyState, valueAnimator.getAnimatedFraction());
                break;
            case 5:
                eb.i1 i1Var = (eb.i1) obj2;
                gi.k.m(i1Var, "$this_with");
                gi.k.m(valueAnimator, "it");
                i1Var.e(((ValueAnimator) obj).getAnimatedFraction());
                break;
            case 6:
                kotlin.jvm.internal.x xVar = (kotlin.jvm.internal.x) obj2;
                ViewPager2 viewPager2 = (ViewPager2) obj;
                gi.k.m(xVar, "$previousValue");
                gi.k.m(viewPager2, "$this_setCurrentItem");
                gi.k.m(valueAnimator, "valueAnimator");
                Object animatedValue2 = valueAnimator.getAnimatedValue();
                gi.k.k(animatedValue2, "null cannot be cast to non-null type kotlin.Int");
                int iIntValue = ((Integer) animatedValue2).intValue();
                float f10 = -(iIntValue - xVar.f16617e);
                w3.b bVar = viewPager2.f3611t;
                if (bVar.f24624b.f24649m) {
                    float f11 = bVar.f24628f - f10;
                    bVar.f24628f = f11;
                    int iRound = Math.round(f11 - bVar.f24629g);
                    bVar.f24629g += iRound;
                    long jUptimeMillis = SystemClock.uptimeMillis();
                    boolean z2 = bVar.f24623a.getOrientation() == 0;
                    int i11 = z2 ? iRound : 0;
                    if (z2) {
                        iRound = 0;
                    }
                    float f12 = z2 ? bVar.f24628f : 0.0f;
                    float f13 = z2 ? 0.0f : bVar.f24628f;
                    bVar.f24625c.scrollBy(i11, iRound);
                    MotionEvent motionEventObtain = MotionEvent.obtain(bVar.f24630h, jUptimeMillis, 2, f12, f13, 0);
                    bVar.f24626d.addMovement(motionEventObtain);
                    motionEventObtain.recycle();
                }
                xVar.f16617e = iIntValue;
                break;
            case 7:
                TaskView taskView = (TaskView) obj2;
                int i12 = TaskView.f7292v;
                gi.k.m(taskView, "this$0");
                gi.k.m(valueAnimator, "it");
                BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(taskView), null, null, new ie.v1((ValueAnimator) obj, taskView, null), 3, null);
                break;
            case 8:
                qe.k kVar = (qe.k) obj;
                gi.k.m(kVar, "this$0");
                gi.k.m(valueAnimator, "it");
                Object animatedValue3 = ((ValueAnimator) obj2).getAnimatedValue();
                gi.k.k(animatedValue3, "null cannot be cast to non-null type kotlin.Float");
                BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(kVar.f20890e), null, null, new qe.h(kVar, ((Float) animatedValue3).floatValue(), null), 3, null);
                break;
            default:
                TrayStateController.lambda$setDescriptionAnim$2((View) obj, (View) obj2, valueAnimator);
                break;
        }
    }

    public /* synthetic */ g1(View view, View view2) {
        this.f25855e = 9;
        this.f25857i = view;
        this.f25856h = view2;
    }
}
