package com.honeyspace.ui.honeypots.applist.presentation;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.SemBlurInfo;
import android.widget.LinearLayout;
import com.honeyspace.common.Rune;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.transition.utils.GraphicsUtils;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import gi.k;
import ha.n;
import ha.q;
import i4.e;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class ApplistCellLayoutContainer extends LinearLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f6600e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ApplistViewModel f6601h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f6602i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final float f6603j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f6604k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f6605l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ApplistCellLayoutContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6600e = e.n(context, 9);
        this.f6602i = context.getColor(R.color.rounded_page_bg_color);
        TypedValue typedValue = new TypedValue();
        getResources().getValue(R.integer.applist_cell_layout_bg_alpha, typedValue, true);
        this.f6603j = typedValue.getFloat();
        this.f6604k = android.support.v4.media.e.i(context) == 1;
    }

    private final BackgroundUtils getBackgroundUtils() {
        return (BackgroundUtils) this.f6600e.getValue();
    }

    private final int getCellLayoutHorizontalPaddingInScreenGrid() {
        n nVar;
        q qVar = (q) getViewModel().J().getValue();
        if (qVar == null || (nVar = qVar.f12997p) == null) {
            return 0;
        }
        return ((Number) nVar.f12977v.getValue()).intValue();
    }

    private final int getGridCellLayoutHorizontalPadding() {
        if (k.d(getViewModel().f6695v0, AppScreen.Grid.INSTANCE)) {
            return (int) (this.f6605l * getCellLayoutHorizontalPaddingInScreenGrid());
        }
        return 0;
    }

    public final float getBlurProgress() {
        return this.f6605l;
    }

    public final ApplistViewModel getViewModel() {
        ApplistViewModel applistViewModel = this.f6601h;
        if (applistViewModel != null) {
            return applistViewModel;
        }
        k.Z("viewModel");
        throw null;
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        if (k.d(getViewModel().f6695v0, AppScreen.Grid.INSTANCE)) {
            boolean z3 = this.f6604k;
            setLeft(i6 - (z3 ? 0 : getGridCellLayoutHorizontalPadding()));
            setRight(i11 + (z3 ? getGridCellLayoutHorizontalPadding() : 0));
        }
        super.onLayout(z2, getLeft(), getTop(), getRight(), getBottom());
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void setBlurProgress(float f10) {
        boolean support_realtime_blur = Rune.Companion.getSUPPORT_REALTIME_BLUR();
        int i6 = this.f6602i;
        if (!support_realtime_blur || getBackgroundUtils().isDimOnly() || BackgroundUtils.DefaultImpls.useDimForBlur$default(getBackgroundUtils(), null, 1, null)) {
            setBackground(getResources().getDrawable(R.drawable.applist_cell_layout_background, null));
            Drawable background = getBackground();
            k.k(background, "null cannot be cast to non-null type android.graphics.drawable.GradientDrawable");
            ((GradientDrawable) background).setColor(GraphicsUtils.INSTANCE.getColorAlphaBound(i6, (int) (this.f6603j * f10 * ScoverState.TYPE_NFC_SMART_COVER)));
        } else {
            SemBlurInfo.Builder builder = new SemBlurInfo.Builder(0);
            float dimensionPixelSize = getContext().getResources().getDimensionPixelSize(R.dimen.basic_radius);
            Float fValueOf = (Float) getViewModel().G().getValue();
            if (fValueOf == null) {
                fValueOf = Float.valueOf(1.0f);
            }
            SemBlurInfo.Builder radius = builder.setBackgroundCornerRadius(dimensionPixelSize / fValueOf.floatValue()).setBackgroundColor(Color.argb((int) (((i6 >> 24) & ScoverState.TYPE_NFC_SMART_COVER) * f10), (i6 >> 16) & ScoverState.TYPE_NFC_SMART_COVER, (i6 >> 8) & ScoverState.TYPE_NFC_SMART_COVER, i6 & ScoverState.TYPE_NFC_SMART_COVER)).setRadius(0);
            k.l(radius, "Builder(SemBlurInfo.BLUR…            .setRadius(0)");
            semSetBlurInfo(f10 > 0.0f ? radius.build() : null);
        }
        this.f6605l = f10;
    }

    public final void setViewModel(ApplistViewModel applistViewModel) {
        k.m(applistViewModel, "<set-?>");
        this.f6601h = applistViewModel;
    }

    @Override // android.view.View
    public final String toString() {
        return super.toString() + " - visibility:" + getVisibility() + ", alpha:" + getAlpha();
    }
}
