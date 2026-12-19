package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.graphics.Insets;
import android.graphics.PointF;
import android.graphics.Rect;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.widget.FrameLayout;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.transition.AnimatableIconView;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class QuickOptionPopupPosition {
    public static final int ABOVE_ANCHOR = 0;
    private static final int BELOW_ANCHOR = 1;
    public static final Companion Companion = new Companion(null);
    private static final int LEFT_OF_ANCHOR = 16;
    private static final int ORIENTATION_BIT_MASK = 16;
    private static final int RIGHT_OF_ANCHOR = 17;
    private final Rect anchorViewRect;
    private final Context context;
    private final Insets insets;
    private final boolean isHorizontalIcon;
    private final boolean isLandscapeMode;
    private final PopupAnchorInfo itemInfo;
    private final View itemView;
    private final PointF latestTouchPoint;
    private final QuickOptionLayoutInfo layoutInfo;
    private int locationRelativeToAnchor;
    private final View popup;
    private int popupHeight;
    private int popupWidth;
    private final ViewGroup screen;
    private int spacing;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public QuickOptionPopupPosition(Context context, ViewGroup viewGroup, PopupAnchorInfo popupAnchorInfo, View view, View view2, PointF pointF) {
        k.m(context, "context");
        k.m(viewGroup, ParserConstants.ATTR_SCREEN);
        k.m(popupAnchorInfo, "itemInfo");
        k.m(view, "itemView");
        k.m(view2, "popup");
        k.m(pointF, "latestTouchPoint");
        this.context = context;
        this.screen = viewGroup;
        this.itemInfo = popupAnchorInfo;
        this.itemView = view;
        this.popup = view2;
        this.latestTouchPoint = pointF;
        Rect rect = new Rect();
        this.anchorViewRect = rect;
        this.layoutInfo = QuickOptionLayoutInfo.Companion.getInstance(context);
        boolean z2 = true;
        this.isLandscapeMode = viewGroup.getResources().getConfiguration().orientation == 2;
        Object systemService = context.getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        this.insets = ((WindowManager) systemService).getCurrentWindowMetrics().getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
        this.isHorizontalIcon = view instanceof AnimatableIconView ? ((AnimatableIconView) view).getHorizontalStyle() : false;
        getTargetObjectLocation(rect);
        if (popupAnchorInfo.isAppOverlayWindow()) {
            return;
        }
        if (!popupAnchorInfo.isWidgetItem() && !popupAnchorInfo.isStackedWidgetItem()) {
            z2 = false;
        }
        setPosition(z2);
    }

    private final void adjustXPositionNotToClip(FrameLayout.LayoutParams layoutParams, int i6) {
        int width = this.screen.getWidth();
        int i10 = width - (this.popupWidth + i6);
        if (i6 < this.layoutInfo.getPopupHorizontalMinMargin() + this.insets.left) {
            layoutParams.leftMargin = this.layoutInfo.getPopupHorizontalMinMargin() + this.insets.left;
        } else if (i10 < this.layoutInfo.getPopupHorizontalMinMargin() + this.insets.right) {
            layoutParams.leftMargin = ((width - this.popupWidth) - this.layoutInfo.getPopupHorizontalMinMargin()) - this.insets.right;
        } else {
            layoutParams.leftMargin = i6;
        }
        layoutParams.rightMargin = width - (layoutParams.leftMargin + this.popupWidth);
    }

    private final void adjustYPositionNotToClip(FrameLayout.LayoutParams layoutParams, int i6) {
        int height = this.screen.getHeight();
        int i10 = height - (this.popupHeight + i6);
        if (i6 < this.layoutInfo.getPopupTopMinMargin()) {
            layoutParams.topMargin = this.layoutInfo.getPopupTopMinMargin();
        } else if (i10 < this.layoutInfo.getPopupBottomMinMargin() + this.insets.bottom) {
            layoutParams.topMargin = ((height - this.popupHeight) - this.layoutInfo.getPopupBottomMinMargin()) - this.insets.bottom;
        } else {
            layoutParams.topMargin = i6;
        }
    }

    private final float getDescendantCoordRelativeToAncestor(View view, View view2, float[] fArr) {
        float scaleX = 1.0f;
        View view3 = view;
        while (view3 != view2 && view3 != null) {
            if (view3 != view) {
                offsetPoints(fArr, -view3.getScrollX(), -view3.getScrollY());
            }
            view3.getMatrix().mapPoints(fArr);
            offsetPoints(fArr, view3.getLeft(), view3.getTop());
            scaleX *= view3.getScaleX();
            if (view3.getParent() instanceof View) {
                Object parent = view3.getParent();
                k.k(parent, "null cannot be cast to non-null type android.view.View");
                view3 = (View) parent;
            } else {
                view3 = null;
            }
        }
        return scaleX;
    }

    private final float getDescendantRectRelativeToSelf(View view, Rect rect) {
        float[] fArr = {0.0f, 0.0f, view.getWidth(), view.getHeight()};
        float descendantCoordRelativeToAncestor = getDescendantCoordRelativeToAncestor(view, this.screen, fArr);
        rect.left = tm.a.m0(Math.min(fArr[0], fArr[2]));
        rect.top = tm.a.m0(Math.min(fArr[1], fArr[3]));
        rect.right = tm.a.m0(Math.max(fArr[0], fArr[2]));
        rect.bottom = tm.a.m0(Math.max(fArr[1], fArr[3]));
        return descendantCoordRelativeToAncestor;
    }

    private final int getLocationForAnchor() {
        if ((this.anchorViewRect.top - this.popupHeight) - this.spacing >= this.layoutInfo.getPopupTopMinMargin()) {
            return 0;
        }
        if (this.layoutInfo.getArrowInfo$uicommon_release().getHeight() + this.anchorViewRect.bottom + this.spacing + this.popupHeight <= this.screen.getHeight() - this.layoutInfo.getPopupBottomMinMargin()) {
            return 1;
        }
        if (this.isLandscapeMode) {
            if (this.anchorViewRect.right + this.popupWidth + this.spacing <= (this.screen.getWidth() - this.insets.right) - this.layoutInfo.getPopupHorizontalMinMargin()) {
                return 17;
            }
            if ((this.anchorViewRect.left - this.popupWidth) - this.spacing >= this.layoutInfo.getPopupHorizontalMinMargin() + this.insets.left) {
                return 16;
            }
        }
        return getLocationForAnchorByTouchArea(this.spacing);
    }

    private final int getLocationForAnchorByTouchArea(int i6) {
        Rect rect = this.anchorViewRect;
        PointF pointF = this.latestTouchPoint;
        int i10 = (int) pointF.x;
        rect.right = i10;
        rect.left = i10;
        int i11 = (int) pointF.y;
        rect.bottom = i11;
        rect.top = i11;
        return (i11 - this.popupHeight) - i6 >= this.layoutInfo.getPopupTopMinMargin() ? 0 : 1;
    }

    private final void getTargetObjectLocation(Rect rect) {
        getDescendantRectRelativeToSelf(this.itemView, rect);
        rect.top = this.itemView.getPaddingTop() + rect.top;
        if (!(this.itemInfo.getItemInfo() instanceof IconItem)) {
            rect.bottom = (int) ((ViewExtensionKt.getScale(this.itemView) * this.itemView.getHeight()) + rect.top);
            return;
        }
        BaseItem itemInfo = this.itemInfo.getItemInfo();
        k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
        MutableLiveData<IconStyle> style = ((IconItem) itemInfo).getStyle();
        int i6 = rect.top;
        IconStyle value = style.getValue();
        rect.bottom = i6 + (value != null ? value.getIconSize() : 0);
        if (this.isHorizontalIcon) {
            int paddingLeft = this.itemView.getPaddingLeft() + rect.left;
            rect.left = paddingLeft;
            IconStyle value2 = style.getValue();
            rect.right = paddingLeft + (value2 != null ? value2.getIconSize() : 0);
        }
    }

    private final void offsetPoints(float[] fArr, float f10, float f11) {
        for (int i6 = 0; i6 < fArr.length; i6 += 2) {
            fArr[i6] = fArr[i6] + f10;
            int i10 = i6 + 1;
            fArr[i10] = fArr[i10] + f11;
        }
    }

    private final void setPivot() {
        Number numberValueOf;
        Number numberValueOf2;
        ViewGroup.LayoutParams layoutParams = this.popup.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        int i6 = this.locationRelativeToAnchor;
        if ((i6 & 16) == 0) {
            numberValueOf = Integer.valueOf(this.anchorViewRect.centerX() - layoutParams2.leftMargin);
        } else {
            numberValueOf = Float.valueOf(i6 == 16 ? this.popupWidth : 0);
        }
        int i10 = this.locationRelativeToAnchor;
        if ((i10 & 16) != 0) {
            numberValueOf2 = Integer.valueOf(this.anchorViewRect.centerY() - layoutParams2.topMargin);
        } else {
            numberValueOf2 = Float.valueOf(i10 == 0 ? this.popupHeight : 0);
        }
        this.popup.setPivotX(numberValueOf.floatValue());
        this.popup.setPivotY(numberValueOf2.floatValue());
    }

    private final void setPosition(boolean z2) {
        this.popupWidth = this.popup.getLayoutParams().width;
        this.popupHeight = this.popup.getMeasuredHeight();
        this.spacing = z2 ? this.layoutInfo.getPopupGapBetweenWidget() : this.layoutInfo.getPopupGapBetweenIcon();
        this.locationRelativeToAnchor = getLocationForAnchor();
        setXPosition();
        setYPosition();
        setPivot();
    }

    private final void setXPosition() {
        int i6;
        ViewGroup.LayoutParams layoutParams = this.popup.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        int i10 = this.locationRelativeToAnchor;
        if (i10 == 16) {
            i6 = (this.anchorViewRect.left - this.spacing) - this.popupWidth;
        } else if (i10 != 17) {
            Rect rect = this.anchorViewRect;
            i6 = ((rect.right + rect.left) - this.popupWidth) / 2;
        } else {
            i6 = this.spacing + this.anchorViewRect.right;
        }
        adjustXPositionNotToClip(layoutParams2, i6);
    }

    public final Rect getAnchorView() {
        return this.anchorViewRect;
    }

    public final int getArrowXPosition() {
        ViewGroup.LayoutParams layoutParams = this.popup.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        return this.anchorViewRect.centerX() - ((FrameLayout.LayoutParams) layoutParams).leftMargin;
    }

    public final Context getContext() {
        return this.context;
    }

    public final int getLocationRelativeToAnchor() {
        return this.locationRelativeToAnchor;
    }

    public final ViewGroup getScreen() {
        return this.screen;
    }

    public final boolean isAboveAnchor() {
        return this.locationRelativeToAnchor == 0;
    }

    public final boolean isLocatedUpAndDown() {
        return (this.locationRelativeToAnchor & 16) == 0;
    }

    public final void setYPosition() {
        int i6;
        ViewGroup.LayoutParams layoutParams = this.popup.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        int i10 = this.locationRelativeToAnchor;
        if (i10 == 0) {
            i6 = (this.anchorViewRect.top - this.spacing) - this.popupHeight;
        } else if (i10 != 1) {
            Rect rect = this.anchorViewRect;
            i6 = ((rect.top + rect.bottom) - this.popupHeight) / 2;
        } else {
            i6 = this.spacing + this.anchorViewRect.bottom;
        }
        adjustYPositionNotToClip(layoutParams2, i6);
    }

    public /* synthetic */ QuickOptionPopupPosition(Context context, ViewGroup viewGroup, PopupAnchorInfo popupAnchorInfo, View view, View view2, PointF pointF, int i6, f fVar) {
        this(context, viewGroup, popupAnchorInfo, view, view2, (i6 & 32) != 0 ? new PointF(0.0f, 0.0f) : pointF);
    }
}
