package ka;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.SelectMode;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistFastRecyclerView;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class t1 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16368e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ long f16369h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f16370i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f16371j;

    public /* synthetic */ t1(Object obj, Object obj2, long j10, int i6) {
        this.f16368e = i6;
        this.f16370i = obj;
        this.f16371j = obj2;
        this.f16369h = j10;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f16368e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        switch (this.f16368e) {
            case 0:
                gi.k.m(animator, "animator");
                ((um.a) this.f16370i).mo181invoke();
                y1 y1Var = (y1) this.f16371j;
                y1Var.getClass();
                AnimatorSet animatorSet = new AnimatorSet();
                animatorSet.setDuration(0L);
                ga.c cVar = y1Var.f16424v;
                if (cVar == null) {
                    gi.k.Z("applistContainerBinding");
                    throw null;
                }
                ApplistFastRecyclerView applistFastRecyclerView = cVar.f12092h;
                gi.k.l(applistFastRecyclerView, "applistContainerBinding.applistFastRecyclerView");
                for (View view : k9.a.B(applistFastRecyclerView)) {
                    animatorSet.setDuration(this.f16369h);
                    if (view instanceof ViewGroup) {
                        Iterator it = k9.a.B((ViewGroup) view).iterator();
                        while (it.hasNext()) {
                            ObjectAnimator objectAnimatorOfPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder((View) it.next(), PropertyValuesHolder.ofFloat((Property<?, Float>) View.ALPHA, 0.0f, 1.0f));
                            gi.k.l(objectAnimatorOfPropertyValuesHolder, "ofPropertyValuesHolder(\n…  )\n                    )");
                            animatorSet.play(objectAnimatorOfPropertyValuesHolder);
                        }
                    }
                }
                animatorSet.addListener(new m6.s(4, y1Var));
                animatorSet.start();
                return;
            default:
                gi.k.m(animator, "animator");
                return;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f16368e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f16368e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                ra.g0 g0Var = (ra.g0) this.f16370i;
                kotlin.jvm.internal.z zVar = (kotlin.jvm.internal.z) this.f16371j;
                LogTagBuildersKt.info(g0Var, "doOnStart " + zVar.f16619e);
                Honey.DefaultImpls.doOnStateChangeStart$default(g0Var, (HoneyState) zVar.f16619e, this.f16369h, false, 4, null);
                AppscreenViewModel appscreenViewModelG = g0Var.g();
                HoneyState honeyState = (HoneyState) zVar.f16619e;
                appscreenViewModelG.getClass();
                gi.k.m(honeyState, "newState");
                boolean zD = gi.k.d(honeyState, AppScreen.Normal.INSTANCE);
                MutableLiveData mutableLiveData = appscreenViewModelG.f6730m;
                if (zD || gi.k.d(honeyState, AppScreen.OpenPopupFolder.INSTANCE)) {
                    mutableLiveData.setValue(Boolean.TRUE);
                }
                if (zVar.f16619e instanceof SelectMode) {
                    g0Var.e().changeSelectStateStart();
                }
                if (!(zVar.f16619e instanceof AppScreen.Grid)) {
                    oa.g gVar = g0Var.f21501z;
                    if (gVar != null) {
                        View view = g0Var.getView();
                        View root = gVar.getRoot();
                        gi.k.l(root, "it.root");
                        ViewExtensionKt.removeView(view, root);
                    }
                    g0Var.f21501z = null;
                }
                break;
        }
    }
}
