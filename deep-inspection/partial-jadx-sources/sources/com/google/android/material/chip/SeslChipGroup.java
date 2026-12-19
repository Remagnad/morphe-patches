package com.google.android.material.chip;

import android.animation.AnimatorListenerAdapter;
import android.animation.LayoutTransition;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AnimationUtils;
import com.google.android.material.chip.SeslChipGroup;
import com.sec.android.app.launcher.R;
import i4.e;
import java.util.Locale;
import java.util.WeakHashMap;
import m6.j;
import m6.m;
import m6.n;
import m6.o;
import m6.p;
import w0.k;
import w0.l;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class SeslChipGroup extends ChipGroup {

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final /* synthetic */ int f5103u = 0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f5104q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f5105r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f5106s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f5107t;

    public SeslChipGroup(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        this.f5104q = true;
        LayoutTransition layoutTransition = new LayoutTransition();
        this.f5107t = 0;
        getResources().getDimension(R.dimen.chip_start_width);
        Locale locale = Locale.getDefault();
        int i6 = l.f24621a;
        setLayoutDirection(k.a(locale));
        layoutTransition.enableTransitionType(2);
        layoutTransition.enableTransitionType(3);
        layoutTransition.enableTransitionType(4);
        layoutTransition.enableTransitionType(0);
        layoutTransition.enableTransitionType(1);
        layoutTransition.setStartDelay(2, 0L);
        layoutTransition.setStartDelay(3, 0L);
        layoutTransition.setStartDelay(4, 0L);
        layoutTransition.setStartDelay(0, 0L);
        layoutTransition.setStartDelay(1, 0L);
        int integer = getContext().getResources().getInteger(R.integer.sesl_chip_default_anim_duration);
        p pVarB = p.b(0.0f, 1.0f);
        long j10 = integer;
        pVarB.setDuration(j10);
        pVarB.setStartDelay(0L);
        pVarB.addUpdateListener(new j(0));
        pVarB.addListener(getAddRemAnimListener());
        layoutTransition.setAnimator(2, pVarB);
        p pVarB2 = p.b(1.0f, 0.0f);
        pVarB2.setDuration(j10);
        pVarB2.addUpdateListener(new j(1));
        pVarB2.addListener(getAddRemAnimListener());
        layoutTransition.setAnimator(3, pVarB2);
        TimeInterpolator timeInterpolatorLoadInterpolator = AnimationUtils.loadInterpolator(getContext(), R.interpolator.sesl_chip_default_interpolator);
        layoutTransition.setInterpolator(3, timeInterpolatorLoadInterpolator);
        layoutTransition.setInterpolator(2, timeInterpolatorLoadInterpolator);
        layoutTransition.setInterpolator(4, timeInterpolatorLoadInterpolator);
        layoutTransition.setInterpolator(0, timeInterpolatorLoadInterpolator);
        layoutTransition.setInterpolator(1, timeInterpolatorLoadInterpolator);
        layoutTransition.addTransitionListener(getChipTransitionListener());
        setLayoutTransition(layoutTransition);
    }

    private AnimatorListenerAdapter getAddRemAnimListener() {
        return new m6.l(this, 1);
    }

    private LayoutTransition.TransitionListener getChipTransitionListener() {
        return new m();
    }

    public final void a() {
        int paddingTop;
        int i6;
        final int height = getHeight();
        float width = getWidth();
        int childCount = getChildCount();
        boolean z2 = true;
        if (childCount == 0) {
            paddingTop = 0;
        } else {
            int paddingStart = getPaddingStart();
            int paddingEnd = getPaddingEnd();
            int chipSpacingHorizontal = getChipSpacingHorizontal();
            int width2 = getChildAt(0).getWidth() + paddingStart + paddingEnd + chipSpacingHorizontal;
            int i10 = 1;
            for (int i11 = 1; i11 < childCount; i11++) {
                int intrinsicWidth = ((Chip) getChildAt(i11)).getChipDrawable().getIntrinsicWidth();
                float f10 = width2 + intrinsicWidth;
                int i12 = intrinsicWidth + chipSpacingHorizontal;
                if (f10 < width) {
                    i6 = i12 + width2;
                } else {
                    i6 = i12 + paddingStart + paddingEnd;
                    i10++;
                }
                width2 = i6;
            }
            int chipSpacingVertical = getChipSpacingVertical();
            paddingTop = (getPaddingTop() + (getPaddingBottom() + ((getChildAt(0).getHeight() + chipSpacingVertical) * i10))) - chipSpacingVertical;
        }
        if (height != paddingTop) {
            boolean z3 = this.f21288i;
            if (z3 && (!z3 || getChildCount() != 0)) {
                z2 = false;
            }
            if (z2) {
                final int i13 = paddingTop - height;
                if (Math.abs(i13) < getContext().getResources().getDimension(R.dimen.chip_height)) {
                    return;
                }
                ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
                valueAnimatorOfFloat.setDuration(getContext().getResources().getInteger(R.integer.sesl_chip_default_anim_duration));
                valueAnimatorOfFloat.setInterpolator(AnimationUtils.loadInterpolator(getContext(), R.interpolator.sesl_chip_default_interpolator));
                valueAnimatorOfFloat.addListener(new m6.l(this, 0));
                valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: m6.k
                    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                        int i14 = SeslChipGroup.f5103u;
                        SeslChipGroup seslChipGroup = this.f17517e;
                        ViewGroup.LayoutParams layoutParams = seslChipGroup.getLayoutParams();
                        int iFloatValue = height + ((int) (((Float) valueAnimator.getAnimatedValue()).floatValue() * i13));
                        layoutParams.height = iFloatValue;
                        seslChipGroup.f5107t = iFloatValue;
                        seslChipGroup.setLayoutParams(layoutParams);
                    }
                });
                valueAnimatorOfFloat.start();
                return;
            }
        }
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        layoutParams.height = -2;
        this.f5107t = 0;
        setLayoutParams(layoutParams);
    }

    @Override // android.view.ViewGroup
    public final void addView(View view, int i6, ViewGroup.LayoutParams layoutParams) {
        super.addView(view, i6, layoutParams);
        a();
        if (view instanceof Chip) {
            Chip chip = (Chip) view;
            if (this.f5104q) {
                int i10 = this.f5105r;
                if (i10 > 0) {
                    chip.setMaxWidth(i10);
                }
                chip.setEllipsize(TextUtils.TruncateAt.END);
            }
        }
    }

    public final void b() {
        this.f5107t = getHeight();
    }

    @Override // r6.f
    public int getRowCount() {
        return this.f5106s;
    }

    public int getTotalWidth() {
        int paddingEnd = getPaddingEnd() + getPaddingStart();
        int childCount = getChildCount();
        if (childCount <= 0) {
            return paddingEnd;
        }
        for (int i6 = 0; i6 < childCount; i6++) {
            paddingEnd += getChildAt(i6).getWidth();
        }
        if (childCount <= 1) {
            return paddingEnd;
        }
        return paddingEnd + ((childCount - 2) * getChipSpacingHorizontal());
    }

    @Override // r6.f, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        int iB;
        int iC;
        int i13;
        if (getChildCount() == 0) {
            this.f5106s = 0;
            return;
        }
        this.f5106s = 1;
        WeakHashMap weakHashMap = y0.f25901a;
        boolean z3 = l0.d(this) == 1;
        int paddingRight = z3 ? getPaddingRight() : getPaddingLeft();
        int paddingLeft = z3 ? getPaddingLeft() : getPaddingRight();
        int paddingTop = getPaddingTop();
        int lineSpacing = getLineSpacing();
        int itemSpacing = getItemSpacing();
        int i14 = i11 - i6;
        int i15 = i14 - paddingLeft;
        if (!z3) {
            i14 = i15;
        }
        int measuredWidth = paddingRight;
        int i16 = paddingTop;
        for (int i17 = 0; i17 < getChildCount(); i17++) {
            View childAt = getChildAt(i17);
            if (childAt.getVisibility() == 8) {
                childAt.setTag(R.id.row_index_key, -1);
            } else {
                ViewGroup.LayoutParams layoutParams = childAt.getLayoutParams();
                if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                    iC = y0.j.c(marginLayoutParams);
                    iB = y0.j.b(marginLayoutParams);
                } else {
                    iB = 0;
                    iC = 0;
                }
                int measuredWidth2 = childAt.getMeasuredWidth() + measuredWidth + iC;
                if (this.f21288i || measuredWidth2 <= i15) {
                    i13 = 1;
                } else {
                    i16 = paddingTop + lineSpacing;
                    i13 = 1;
                    this.f5106s++;
                    measuredWidth = paddingRight;
                }
                childAt.setTag(R.id.row_index_key, Integer.valueOf(this.f5106s - i13));
                int i18 = measuredWidth + iC;
                int measuredWidth3 = childAt.getMeasuredWidth() + i18;
                int measuredHeight = childAt.getMeasuredHeight() + i16;
                if (z3) {
                    childAt.layout(i14 - measuredWidth3, i16, (i14 - measuredWidth) - iC, measuredHeight);
                } else {
                    childAt.layout(i18, i16, measuredWidth3, measuredHeight);
                }
                measuredWidth += childAt.getMeasuredWidth() + iC + iB + itemSpacing;
                paddingTop = measuredHeight;
            }
        }
    }

    @Override // r6.f, android.view.View
    public final void onMeasure(int i6, int i10) {
        super.onMeasure(i6, i10);
        if (getChildCount() <= 0) {
            setMeasuredDimension(getWidth(), this.f5107t);
        }
    }

    @Override // android.view.ViewGroup
    public final void removeAllViews() {
        b();
        super.removeAllViews();
        a();
    }

    @Override // android.view.ViewGroup
    public final void removeAllViewsInLayout() {
        b();
        super.removeAllViewsInLayout();
        a();
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public final void removeView(View view) {
        b();
        super.removeView(view);
        a();
    }

    @Override // android.view.ViewGroup
    public final void removeViewAt(int i6) {
        b();
        super.removeViewAt(i6);
        a();
    }

    @Override // android.view.ViewGroup
    public final void removeViewInLayout(View view) {
        b();
        super.removeViewInLayout(view);
        a();
    }

    @Override // android.view.ViewGroup
    public final void removeViews(int i6, int i10) {
        b();
        super.removeViews(i6, i10);
        a();
    }

    @Override // android.view.ViewGroup
    public final void removeViewsInLayout(int i6, int i10) {
        b();
        super.removeViewsInLayout(i6, i10);
        a();
    }

    public void setDynamicTruncation(boolean z2) {
        this.f5104q = z2;
        e.t("dynamic truncation state: ", z2, "SeslChipGroup");
    }

    public void setMaxChipWidth(int i6) {
        this.f5105r = i6 - (getPaddingEnd() + getPaddingStart());
    }

    public void setOnChipAddListener(n nVar) {
    }

    public void setOnChipRemovedListener(o oVar) {
    }
}
