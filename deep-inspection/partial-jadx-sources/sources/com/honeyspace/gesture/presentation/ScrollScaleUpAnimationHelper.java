package com.honeyspace.gesture.presentation;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateDecelerateInterpolator;
import com.honeyspace.common.utils.ViewExtensionKt;
import gi.k;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class ScrollScaleUpAnimationHelper {
    public static final Companion Companion = new Companion(null);
    private static final long TASK_LIST_SCALE_UP_ANIM_DURATION_MS = 200;
    private final MutableStateFlow<Boolean> isTaskListScaleApplied;
    private final um.f leashUpdateCallback;
    private final ViewGroup parentView;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.presentation.ScrollScaleUpAnimationHelper$emitTaskListScaleApplied$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.presentation.ScrollScaleUpAnimationHelper$emitTaskListScaleApplied$1", f = "ScrollScaleUpAnimationHelper.kt", i = {}, l = {65}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements um.e {
        final /* synthetic */ boolean $scaleApplied;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(boolean z2, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$scaleApplied = z2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return ScrollScaleUpAnimationHelper.this.new AnonymousClass1(this.$scaleApplied, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableStateFlow<Boolean> mutableStateFlowIsTaskListScaleApplied = ScrollScaleUpAnimationHelper.this.isTaskListScaleApplied();
                Boolean boolBoxBoolean = Boxing.boxBoolean(this.$scaleApplied);
                this.label = 1;
                if (mutableStateFlowIsTaskListScaleApplied.emit(boolBoxBoolean, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public ScrollScaleUpAnimationHelper(ViewGroup viewGroup, um.f fVar) {
        k.m(viewGroup, "parentView");
        k.m(fVar, "leashUpdateCallback");
        this.parentView = viewGroup;
        this.leashUpdateCallback = fVar;
        this.isTaskListScaleApplied = StateFlowKt.MutableStateFlow(Boolean.FALSE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void emitTaskListScaleApplied(boolean z2) {
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this.parentView), null, null, new AnonymousClass1(z2, null), 3, null);
    }

    private final <T> ObjectAnimator getObjectAnimator(T t10, Property<T, Float> property, float f10) {
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(t10, property, f10);
        k.l(objectAnimatorOfFloat, "ofFloat(this, property, value)");
        return objectAnimatorOfFloat;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startTaskListScaleUpAnimation$lambda$4$lambda$3$lambda$2(ScrollScaleUpAnimationHelper scrollScaleUpAnimationHelper, ValueAnimator valueAnimator) {
        k.m(scrollScaleUpAnimationHelper, "this$0");
        Iterator it = k9.a.B(scrollScaleUpAnimationHelper.parentView).iterator();
        while (it.hasNext()) {
            ((View) it.next()).invalidate();
        }
        scrollScaleUpAnimationHelper.leashUpdateCallback.invoke(Float.valueOf(scrollScaleUpAnimationHelper.parentView.getScaleX()), Float.valueOf(scrollScaleUpAnimationHelper.parentView.getScaleY()), Float.valueOf(0.0f));
    }

    public final MutableStateFlow<Boolean> isTaskListScaleApplied() {
        return this.isTaskListScaleApplied;
    }

    public final void startTaskListScaleUpAnimation() {
        emitTaskListScaleApplied(true);
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.setDuration(200L);
        animatorSet.setInterpolator(new AccelerateDecelerateInterpolator());
        animatorSet.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.gesture.presentation.ScrollScaleUpAnimationHelper$startTaskListScaleUpAnimation$1$1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                this.this$0.emitTaskListScaleApplied(false);
            }
        });
        ViewGroup viewGroup = this.parentView;
        Property property = View.SCALE_X;
        k.l(property, "SCALE_X");
        animatorSet.play(getObjectAnimator(viewGroup, property, 1.0f));
        ViewGroup viewGroup2 = this.parentView;
        Property property2 = View.SCALE_Y;
        k.l(property2, "SCALE_Y");
        animatorSet.play(getObjectAnimator(viewGroup2, property2, 1.0f));
        ViewGroup viewGroup3 = this.parentView;
        Property property3 = View.TRANSLATION_Y;
        k.l(property3, "TRANSLATION_Y");
        animatorSet.play(getObjectAnimator(viewGroup3, property3, 0.0f));
        for (View view : k9.a.B(this.parentView)) {
            Property property4 = View.SCALE_X;
            k.l(property4, "SCALE_X");
            animatorSet.play(getObjectAnimator(view, property4, 1.0f));
            Property property5 = View.SCALE_Y;
            k.l(property5, "SCALE_Y");
            animatorSet.play(getObjectAnimator(view, property5, 1.0f));
        }
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.addUpdateListener(new a7.g(3, this));
        animatorSet.play(valueAnimatorOfFloat);
        animatorSet.start();
    }
}
