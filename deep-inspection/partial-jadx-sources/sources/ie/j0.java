package ie;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.graphics.PointF;
import android.graphics.RectF;
import android.os.Bundle;
import android.util.AttributeSet;
import android.util.Property;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.util.RangeMapperUtils;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskIconView;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.sec.android.app.launcher.R;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public class j0 extends f {
    public static final /* synthetic */ int A = 0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public float f14388v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final ArrayList f14389x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final ArrayList f14390y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f14391z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j0(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        gi.k.m(context, "context");
        this.w = -1;
        this.f14389x = uh.a.c(null, null);
        this.f14390y = uh.a.c(null, null);
    }

    private final TaskView getCurrentTaskView() {
        t2 t2VarFindViewHolderForLayoutPosition = findViewHolderForLayoutPosition(getCurrentAdapterPosition());
        View view = t2VarFindViewHolderForLayoutPosition != null ? t2VarFindViewHolderForLayoutPosition.itemView : null;
        if (view instanceof TaskView) {
            return (TaskView) view;
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setOutSideMargin(int i6) {
        this.f14391z = i6;
    }

    @Override // ie.f
    public final void A(int i6, int i10) {
        androidx.recyclerview.widget.k1 adapter = getAdapter();
        if (adapter != null) {
            adapter.notifyItemRangeChanged(0, adapter.getItemCount());
        }
        if (i10 < i6) {
            scrollToPosition(i10);
        } else {
            scrollToPosition(i6);
        }
    }

    public AnimatorSet C(int i6, int i10) {
        AnimatorSet animatorSet = new AnimatorSet();
        int i11 = 1;
        boolean z2 = i10 == i6 + 1;
        cn.f fVar = new cn.f(cn.m.B0(k9.a.B(this), new jc.r1(i10, i11, this)));
        while (fVar.hasNext()) {
            View view = (View) fVar.next();
            animatorSet.play(ObjectAnimator.ofFloat(view, (Property<View, Float>) View.ALPHA, 0.0f));
            animatorSet.addListener(new d0(view, 0));
            float dimensionPixelSize = getContext().getResources().getDimensionPixelSize(R.dimen.launch_task_translation);
            if ((!z2) ^ this.f14358t) {
                dimensionPixelSize *= -1;
            }
            animatorSet.play(ObjectAnimator.ofFloat(view, (Property<View, Float>) View.TRANSLATION_X, dimensionPixelSize));
            animatorSet.setDuration(600L);
            animatorSet.setInterpolator(je.b.f15500c);
        }
        return animatorSet;
    }

    public void D(float f10) {
        RecentStyler.RecentStyleData value = getStyler().getRecent().getValue();
        float f11 = 1.0f / value.getSceneScale().x;
        float fWidth = (((value.getSceneCoordinate().width() + value.getPageSpacing()) * (f11 - 1.0f)) + (2 * f11 * this.f14388v)) * f10 * (getResources().getConfiguration().getLayoutDirection() == 1 ? -1 : 1);
        for (View view : getNextSideViews()) {
            if (view != null) {
                view.setTranslationX(-fWidth);
            }
        }
        for (View view2 : getPrevSideViews()) {
            if (view2 != null) {
                view2.setTranslationX(fWidth);
            }
        }
    }

    @Override // ie.f, qe.b
    public final void a(View view) {
        gi.k.m(view, "targetView");
        this.f14388v = (getStyler().getRecent().getValue().getCurveEffectScale() * view.getWidth()) / 2;
        this.w = getChildAdapterPosition(view);
        Iterator<T> it = getNextSideViews().iterator();
        int i6 = 0;
        int i10 = 0;
        while (true) {
            View view2 = null;
            if (!it.hasNext()) {
                for (Object obj : getPrevSideViews()) {
                    int i11 = i6 + 1;
                    if (i6 < 0) {
                        uh.a.k0();
                        throw null;
                    }
                    List<View> prevSideViews = getPrevSideViews();
                    t2 t2VarFindViewHolderForLayoutPosition = findViewHolderForLayoutPosition((this.w - i6) - 1);
                    prevSideViews.set(i6, t2VarFindViewHolderForLayoutPosition != null ? t2VarFindViewHolderForLayoutPosition.itemView : null);
                    i6 = i11;
                }
                return;
            }
            Object next = it.next();
            int i12 = i10 + 1;
            if (i10 < 0) {
                uh.a.k0();
                throw null;
            }
            List<View> nextSideViews = getNextSideViews();
            t2 t2VarFindViewHolderForLayoutPosition2 = findViewHolderForLayoutPosition(this.w + i10 + 1);
            if (t2VarFindViewHolderForLayoutPosition2 != null) {
                view2 = t2VarFindViewHolderForLayoutPosition2.itemView;
            }
            nextSideViews.set(i10, view2);
            i10 = i12;
        }
    }

    @Override // ie.f, qe.b
    public void b(float f10) {
        RecentStyler.RecentStyleData value = getStyler().getRecent().getValue();
        for (View view : k9.a.B(this)) {
            gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskView");
            TaskView taskView = (TaskView) view;
            PointF sceneFullyScale = value.getSceneFullyScale();
            RectF sceneCoordinate = value.getSceneCoordinate();
            int sceneTopMargin = value.getSceneTopMargin();
            gi.k.m(sceneFullyScale, "fullyScale");
            gi.k.m(sceneCoordinate, "sceneCoordinate");
            float pivotX = (taskView.getPivotX() * (sceneFullyScale.x - 1.0f)) - sceneCoordinate.left;
            float pivotY = ((taskView.getPivotY() - sceneTopMargin) * (sceneFullyScale.y - 1.0f)) - sceneCoordinate.top;
            RangeMapperUtils rangeMapperUtils = RangeMapperUtils.INSTANCE;
            taskView.setTranslationX(rangeMapperUtils.mapRange(f10, 0.0f, pivotX));
            taskView.setTranslationY(rangeMapperUtils.mapRange(f10, 0.0f, pivotY));
            taskView.setLaunchScale(rangeMapperUtils.mapRange(f10, new PointF(1.0f, 1.0f), sceneFullyScale));
        }
        D(f10);
    }

    @Override // ie.v0
    public final void c(boolean z2) {
        if (!z2) {
            f.j(this, 1, 1);
            return;
        }
        if (!f(getCurrentAdapterPosition(), 0)) {
            scrollToPosition(0);
        }
        post(new com.honeyspace.ui.common.widget.a(12, this));
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        TaskIconView iconView;
        TaskIconView iconView2;
        TaskIconView iconView3;
        View view;
        gi.k.m(keyEvent, "event");
        if (keyEvent.getAction() == 0) {
            if (!(getFocusedChild() instanceof TaskView) && keyEvent.getKeyCode() != 61) {
                return super.dispatchKeyEvent(keyEvent);
            }
            int keyCode = keyEvent.getKeyCode();
            if (keyCode == 19) {
                TaskView currentTaskView = getCurrentTaskView();
                if ((currentTaskView == null || (iconView2 = currentTaskView.getIconView()) == null) ? false : iconView2.hasFocus()) {
                    return false;
                }
                TaskView currentTaskView2 = getCurrentTaskView();
                if (currentTaskView2 != null && (iconView = currentTaskView2.getIconView()) != null) {
                    iconView.requestFocus();
                }
                return true;
            }
            if (keyCode == 20) {
                TaskView currentTaskView3 = getCurrentTaskView();
                if (!((currentTaskView3 == null || (iconView3 = currentTaskView3.getIconView()) == null) ? false : iconView3.hasFocus())) {
                    return false;
                }
                TaskView currentTaskView4 = getCurrentTaskView();
                if (currentTaskView4 != null) {
                    currentTaskView4.requestFocus();
                }
                return true;
            }
            if (keyCode == 61) {
                kotlin.jvm.internal.x xVar = new kotlin.jvm.internal.x();
                xVar.f16617e = getCurrentAdapterPosition() + (keyEvent.isShiftPressed() ? -1 : 1);
                androidx.recyclerview.widget.k1 adapter = getAdapter();
                if (adapter != null) {
                    if (adapter.getItemCount() == 0) {
                        return false;
                    }
                    xVar.f16617e = (adapter.getItemCount() + xVar.f16617e) % adapter.getItemCount();
                }
                if (xVar.f16617e == 0 && (getLayoutManager() instanceof LinearLayoutManager)) {
                    androidx.recyclerview.widget.x1 layoutManager = getLayoutManager();
                    gi.k.k(layoutManager, "null cannot be cast to non-null type androidx.recyclerview.widget.LinearLayoutManager");
                    ((LinearLayoutManager) layoutManager).k1(0, -1);
                    post(new c0(0, this, xVar));
                } else {
                    t2 t2VarFindViewHolderForLayoutPosition = findViewHolderForLayoutPosition(xVar.f16617e);
                    if (t2VarFindViewHolderForLayoutPosition != null && (view = t2VarFindViewHolderForLayoutPosition.itemView) != null) {
                        view.requestFocus();
                    }
                }
                return true;
            }
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // ie.f
    public boolean f(int i6, int i10) {
        return i10 >= Math.max(0, i6 + (-1)) && i10 <= i6 + 1;
    }

    @Override // ie.f
    public int getEnterAnimPrepareTaskCount() {
        return 2;
    }

    @Override // ie.f
    public int getFirstBindingCompleteTaskCount() {
        return 3;
    }

    public List<View> getNextSideViews() {
        return this.f14389x;
    }

    public List<View> getPrevSideViews() {
        return this.f14390y;
    }

    @Override // ie.f
    public AnimatorSet k(boolean z2, um.a aVar) {
        gi.k.m(aVar, "endCallback");
        t2 t2VarFindViewHolderForLayoutPosition = findViewHolderForLayoutPosition(0);
        View view = t2VarFindViewHolderForLayoutPosition != null ? t2VarFindViewHolderForLayoutPosition.itemView : null;
        t2 t2VarFindViewHolderForLayoutPosition2 = findViewHolderForLayoutPosition(1);
        View view2 = t2VarFindViewHolderForLayoutPosition2 != null ? t2VarFindViewHolderForLayoutPosition2.itemView : null;
        re.b bVar = re.b.f21652f;
        if (bVar == null) {
            gi.k.Z("instance");
            throw null;
        }
        float fraction = getContext().getResources().getFraction(R.fraction.enter_from_home_taskview_left_size_ratio, 1, 1) * bVar.f21655c;
        boolean z3 = this.f14358t;
        if (view != null) {
            r(view, z3 ? fraction : -fraction);
        }
        if (view2 != null) {
            if (!z3) {
                fraction = -fraction;
            }
            r(view2, fraction);
        }
        setEnteringAnimatorSet(new AnimatorSet());
        t2 t2VarFindViewHolderForLayoutPosition3 = findViewHolderForLayoutPosition(0);
        View view3 = t2VarFindViewHolderForLayoutPosition3 != null ? t2VarFindViewHolderForLayoutPosition3.itemView : null;
        t2 t2VarFindViewHolderForLayoutPosition4 = findViewHolderForLayoutPosition(1);
        View view4 = t2VarFindViewHolderForLayoutPosition4 != null ? t2VarFindViewHolderForLayoutPosition4.itemView : null;
        if (view3 != null) {
            getEnteringAnimatorSet().play(f.h(view3).setDuration(320L));
        }
        if (view4 != null) {
            getEnteringAnimatorSet().play(f.h(view4).setDuration(220L));
        }
        if (view3 == null && view4 == null) {
            AnimatorSet enteringAnimatorSet = getEnteringAnimatorSet();
            ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this, (Property<j0, Float>) View.ALPHA, 0.0f, 1.0f);
            gi.k.l(objectAnimatorOfFloat, "ofFloat(this, View.ALPHA, 0f, 1f)");
            enteringAnimatorSet.play(objectAnimatorOfFloat);
        }
        getEnteringAnimatorSet().setInterpolator(je.b.f15499b);
        getEnteringAnimatorSet().addListener(new e0(this, view3, view4, aVar, z2));
        return getEnteringAnimatorSet();
    }

    @Override // ie.f
    public final boolean n(TaskView taskView) {
        gi.k.m(taskView, "taskView");
        return getCurrentAdapterPosition() == getChildAdapterPosition(taskView);
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        int i6 = -this.f14391z;
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        ViewGroup.MarginLayoutParams marginLayoutParams = layoutParams instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams : null;
        if (marginLayoutParams != null) {
            marginLayoutParams.setMarginStart(i6);
            marginLayoutParams.setMarginEnd(i6);
            setLayoutParams(marginLayoutParams);
        }
    }

    @Override // ie.f
    public final void p(TaskView taskView) {
        AnimatorSet animatorSetC;
        super.p(taskView);
        int currentAdapterPosition = getCurrentAdapterPosition();
        int childAdapterPosition = getChildAdapterPosition(taskView);
        LogTagBuildersKt.info(this, "launchTask() => current: " + currentAdapterPosition + ", launchTask: " + childAdapterPosition);
        if (f(currentAdapterPosition, childAdapterPosition)) {
            if (currentAdapterPosition == childAdapterPosition || getScrollState() != 0) {
                animatorSetC = null;
            } else {
                LogTagBuildersKt.info(this, "side task launch case");
                animatorSetC = C(currentAdapterPosition, childAdapterPosition);
            }
            TaskView.c(taskView, false, false, null, animatorSetC, 7);
        }
    }

    @Override // android.view.View
    public final boolean performAccessibilityAction(int i6, Bundle bundle) {
        if (i6 == 4096 && getCurrentAdapterPosition() == 0) {
            return false;
        }
        return super.performAccessibilityAction(i6, bundle);
    }

    @Override // ie.f
    public boolean s(int i6) {
        androidx.recyclerview.widget.x1 layoutManager = getLayoutManager();
        LinearLayoutManager linearLayoutManager = layoutManager instanceof LinearLayoutManager ? (LinearLayoutManager) layoutManager : null;
        if (linearLayoutManager == null) {
            return false;
        }
        View viewX0 = linearLayoutManager.X0(0, linearLayoutManager.A(), true, false);
        return i6 > linearLayoutManager.U0() || i6 < (viewX0 == null ? -1 : androidx.recyclerview.widget.x1.K(viewX0));
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public void smoothScrollToPosition(int i6) {
        i0 i0Var = new i0(i6, this, getContext());
        i0Var.f3461a = i6;
        androidx.recyclerview.widget.x1 layoutManager = getLayoutManager();
        if (layoutManager != null) {
            layoutManager.H0(i0Var);
        }
    }

    @Override // ie.f
    public void t(Context context) {
        gi.k.m(context, "context");
        ne.c cVar = new ne.c(this, new f0(0, this));
        c6.a aVar = cVar.f18175i;
        ((ne.f) aVar.f4108c).w = true;
        ((ne.f) aVar.f4109d).w = true;
        setSnapScrollHelper(cVar);
        setItemAnimator(null);
        WeakReference weakReference = new WeakReference(this);
        RecentStyler styler = getStyler();
        styler.collectRecentStyleChange(styler.getRecent(), ViewExtensionKt.getViewScope(this), new g0(weakReference));
    }

    @Override // ie.f
    public final void v() {
        qe.p touchController = getTouchController();
        if (touchController != null) {
            LogTagBuildersKt.info(touchController, "reset");
            qe.k kVar = touchController.f20923q;
            kVar.f20902s = -1;
            kVar.f20903t = -1;
            kVar.f20904u = -1;
            kVar.f20905v = -1;
            kVar.w = -1;
            kVar.f20901r = -1;
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(touchController.f20913e), null, null, new qe.o(touchController, null), 3, null);
        }
    }

    @Override // ie.f
    public final void x() {
        scrollToPosition(getCurrentAdapterPosition() + 1);
    }

    @Override // ie.f
    public final void y() {
        scrollToPosition(getCurrentAdapterPosition() - 1);
    }
}
