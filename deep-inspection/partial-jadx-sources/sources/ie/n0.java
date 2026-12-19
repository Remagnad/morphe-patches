package ie;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.util.AttributeSet;
import android.util.Property;
import android.view.View;
import android.view.animation.PathInterpolator;
import androidx.recyclerview.widget.p2;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.presentation.layoutmanager.StackLayoutManager;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class n0 extends j0 {
    public static final PathInterpolator C = new PathInterpolator(0.1f, 0.3f, 0.1f, 0.3f);
    public final String B;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n0(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        gi.k.m(context, "context");
        this.B = "StackRecentsView";
    }

    @Override // ie.j0
    public final AnimatorSet C(int i6, int i10) {
        return new AnimatorSet();
    }

    @Override // ie.j0
    public final void D(float f10) {
        List<View> prevSideViews = getPrevSideViews();
        ArrayList arrayList = new ArrayList(cn.n.u0(prevSideViews, 10));
        Iterator<T> it = prevSideViews.iterator();
        int i6 = 0;
        int i10 = 0;
        while (true) {
            if (!it.hasNext()) {
                for (Object obj : getPrevSideViews()) {
                    int i11 = i6 + 1;
                    if (i6 < 0) {
                        uh.a.k0();
                        throw null;
                    }
                    View view = (View) obj;
                    float right = view != null ? (view.getRight() + view.getLeft()) / 2.0f : 0.0f;
                    if (view != null) {
                        view.setTranslationX(C.getInterpolation(f10) * (((Number) arrayList.get(i6)).floatValue() - right));
                    }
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
            View view2 = (View) next;
            float fWidth = getStyler().getRecent().getValue().getWindowBounds().getBounds().width();
            float f11 = fWidth / 2.0f;
            TaskView taskView = view2 instanceof TaskView ? (TaskView) view2 : null;
            float scrollScale = taskView != null ? taskView.getScrollScale() : 1.0f;
            float f12 = (i10 * scrollScale) + (scrollScale / 2.0f) + 0.5f;
            if (this.f14358t) {
                fWidth = -fWidth;
            }
            arrayList.add(Float.valueOf((f12 * fWidth) + f11));
            i10 = i12;
        }
    }

    @Override // ie.j0, ie.f
    public final boolean f(int i6, int i10) {
        androidx.recyclerview.widget.x1 layoutManager = getLayoutManager();
        StackLayoutManager stackLayoutManager = layoutManager instanceof StackLayoutManager ? (StackLayoutManager) layoutManager : null;
        if (stackLayoutManager == null) {
            return false;
        }
        int iJ0 = stackLayoutManager.J0();
        int iJ1 = stackLayoutManager.J0() + 3;
        if (iJ1 > stackLayoutManager.D() - 1) {
            iJ1 = stackLayoutManager.D() - 1;
        }
        return iJ0 <= i10 + 1 && i10 <= iJ1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public final View findChildViewUnder(float f10, float f11) {
        int childCount = getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = getChildAt(i6);
            if (f10 >= childAt.getLeft() && f10 <= childAt.getRight() && f11 >= childAt.getTop() && f11 <= childAt.getBottom()) {
                if (!(childAt.getAlpha() == 0.0f)) {
                    return childAt;
                }
            }
        }
        return null;
    }

    @Override // ie.j0, ie.f
    public int getEnterAnimPrepareTaskCount() {
        return 4;
    }

    @Override // ie.j0, ie.f
    public int getFirstBindingCompleteTaskCount() {
        return 4;
    }

    @Override // ie.f, android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.B;
    }

    @Override // ie.j0, ie.f
    public final AnimatorSet k(boolean z2, um.a aVar) {
        gi.k.m(aVar, "endCallback");
        re.b bVar = re.b.f21652f;
        if (bVar == null) {
            gi.k.Z("instance");
            throw null;
        }
        float fraction = getContext().getResources().getFraction(R.fraction.enter_from_home_taskview_left_size_ratio, 1, 1) * bVar.f21655c;
        int childCount = getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            t2 t2VarFindViewHolderForLayoutPosition = findViewHolderForLayoutPosition(i6);
            View view = t2VarFindViewHolderForLayoutPosition != null ? t2VarFindViewHolderForLayoutPosition.itemView : null;
            if (view != null) {
                view.setTranslationX(this.f14358t ? fraction : -fraction);
            }
        }
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.addListener(new r3.o(aVar, this, 3));
        if (getChildCount() == 0) {
            ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this, (Property<n0, Float>) View.ALPHA, 0.0f, 1.0f);
            gi.k.l(objectAnimatorOfFloat, "ofFloat(this, View.ALPHA, 0f, 1f)");
            animatorSet.play(objectAnimatorOfFloat);
        }
        int childCount2 = getChildCount();
        int i10 = 0;
        while (i10 < childCount2) {
            t2 t2VarFindViewHolderForLayoutPosition2 = findViewHolderForLayoutPosition(i10);
            View view2 = t2VarFindViewHolderForLayoutPosition2 != null ? t2VarFindViewHolderForLayoutPosition2.itemView : null;
            if (view2 != null) {
                ObjectAnimator objectAnimatorH = f.h(view2);
                objectAnimatorH.setDuration(i10 == 0 ? 220L : 320L);
                objectAnimatorH.setInterpolator(je.b.f15501d);
                objectAnimatorH.addListener(new d0(view2, 1));
                objectAnimatorH.setStartDelay(Math.min(80L, ((long) Math.max(0, (i10 - getChildCount()) + 1)) * 20));
                animatorSet.play(objectAnimatorH);
            }
            i10++;
        }
        return animatorSet;
    }

    @Override // ie.j0, ie.f
    public final boolean s(int i6) {
        androidx.recyclerview.widget.x1 layoutManager = getLayoutManager();
        StackLayoutManager stackLayoutManager = layoutManager instanceof StackLayoutManager ? (StackLayoutManager) layoutManager : null;
        return (stackLayoutManager == null || i6 == stackLayoutManager.J0()) ? false : true;
    }

    @Override // ie.j0, androidx.recyclerview.widget.RecyclerView
    public final void smoothScrollToPosition(int i6) {
        androidx.recyclerview.widget.x1 layoutManager = getLayoutManager();
        if (layoutManager != null) {
            layoutManager.G0(this, new p2(), i6);
        }
    }

    @Override // ie.j0, ie.f
    public final void t(Context context) {
        gi.k.m(context, "context");
        setSnapScrollHelper(new ne.g(this));
        setItemAnimator(null);
        RecentStyler styler = getStyler();
        styler.collectRecentStyleChange(styler.getRecent(), ViewExtensionKt.getViewScope(this), new m0(this));
    }
}
