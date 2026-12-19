package androidx.activity;

import a4.b0;
import a4.d0;
import a4.z;
import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import androidx.recyclerview.widget.x1;
import com.android.systemui.plugins.omni.AssistStateManager;
import com.android.systemui.shared.plugins.PluginActionManager;
import com.honeyspace.common.boost.TaskBooster;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.extradisplaygesture.ExtraDisplayInputHandler;
import com.honeyspace.gesture.inputconsumer.BackInputConsumer;
import com.honeyspace.gesture.inputconsumer.InputConsumerProxy;
import com.honeyspace.gesture.inputconsumer.RecentInputConsumer;
import com.honeyspace.gesture.presentation.TaskListContainer;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.AnimatableRecyclerView;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.EnterAnimateRecyclerView;
import com.honeyspace.transition.delegate.AppCloseAnimationDelegate;
import com.honeyspace.transition.floating.FloatingWidgetView;
import com.honeyspace.transition.remote.RemoteAnimationTargets;
import com.honeyspace.ui.common.ViewDrawingMonitor;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.quickoption.DeleteFolder;
import com.samsung.context.sdk.samsunganalytics.LogBuilders;
import f3.r;
import f3.u;
import f9.l0;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Map;
import m6.s;
import s9.p0;
import y0.g1;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f640e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f641h;

    public /* synthetic */ b(int i6, Object obj) {
        this.f640e = i6;
        this.f641h = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        EditText editTextA;
        switch (this.f640e) {
            case 0:
                ((i) this.f641h).invalidateMenu();
                return;
            case 1:
                j.a((j) this.f641h);
                return;
            case 2:
                ((p) this.f641h).b();
                return;
            case 3:
            case 9:
            case 10:
            default:
                DeleteFolder.deleteFolder$lambda$2((DeleteFolder) this.f641h);
                return;
            case 4:
                v1.b bVar = (v1.b) this.f641h;
                int i6 = v1.b.f24189k;
                gi.k.m(bVar, "this$0");
                bVar.itemView.setPressed(false);
                return;
            case 5:
                u uVar = (u) this.f641h;
                synchronized (uVar.f10284m) {
                    uVar.f10278g = false;
                    r rVar = uVar.f10280i;
                    synchronized (rVar) {
                        Arrays.fill(rVar.f10263b, false);
                        rVar.f10265d = true;
                    }
                }
                return;
            case 6:
                d0 d0Var = (d0) this.f641h;
                b0 b0Var = d0Var.f57d;
                if (b0Var == null) {
                    return;
                }
                Object obj = b0Var.f47a;
                if (obj != null) {
                    synchronized (d0Var) {
                        Iterator it = new ArrayList(d0Var.f54a).iterator();
                        while (it.hasNext()) {
                            ((z) it.next()).onResult(obj);
                        }
                    }
                    return;
                }
                Throwable th2 = b0Var.f48b;
                synchronized (d0Var) {
                    ArrayList arrayList = new ArrayList(d0Var.f55b);
                    if (arrayList.isEmpty()) {
                        m4.b.c("Lottie encountered an error but no failure listener was added:", th2);
                        return;
                    }
                    Iterator it2 = arrayList.iterator();
                    while (it2.hasNext()) {
                        ((z) it2.next()).onResult(th2);
                    }
                    return;
                }
            case 7:
                ((AssistStateManager) this.f641h).lambda$requestUpdateIsOmniAware$3();
                return;
            case 8:
                ((PluginActionManager) this.f641h).lambda$loadAll$0();
                return;
            case 11:
                ((a7.d) this.f641h).t(true);
                return;
            case 12:
                a7.i iVar = (a7.i) this.f641h;
                boolean zIsPopupShowing = iVar.f173e.isPopupShowing();
                iVar.t(zIsPopupShowing);
                iVar.f178j = zIsPopupShowing;
                return;
            case 13:
                TaskBooster.EXPIRE_BOOST$lambda$0((TaskBooster) this.f641h);
                return;
            case 14:
                ((ExtraDisplayInputHandler) this.f641h).endSubHomeGestureTransition();
                return;
            case 15:
                BackInputConsumer.injectKey$lambda$0((BackInputConsumer) this.f641h);
                return;
            case 16:
                InputConsumerProxy.end$lambda$0((InputConsumerProxy) this.f641h);
                return;
            case 17:
                RecentInputConsumer.injectKey$lambda$0((RecentInputConsumer) this.f641h);
                return;
            case 18:
                ((TaskListContainer) this.f641h).lambda$onViewRemoved$2();
                return;
            case 19:
                l0 l0Var = (l0) this.f641h;
                gi.k.m(l0Var, "this$0");
                l0Var.d();
                return;
            case 20:
                String str = (String) this.f641h;
                i9.c cVar = i9.c.f14208e;
                gi.k.m(str, "$eventId");
                Map<String, String> mapBuild = new LogBuilders.EventBuilder().setEventId("FD_".concat(str)).build();
                gi.k.l(mapBuild, "EventBuilder()\n         …                 .build()");
                i9.c.f14208e.getClass();
                i9.c.h(mapBuild);
                return;
            case 21:
                p0 p0Var = (p0) this.f641h;
                gi.k.m(p0Var, "this$0");
                EnterAnimateRecyclerView enterAnimateRecyclerView = p0Var.f22248g;
                if (enterAnimateRecyclerView == null || !enterAnimateRecyclerView.canScrollVertically(p0Var.f22243b)) {
                    return;
                }
                enterAnimateRecyclerView.scrollToPosition(0);
                return;
            case 22:
                AnimatableRecyclerView animatableRecyclerView = (AnimatableRecyclerView) this.f641h;
                int i10 = AnimatableRecyclerView.f6339h;
                gi.k.m(animatableRecyclerView, "this$0");
                int measuredHeight = animatableRecyclerView.getMeasuredHeight();
                int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(0, 0);
                int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(16777215, Integer.MIN_VALUE);
                x1 layoutManager = animatableRecyclerView.getLayoutManager();
                if (layoutManager != null) {
                    layoutManager.f3508l = true;
                }
                animatableRecyclerView.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
                int measuredHeight2 = animatableRecyclerView.getMeasuredHeight();
                ViewGroup.LayoutParams layoutParams = animatableRecyclerView.getLayoutParams();
                ValueAnimator valueAnimatorOfInt = ValueAnimator.ofInt(measuredHeight, measuredHeight2);
                valueAnimatorOfInt.addUpdateListener(new g1(2, layoutParams, animatableRecyclerView));
                valueAnimatorOfInt.setDuration(animatableRecyclerView.f6340e);
                valueAnimatorOfInt.addListener(new s(3, animatableRecyclerView));
                valueAnimatorOfInt.start();
                return;
            case 23:
                y9.b bVar2 = (y9.b) this.f641h;
                gi.k.m(bVar2, "this$0");
                aa.e eVar = bVar2.f25995e;
                if (eVar == null || (editTextA = eVar.a()) == null) {
                    return;
                }
                LogTagBuildersKt.info(bVar2, "showKeyboard " + editTextA + " " + editTextA.getWindowToken());
                hi.a.d(editTextA);
                return;
            case 24:
                AppCloseAnimationDelegate.createWidgetCloseMultiValueAnimation$lambda$30((FloatingWidgetView) this.f641h);
                return;
            case 25:
                ((AnimatorSet) this.f641h).end();
                return;
            case 26:
                RemoteAnimationTargets.release$lambda$5((RemoteAnimationTargets) this.f641h);
                return;
            case 27:
                ViewDrawingMonitor.unRegister$lambda$0((ViewDrawingMonitor) this.f641h);
                return;
            case 28:
                IconView.stopBounceAnimation$lambda$32((IconView) this.f641h);
                return;
        }
    }
}
