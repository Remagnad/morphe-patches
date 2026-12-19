package com.honeyspace.gesture.presentation;

import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.FloatProperty;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;

/* JADX INFO: loaded from: classes.dex */
public interface PagedOrientationHandler {
    public static final PagedOrientationHandler PORTRAIT = new PortraitPagedViewHandler();
    public static final Int2DAction<View> VIEW_SCROLL_BY = new com.android.systemui.plugins.omni.b(3);
    public static final Int2DAction<View> VIEW_SCROLL_TO = new com.android.systemui.plugins.omni.b(4);
    public static final Float2DAction<Canvas> CANVAS_TRANSLATE = new com.android.systemui.plugins.omni.b(5);
    public static final Float2DAction<Matrix> MATRIX_POST_TRANSLATE = new com.android.systemui.plugins.omni.b(6);

    public static class ChildBounds {
        public final int childPrimaryEnd;
        public final int childSecondaryEnd;
        public final int primaryDimension;
        public final int secondaryDimension;

        public ChildBounds(int i6, int i10, int i11, int i12) {
            this.primaryDimension = i6;
            this.secondaryDimension = i10;
            this.childPrimaryEnd = i11;
            this.childSecondaryEnd = i12;
        }
    }

    public interface Float2DAction<T> {
        void call(T t10, float f10, float f11);
    }

    public interface Int2DAction<T> {
        void call(T t10, int i6, int i10);
    }

    int getCenterForPage(View view, Rect rect);

    ChildBounds getChildBounds(View view, int i6, int i10, boolean z2);

    int getChildStart(View view);

    int getClearAllSidePadding(View view, boolean z2);

    float getDegreesRotated();

    float getEnd(RectF rectF);

    int getMeasuredSize(View view);

    float getPrimaryDirection(MotionEvent motionEvent, int i6);

    float getPrimaryScale(View view);

    int getPrimaryScroll(View view);

    float getPrimarySize(RectF rectF);

    int getPrimarySize(View view);

    float getPrimaryValue(float f10, float f11);

    int getPrimaryValue(int i6, int i10);

    <T> T getPrimaryValue(T t10, T t11);

    float getPrimaryVelocity(VelocityTracker velocityTracker, int i6);

    FloatProperty<View> getPrimaryViewTranslate();

    boolean getRecentsRtlSetting(Resources resources);

    int getRotation();

    int getScrollOffsetEnd(View view, Rect rect);

    int getScrollOffsetStart(View view, Rect rect);

    int getSecondaryDimension(View view);

    int getSecondaryTranslationDirectionFactor();

    float getSecondaryValue(float f10, float f11);

    int getSecondaryValue(int i6, int i10);

    <T> T getSecondaryValue(T t10, T t11);

    FloatProperty<View> getSecondaryViewTranslate();

    float getStart(RectF rectF);

    boolean isLayoutNaturalToLauncher();

    <T> void set(T t10, Int2DAction<T> int2DAction, int i6, int i10);

    void setMaxScroll(AccessibilityEvent accessibilityEvent, int i6);

    <T> void setPrimary(T t10, Float2DAction<T> float2DAction, float f10);

    <T> void setPrimary(T t10, Int2DAction<T> int2DAction, int i6);

    void setPrimaryScale(View view, float f10);

    <T> void setSecondary(T t10, Float2DAction<T> float2DAction, float f10);

    void setSecondaryScale(View view, float f10);
}
