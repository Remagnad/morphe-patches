package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.graphics.CornerPathEffect;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.ShapeDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.honeyspace.ui.common.R;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class ArrowView extends View {
    private static final int ARROW_VERTICAL_OFFSET_PX = 2;
    public static final Companion Companion = new Companion(null);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public ArrowView(Context context) {
        super(context);
    }

    private final ShapeDrawable createArrowDrawable(boolean z2, float f10, float f11, QuickOptionColorUtils quickOptionColorUtils) {
        ShapeDrawable shapeDrawable = new ShapeDrawable(c5.a.a(f10, f11, !z2));
        Paint paint = shapeDrawable.getPaint();
        k.l(paint, "arrowDrawable.paint");
        paint.setColor(z2 ? quickOptionColorUtils.getBackgroundColor() : r0.a.h(quickOptionColorUtils.getForegroundColor(), quickOptionColorUtils.getBackgroundColor()));
        paint.setPathEffect(new CornerPathEffect(getResources().getDimensionPixelSize(R.dimen.popup_arrow_corner_radius)));
        return shapeDrawable;
    }

    private final void setArrowPosition(int i6, int i10, int i11, boolean z2) {
        boolean z3 = getResources().getConfiguration().getLayoutDirection() == 1;
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
        LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) layoutParams;
        layoutParams2.topMargin = z2 ? i10 - 2 : 2;
        int i12 = getLayoutParams().width;
        if (z3) {
            i6 = i12 - i6;
        }
        layoutParams2.setMarginStart(i6 - (i11 / 2));
    }

    private final void setClipBounds(int i6, int i10, boolean z2) {
        setClipBounds(z2 ? new Rect(0, 2, i6, i10) : new Rect(0, 0, i6, i10 - 2));
    }

    public final void initView(int i6, int i10, int i11, int i12, boolean z2, QuickOptionColorUtils quickOptionColorUtils) {
        k.m(quickOptionColorUtils, "quickOptionColorUtils");
        setLayoutParams(new LinearLayout.LayoutParams(i6, i10));
        setBackground(createArrowDrawable(z2, i6, i10, quickOptionColorUtils));
        setClipBounds(i6, i10, z2);
        setArrowPosition(i11, i12, i6, z2);
        setElevation(getContext().getResources().getDimensionPixelSize(R.dimen.quick_option_popup_elevation));
    }
}
