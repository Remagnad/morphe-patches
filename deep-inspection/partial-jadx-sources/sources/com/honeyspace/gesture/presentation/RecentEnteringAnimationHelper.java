package com.honeyspace.gesture.presentation;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Interpolator;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.source.entity.TaskViewInfo;
import com.honeyspace.ui.common.taskScene.TaskSceneView;
import gi.k;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class RecentEnteringAnimationHelper implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final long GESTURE_TO_RECENT_ANIMATION_DURATION_MS = 300;
    private static final long TRANSLATION_START_DELAY_MS = 10;
    private final List<View> animateTargetViewList;
    private final Point displaySize;
    private final boolean hideLeash;
    private final um.g leashUpdateCallback;
    private final ViewGroup parentView;
    private final Interpolator scrollInterpolator;
    private final String tag;
    private final TaskViewInfo taskViewInfo;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public RecentEnteringAnimationHelper(ViewGroup viewGroup, TaskViewInfo taskViewInfo, Point point, List<? extends View> list, boolean z2, um.g gVar) {
        k.m(viewGroup, "parentView");
        k.m(taskViewInfo, "taskViewInfo");
        k.m(point, "displaySize");
        k.m(list, "animateTargetViewList");
        k.m(gVar, "leashUpdateCallback");
        this.parentView = viewGroup;
        this.taskViewInfo = taskViewInfo;
        this.displaySize = point;
        this.animateTargetViewList = list;
        this.hideLeash = z2;
        this.leashUpdateCallback = gVar;
        this.tag = "RecentEnteringAnimationHelper";
        this.scrollInterpolator = new r8.a(4);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void animateToRecent$lambda$7$lambda$4$lambda$3(RecentEnteringAnimationHelper recentEnteringAnimationHelper, ValueAnimator valueAnimator) {
        k.m(recentEnteringAnimationHelper, "this$0");
        Object animatedValue = valueAnimator.getAnimatedValue();
        k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        recentEnteringAnimationHelper.updateCurrentLeashTaskView(((Float) animatedValue).floatValue());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void animateToRecent$lambda$7$lambda$6$lambda$5(TaskSceneView taskSceneView, ValueAnimator valueAnimator) {
        k.m(taskSceneView, "$targetView");
        taskSceneView.invalidate();
    }

    private final PointF getPivot(Rect rect, PointF pointF) {
        return new PointF((rect.width() * pointF.x) + rect.left, (rect.height() * pointF.y) + rect.top);
    }

    private final PointF getPivotRatio(View view) {
        return (view.getWidth() == 0 || view.getHeight() == 0) ? new PointF(0.5f, 0.5f) : new PointF(view.getPivotX() / view.getWidth(), view.getPivotY() / view.getHeight());
    }

    private final List<Rect> getViewFromRects(List<? extends View> list) {
        ArrayList arrayList = new ArrayList();
        for (View view : list) {
            if (view == null) {
                arrayList.add(new Rect());
            } else {
                arrayList.add(getViewRect(view));
            }
        }
        return arrayList;
    }

    private final Rect getViewRect(View view) {
        int[] iArr = new int[2];
        view.getLocationOnScreen(iArr);
        float scale = ViewExtensionKt.getScale(this.parentView);
        int scaleX = (int) (view.getScaleX() * view.getMeasuredWidth() * scale);
        int scaleY = (int) (view.getScaleY() * view.getMeasuredHeight() * scale);
        int i6 = iArr[0];
        int i10 = iArr[1];
        return new Rect(i6, i10, scaleX + i6, scaleY + i10);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float scrollInterpolator$lambda$0(float f10) {
        float f11 = f10 - 1.0f;
        return (f11 * f11 * f11) + 1;
    }

    private final void updateCurrentLeashTaskView(float f10) {
        this.leashUpdateCallback.invoke(Float.valueOf(ViewExtensionKt.getScale(this.parentView)), Float.valueOf(ViewExtensionKt.getScale(this.parentView)), Float.valueOf(f10), Boolean.FALSE);
    }

    public final void animateToRecent(final um.a aVar) {
        AnimatorSet animatorSet;
        k.m(aVar, "endCallback");
        AnimatorSet animatorSet2 = new AnimatorSet();
        float scale = ViewExtensionKt.getScale(this.parentView);
        List<Rect> viewFromRects = getViewFromRects(this.animateTargetViewList);
        Point point = this.displaySize;
        float f10 = point.x * scale;
        float f11 = point.y * scale;
        int size = this.animateTargetViewList.size();
        int i6 = 0;
        boolean z2 = false;
        while (i6 < size) {
            View view = this.animateTargetViewList.get(i6);
            if (view == null) {
                animatorSet = animatorSet2;
            } else {
                TaskSceneView taskSceneView = (TaskSceneView) view;
                boolean z3 = taskSceneView.getVisibility() == 4;
                long j10 = z3 ? 0L : 10L;
                List<Rect> viewRectList = this.taskViewInfo.getViewRectList();
                AnimatorSet animatorSet3 = new AnimatorSet();
                PointF pivotRatio = getPivotRatio(taskSceneView);
                PointF pivot = getPivot(viewRectList.get(i6), pivotRatio);
                PointF pivot2 = getPivot(viewFromRects.get(i6), pivotRatio);
                boolean z9 = z2;
                ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(taskSceneView, (Property<TaskSceneView, Float>) View.TRANSLATION_X, taskSceneView.getTranslationX() + ((pivot.x - pivot2.x) / scale));
                objectAnimatorOfFloat.setStartDelay(j10);
                animatorSet3.play(objectAnimatorOfFloat);
                AnimatorSet animatorSet4 = animatorSet2;
                ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(taskSceneView, (Property<TaskSceneView, Float>) View.TRANSLATION_Y, (pivot.y - pivot2.y) / scale);
                objectAnimatorOfFloat2.setStartDelay(j10);
                animatorSet3.play(objectAnimatorOfFloat2);
                animatorSet3.play(ObjectAnimator.ofFloat(taskSceneView, (Property<TaskSceneView, Float>) View.SCALE_X, viewRectList.get(i6).width() / f10));
                animatorSet3.play(ObjectAnimator.ofFloat(taskSceneView, (Property<TaskSceneView, Float>) View.SCALE_Y, viewRectList.get(i6).height() / f11));
                animatorSet3.play(ObjectAnimator.ofFloat(taskSceneView, (Property<TaskSceneView, Float>) View.ALPHA, this.taskViewInfo.getViewAlphaList().get(i6).floatValue()));
                if (!(taskSceneView.getColorFilter() == this.taskViewInfo.getSceneColorFilter().get(i6).floatValue())) {
                    animatorSet3.play(ObjectAnimator.ofFloat(taskSceneView, TaskSceneView.Companion.getCOLOR_FILTER(), this.taskViewInfo.getSceneColorFilter().get(i6).floatValue()));
                }
                int i10 = 2;
                if (z3) {
                    ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
                    valueAnimatorOfFloat.addUpdateListener(new a7.g(1, this));
                    animatorSet3.play(valueAnimatorOfFloat);
                    z2 = true;
                } else {
                    ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(0.0f, 1.0f);
                    valueAnimatorOfFloat2.addUpdateListener(new a7.g(i10, taskSceneView));
                    animatorSet3.play(valueAnimatorOfFloat2);
                    z2 = z9;
                }
                animatorSet3.setInterpolator(this.scrollInterpolator);
                animatorSet = animatorSet4;
                animatorSet.play(animatorSet3);
            }
            i6++;
            animatorSet2 = animatorSet;
            size = size;
            viewFromRects = viewFromRects;
        }
        AnimatorSet animatorSet5 = animatorSet2;
        boolean z10 = z2;
        Animator recentEnterAnimator = this.taskViewInfo.getRecentEnterAnimation().getRecentEnterAnimator();
        Animator.AnimatorListener recentEnterAnimationEndListener = this.taskViewInfo.getRecentEnterAnimation().getRecentEnterAnimationEndListener();
        if (z10) {
            recentEnterAnimator.removeListener(recentEnterAnimationEndListener);
            animatorSet5.addListener(recentEnterAnimationEndListener);
        }
        animatorSet5.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.gesture.presentation.RecentEnteringAnimationHelper$animateToRecent$lambda$10$$inlined$doOnStart$1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animator");
                if (this.this$0.hideLeash) {
                    this.this$0.leashUpdateCallback.invoke(Float.valueOf(0.0f), Float.valueOf(0.0f), Float.valueOf(1.0f), Boolean.TRUE);
                }
            }
        });
        animatorSet5.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.gesture.presentation.RecentEnteringAnimationHelper$animateToRecent$lambda$10$$inlined$doOnEnd$1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animator");
                aVar.mo181invoke();
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animator");
            }
        });
        animatorSet5.setDuration(300L);
        animatorSet5.play(recentEnterAnimator);
        animatorSet5.start();
    }

    public final void finishEnteringRecentsImmediate() {
        LogTagBuildersKt.info(this, "finishEnteringRecentsImmediate, taskViewList : " + this.taskViewInfo.getTaskIdList());
        this.taskViewInfo.getRecentEnterAnimation().getRecentEnterAnimator().start();
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }
}
