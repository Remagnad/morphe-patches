package com.honeyspace.search.ui.honeypot.presentation.content.animatable;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.animation.Animation;
import android.view.animation.PathInterpolator;
import androidx.recyclerview.widget.RecyclerView;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class EnterAnimateRecyclerView extends RecyclerView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f6341e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public EnterAnimateRecyclerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, R.attr.recyclerViewStyle);
        k.m(context, "context");
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        if (this.f6341e) {
            int childCount = getChildCount();
            for (int i13 = 0; i13 < childCount; i13++) {
                View childAt = getChildAt(i13);
                k.l(childAt, "getChildAt(i)");
                Animation animation = childAt.getAnimation();
                if (animation != null) {
                    animation.cancel();
                }
                childAt.setTranslationY(getContext().getResources().getDimensionPixelSize(R.dimen.animate_distance_y));
                childAt.setAlpha(0.0f);
                childAt.animate().alpha(1.0f).translationY(0.0f).setDuration(childAt.getContext().getResources().getInteger(R.integer.animation_duration)).setInterpolator(new PathInterpolator(getContext().getResources().getFloat(R.dimen.animation_interpolator_control_x1), getContext().getResources().getFloat(R.dimen.animation_interpolator_control_y1), getContext().getResources().getFloat(R.dimen.animation_interpolator_control_x2), getContext().getResources().getFloat(R.dimen.animation_interpolator_control_y2))).setStartDelay(childAt.getContext().getResources().getInteger(R.integer.animation_start_offset) * i13);
                setAnimationEnabled(false);
            }
        }
    }

    public final void setAnimationEnabled(boolean z2) {
        this.f6341e = z2;
    }
}
