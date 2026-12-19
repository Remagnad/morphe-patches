package ie;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.Context;
import android.util.AttributeSet;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class y1 extends j0 {
    public int B;
    public final ArrayList C;
    public final ArrayList D;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y1(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        gi.k.m(context, "context");
        this.C = uh.a.c(null, null, null, null);
        this.D = uh.a.c(null, null, null, null);
        RecentStyler styler = getStyler();
        styler.collectRecentStyleChange(styler.getRecent(), ViewExtensionKt.getViewScope(this), new w1(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void G(int i6, int i10) {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        ViewGroup.MarginLayoutParams marginLayoutParams = layoutParams instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams : null;
        if (marginLayoutParams != null) {
            marginLayoutParams.setMarginStart(0);
            marginLayoutParams.topMargin = i6;
            marginLayoutParams.setMarginEnd(0);
            marginLayoutParams.bottomMargin = i10;
            setLayoutParams(marginLayoutParams);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setOutSideMargin(int i6) {
        this.B = i6;
    }

    @Override // ie.j0
    public final AnimatorSet C(int i6, int i10) {
        return new AnimatorSet();
    }

    @Override // ie.j0
    public final void D(float f10) {
        float fHeight = getStyler().getRecent().getValue().getSceneCoordinate().height() * f10;
        for (View view : getNextSideViews()) {
            if (view != null) {
                view.setTranslationY(-fHeight);
            }
        }
        for (View view2 : getPrevSideViews()) {
            if (view2 != null) {
                view2.setTranslationY(fHeight);
            }
        }
    }

    @Override // ie.j0, ie.f, qe.b
    public final void b(float f10) {
        D(f10);
    }

    @Override // ie.j0, ie.f
    public final boolean f(int i6, int i10) {
        androidx.recyclerview.widget.x1 layoutManager = getLayoutManager();
        return (layoutManager != null ? layoutManager.u(i10) : null) != null;
    }

    @Override // ie.j0, ie.f
    public int getEnterAnimPrepareTaskCount() {
        return 1;
    }

    @Override // ie.j0, ie.f
    public int getFirstBindingCompleteTaskCount() {
        return 1;
    }

    @Override // ie.j0
    public List<View> getNextSideViews() {
        return this.C;
    }

    @Override // ie.j0
    public List<View> getPrevSideViews() {
        return this.D;
    }

    @Override // ie.j0, ie.f
    public final AnimatorSet k(boolean z2, um.a aVar) {
        gi.k.m(aVar, "endCallback");
        setAlpha(0.0f);
        re.b bVar = re.b.f21652f;
        if (bVar == null) {
            gi.k.Z("instance");
            throw null;
        }
        setTranslationY(-bVar.f21656d);
        AnimatorSet animatorSet = new AnimatorSet();
        ObjectAnimator objectAnimatorOfPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(this, PropertyValuesHolder.ofFloat((Property<?, Float>) View.TRANSLATION_Y, 0.0f));
        objectAnimatorOfPropertyValuesHolder.setInterpolator(je.b.f15502e);
        animatorSet.playTogether(objectAnimatorOfPropertyValuesHolder, ObjectAnimator.ofPropertyValuesHolder(this, PropertyValuesHolder.ofFloat((Property<?, Float>) View.ALPHA, 0.0f, 1.0f)));
        animatorSet.addListener(new d7.b(this, aVar, z2, 2));
        return animatorSet;
    }

    @Override // ie.j0, androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        int i6 = this.B;
        G(-i6, -i6);
    }

    @Override // ie.f
    public final void r(View view, float f10) {
        view.setTranslationY(f10);
    }

    @Override // ie.j0, ie.f
    public final boolean s(int i6) {
        return false;
    }

    @Override // androidx.recyclerview.widget.RecyclerView
    public void setAdapter(androidx.recyclerview.widget.k1 k1Var) {
        super.setAdapter(k1Var);
        u0 u0Var = k1Var instanceof u0 ? (u0) k1Var : null;
        if (u0Var != null) {
            new androidx.recyclerview.widget.n0(new le.c(this, new f0(4, u0Var), new f0(5, u0Var))).j(this);
        }
    }

    @Override // ie.j0, ie.f
    public final void t(Context context) {
        gi.k.m(context, "context");
        setSnapScrollHelper(null);
        setTouchController(null);
        setItemAnimator(null);
        setSnapScrollHelper(new ne.h(this));
    }
}
