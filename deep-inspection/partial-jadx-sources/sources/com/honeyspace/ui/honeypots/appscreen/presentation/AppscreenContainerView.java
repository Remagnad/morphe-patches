package com.honeyspace.ui.honeypots.appscreen.presentation;

import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.PointF;
import android.util.AttributeSet;
import android.view.DragEvent;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.ui.common.drag.DragAnimationOperator;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragShadowBuilderWrapper;
import com.honeyspace.ui.common.drag.DragVIProvider;
import com.honeyspace.ui.common.drag.OutlineBitmapProvider;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.touch.TouchController;
import com.honeyspace.ui.common.util.MotionEventUtils;
import com.honeyspace.ui.honeypots.appscreen.presentation.AppscreenContainerView;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import nm.m;
import oa.a;
import oa.c;
import r8.h;
import r8.j;
import ra.b;
import ta.d;

/* JADX INFO: loaded from: classes2.dex */
public final class AppscreenContainerView extends FrameLayout implements DragAnimationOperator, LogTag {

    @Inject
    public AccessibilityUtils accessibilityUtils;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6710e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AppscreenViewModel f6711h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList f6712i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public TouchController f6713j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public QuickOptionUtil f6714k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public AnimatorSet f6715l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final PointF f6716m;

    @Inject
    public PreferenceDataSource preferenceDataSource;

    @Inject
    public d saLogging;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppscreenContainerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6710e = "AppscreenContainerView";
        this.f6712i = new ArrayList();
        this.f6716m = new PointF();
    }

    public static void a(View view, DragVIProvider dragVIProvider, AppscreenContainerView appscreenContainerView, PointF pointF, boolean z2, AppscreenContainerView appscreenContainerView2, PointF pointF2, ValueAnimator valueAnimator) {
        k.m(view, "$dragView");
        k.m(dragVIProvider, "$dragScale");
        k.m(appscreenContainerView, "this$0");
        k.m(pointF, "$targetCenterPointF");
        k.m(appscreenContainerView2, "$parent");
        k.m(valueAnimator, "it");
        view.setScaleX(dragVIProvider.getFromValueF() - (valueAnimator.getAnimatedFraction() * (dragVIProvider.getFromValueF() - dragVIProvider.getToValueF())));
        view.setScaleY(view.getScaleX());
        PointF dragLocationPointF = appscreenContainerView.getDragLocationPointF();
        if (pointF2 != null) {
            dragLocationPointF.x += pointF2.x;
            dragLocationPointF.y += pointF2.y;
        }
        float f10 = dragLocationPointF.x - pointF.x;
        if (z2) {
            f10 = -(appscreenContainerView2.getWidth() - (f10 + view.getWidth()));
        }
        view.setTranslationX(f10);
        view.setTranslationY(dragLocationPointF.y - pointF.y);
    }

    public static void b(AppscreenContainerView appscreenContainerView, PointF pointF, float f10, View view, boolean z2, AppscreenContainerView appscreenContainerView2, float f11, PointF pointF2, ValueAnimator valueAnimator) {
        k.m(appscreenContainerView, "this$0");
        k.m(pointF, "$targetCenterPointF");
        k.m(view, "$dragView");
        k.m(appscreenContainerView2, "$parent");
        k.m(valueAnimator, "it");
        PointF dragLocationPointF = appscreenContainerView.getDragLocationPointF();
        if (pointF2 != null) {
            dragLocationPointF.x += pointF2.x;
            dragLocationPointF.y += pointF2.y;
        }
        float animatedFraction = valueAnimator.getAnimatedFraction() * ((dragLocationPointF.x - pointF.x) - f10);
        view.setTranslationX(z2 ? -(appscreenContainerView2.getWidth() - ((f10 + animatedFraction) + view.getWidth())) : f10 + animatedFraction);
        view.setTranslationY((valueAnimator.getAnimatedFraction() * ((dragLocationPointF.y - pointF.y) - f11)) + f11);
    }

    private final PointF getDragLocationPointF() {
        return new PointF(getDownTouchRawPos().x, getDownTouchRawPos().y);
    }

    private final View getMoreButton() {
        View viewFindViewById;
        return (!e() || (viewFindViewById = findViewById(R.id.more_icon_imageview_land)) == null) ? findViewById(R.id.more_icon_imageview) : viewFindViewById;
    }

    private final View getSearchBar() {
        View viewFindViewById;
        return (!e() || (viewFindViewById = findViewById(R.id.app_search_wrapper_land)) == null) ? findViewById(R.id.app_search_wrapper) : viewFindViewById;
    }

    private final b getSearchBarClickListener() {
        b bVar;
        View searchBar = getSearchBar();
        if (searchBar == null) {
            return null;
        }
        if (e()) {
            c cVar = (c) DataBindingUtil.getBinding(searchBar);
            if (cVar == null || (bVar = cVar.f18778m) == null) {
                a aVar = (a) DataBindingUtil.getBinding(searchBar);
                if (aVar == null) {
                    return null;
                }
                bVar = aVar.f18766l;
            }
        } else {
            a aVar2 = (a) DataBindingUtil.getBinding(searchBar);
            if (aVar2 == null) {
                return null;
            }
            bVar = aVar2.f18766l;
        }
        return bVar;
    }

    public final boolean c(MotionEvent motionEvent) {
        TouchController touchController = null;
        this.f6713j = null;
        if (motionEvent != null) {
            LogTagBuildersKt.info(this, "findActiveTouchController ev = " + Integer.valueOf(motionEvent.getAction()));
            for (TouchController touchController2 : this.f6712i) {
                if (touchController2.onControllerInterceptTouchEvent(motionEvent)) {
                    LogTagBuildersKt.info(this, "founded touch controller : " + touchController2);
                    touchController = touchController2;
                    break;
                }
            }
        }
        this.f6713j = touchController;
        return touchController != null;
    }

    public final ValueAnimator d(View view, PointF pointF, DragVIProvider dragVIProvider, PointF pointF2) {
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(dragVIProvider.getDuration());
        valueAnimatorOfFloat.setInterpolator(dragVIProvider.getInterpolator());
        PointF pointF3 = new PointF();
        int i6 = 1;
        valueAnimatorOfFloat.addUpdateListener(new ra.d(view, dragVIProvider, this, pointF, getLayoutDirection() == 1, this, pointF2, 0));
        valueAnimatorOfFloat.addListener(new j(i6, pointF3, view));
        return valueAnimatorOfFloat;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchDragEvent(DragEvent dragEvent) {
        if (dragEvent != null) {
            getDownTouchRawPos().set(dragEvent.getX(), dragEvent.getY());
        }
        return super.dispatchDragEvent(dragEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        k.m(keyEvent, "event");
        QuickOptionUtil quickOptionUtil = this.f6714k;
        if (quickOptionUtil == null) {
            k.Z("quickOptionUtil");
            throw null;
        }
        if (quickOptionUtil.handleKeyEvent(keyEvent)) {
            return false;
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (motionEvent != null && MotionEventUtils.INSTANCE.isSPenButtonPressed(motionEvent)) {
            LogTagBuildersKt.info(this, "dispatchTouchEvent return SPen button pressed");
            return false;
        }
        QuickOptionUtil quickOptionUtil = this.f6714k;
        if (quickOptionUtil == null) {
            k.Z("quickOptionUtil");
            throw null;
        }
        if (QuickOptionUtil.DefaultImpls.handleTouchEvent$default(quickOptionUtil, motionEvent, false, 2, null)) {
            return false;
        }
        if (!isDragAnimRunning() && motionEvent != null) {
            getDownTouchRawPos().set(motionEvent.getX(), motionEvent.getY());
        }
        super.dispatchTouchEvent(motionEvent);
        return true;
    }

    public final boolean e() {
        return getResources().getConfiguration().orientation == 2;
    }

    @Override // com.honeyspace.ui.common.drag.DragAnimationOperator
    public final void finish() {
        AnimatorSet animatorSet = this.f6715l;
        if (animatorSet == null || !animatorSet.isRunning()) {
            return;
        }
        animatorSet.cancel();
    }

    public final AccessibilityUtils getAccessibilityUtils() {
        AccessibilityUtils accessibilityUtils = this.accessibilityUtils;
        if (accessibilityUtils != null) {
            return accessibilityUtils;
        }
        k.Z("accessibilityUtils");
        throw null;
    }

    @Override // android.view.ViewGroup
    public int getDescendantFocusability() {
        AppscreenViewModel appscreenViewModel = this.f6711h;
        if (appscreenViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        if (appscreenViewModel.C) {
            return 393216;
        }
        return super.getDescendantFocusability();
    }

    @Override // com.honeyspace.ui.common.drag.DragAnimationOperator
    public PointF getDownTouchRawPos() {
        return this.f6716m;
    }

    public final PreferenceDataSource getPreferenceDataSource() {
        PreferenceDataSource preferenceDataSource = this.preferenceDataSource;
        if (preferenceDataSource != null) {
            return preferenceDataSource;
        }
        k.Z("preferenceDataSource");
        throw null;
    }

    public final d getSaLogging() {
        d dVar = this.saLogging;
        if (dVar != null) {
            return dVar;
        }
        k.Z("saLogging");
        throw null;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6710e;
    }

    @Override // com.honeyspace.ui.common.drag.DragAnimationOperator
    public final boolean isDragAnimRunning() {
        AnimatorSet animatorSet = this.f6715l;
        if (animatorSet != null) {
            return animatorSet.isRunning();
        }
        return false;
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        boolean z2 = false;
        if (motionEvent != null && MotionEventUtils.INSTANCE.isSPenButtonPressed(motionEvent)) {
            z2 = true;
        }
        if (z2) {
            return true;
        }
        return c(motionEvent);
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        LogTagBuildersKt.info(this, "onTouch event = " + (motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null));
        TouchController touchController = this.f6713j;
        return touchController != null ? touchController.onControllerTouchEvent(motionEvent) : c(motionEvent);
    }

    public final void setAccessibilityUtils(AccessibilityUtils accessibilityUtils) {
        k.m(accessibilityUtils, "<set-?>");
        this.accessibilityUtils = accessibilityUtils;
    }

    public final void setPreferenceDataSource(PreferenceDataSource preferenceDataSource) {
        k.m(preferenceDataSource, "<set-?>");
        this.preferenceDataSource = preferenceDataSource;
    }

    public final void setSaLogging(d dVar) {
        k.m(dVar, "<set-?>");
        this.saLogging = dVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v5, types: [com.honeyspace.ui.honeypots.appscreen.presentation.AppscreenContainerView, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r20v0, types: [android.view.View, com.honeyspace.ui.honeypots.appscreen.presentation.AppscreenContainerView] */
    /* JADX WARN: Type inference failed for: r5v2, types: [android.view.View] */
    /* JADX WARN: Type inference failed for: r5v3, types: [boolean] */
    /* JADX WARN: Type inference failed for: r9v0 */
    /* JADX WARN: Type inference failed for: r9v1, types: [android.view.ViewGroup] */
    /* JADX WARN: Type inference failed for: r9v4 */
    @Override // com.honeyspace.ui.common.drag.DragAnimationOperator
    public final void startDrag(ArrayList arrayList, float f10, um.a aVar) {
        MultiSelectMode multiSelectMode;
        ?? r10 = this;
        k.m(arrayList, "dragItems");
        k.m(aVar, "updateDragAndDrop");
        if (arrayList.isEmpty()) {
            return;
        }
        int i6 = 0;
        View view = ((DragItem) arrayList.get(0)).getView();
        IconView iconView = view instanceof IconView ? (IconView) view : null;
        int i10 = 1;
        boolean z2 = arrayList.size() == 1 && !(iconView != null && (multiSelectMode = iconView.getMultiSelectMode()) != null && multiSelectMode.getVisibility());
        int i11 = 2;
        List shadowPosition$default = DragShadowBuilderWrapper.getShadowPosition$default(DragShadowBuilderWrapper.INSTANCE, getContext().getResources().getDisplayMetrics().density, 0.0f, 2, null);
        AnimatorSet animatorSet = new AnimatorSet();
        List listQ0 = m.Q0(arrayList);
        ArrayList arrayList2 = new ArrayList();
        Iterator it = listQ0.iterator();
        while (it.hasNext()) {
            View view2 = ((DragItem) it.next()).getView();
            if (view2 != null) {
                arrayList2.add(view2);
            }
        }
        int i12 = 0;
        for (Object obj : arrayList2) {
            int i13 = i12 + 1;
            if (i12 < 0) {
                uh.a.k0();
                throw null;
            }
            final ?? r11 = (View) obj;
            int[] iArr = new int[i11];
            r11.getLocationOnScreen(iArr);
            final PointF pointF = new PointF();
            PointF pointF2 = r11 instanceof OutlineBitmapProvider ? new PointF(((OutlineBitmapProvider) r11).getCenterPosition()) : new PointF(r11.getWidth() / 2.0f, r11.getHeight() / 2.0f);
            pointF.x = pointF2.x;
            pointF.y = pointF2.y;
            int size = (arrayList.size() - i10) - i12;
            PointF pointF3 = shadowPosition$default.size() > size ? (PointF) shadowPosition$default.get(size) : null;
            ViewExtensionKt.removeFromParent(r11);
            r11.setElevation(f10);
            IconView iconView2 = r11 instanceof IconView ? (IconView) r11 : null;
            if (iconView2 != null) {
                iconView2.onStartDragAnimation();
            }
            r10.addView(r11);
            float[] fArr = new float[i11];
            // fill-array-data instruction
            fArr[0] = 0.0f;
            fArr[1] = 1.0f;
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(fArr);
            DragVIProvider.DragTransition dragTransition = DragVIProvider.DragTransition.INSTANCE;
            valueAnimatorOfFloat.setDuration(dragTransition.getDuration());
            valueAnimatorOfFloat.setInterpolator(dragTransition.getInterpolator());
            final float f11 = iArr[i6];
            final float f12 = iArr[i10];
            final ?? r12 = getLayoutDirection() == i10 ? i10 : i6;
            AnimatorSet animatorSet2 = animatorSet;
            List list = shadowPosition$default;
            final PointF pointF4 = pointF3;
            valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ra.c
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    AppscreenContainerView.b(this.f21454e, pointF, f11, r11, r12, this, f12, pointF4, valueAnimator);
                }
            });
            ValueAnimator valueAnimatorD = d(r11, pointF, DragVIProvider.DragScaleDown.INSTANCE, pointF3);
            ValueAnimator valueAnimatorD2 = d(r11, pointF, DragVIProvider.DragScaleUp.INSTANCE, pointF3);
            if (z2) {
                animatorSet2.play(valueAnimatorOfFloat);
            } else {
                animatorSet2.play(valueAnimatorD).after(valueAnimatorD.getStartDelay()).after(valueAnimatorOfFloat);
                animatorSet2.play(valueAnimatorD2).after(valueAnimatorD);
            }
            r10 = this;
            animatorSet = animatorSet2;
            i12 = i13;
            i11 = 2;
            shadowPosition$default = list;
            i6 = 0;
            i10 = 1;
        }
        AnimatorSet animatorSet3 = animatorSet;
        ?? r13 = r10;
        animatorSet3.addListener(new h(r13, aVar, 1, arrayList));
        animatorSet3.start();
        r13.f6715l = animatorSet3;
    }

    @Override // android.view.View
    public final String toString() {
        return super.toString() + " - visibility:" + getVisibility() + ", alpha:" + getAlpha();
    }
}
