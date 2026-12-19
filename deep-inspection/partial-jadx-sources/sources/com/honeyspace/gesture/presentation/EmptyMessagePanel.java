package com.honeyspace.gesture.presentation;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Point;
import android.graphics.Rect;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.fragment.app.y;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.gesture.recentinteraction.TaskViewMoveListener;
import com.honeyspace.sdk.source.entity.TaskViewInfo;
import com.honeyspace.ui.common.util.GroupTask;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class EmptyMessagePanel extends FrameLayout implements GestureViewInterface, LogTag {
    public static final Companion Companion = new Companion(null);
    private static final long EMPTY_PANEL_DISAPPEAR_DURATION_MS = 300;
    private final int dimColor;
    private final int dimFactor;
    private final Point displaySize;
    private float downPosX;
    private MutableStateFlow<Float> emptyMessagePanelFadeProgress;
    private final View emptyMessageTextView;
    private MutableStateFlow<Float> homeFadeProgress;
    private final String tag;
    private final TaskViewMoveListener taskViewMoveListener;

    /* JADX INFO: renamed from: com.honeyspace.gesture.presentation.EmptyMessagePanel$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.presentation.EmptyMessagePanel$1", f = "EmptyMessagePanel.kt", i = {}, l = {48}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements um.e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return EmptyMessagePanel.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableStateFlow mutableStateFlow = EmptyMessagePanel.this.homeFadeProgress;
                final EmptyMessagePanel emptyMessagePanel = EmptyMessagePanel.this;
                FlowCollector flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.presentation.EmptyMessagePanel.1.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit(((Number) obj2).floatValue(), (Continuation<? super n>) continuation);
                    }

                    public final Object emit(float f10, Continuation<? super n> continuation) {
                        emptyMessagePanel.taskViewMoveListener.homeFadeOutProgress(f10);
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (mutableStateFlow.collect(flowCollector, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.presentation.EmptyMessagePanel$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.presentation.EmptyMessagePanel$2", f = "EmptyMessagePanel.kt", i = {}, l = {53}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements um.e {
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return EmptyMessagePanel.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableStateFlow mutableStateFlow = EmptyMessagePanel.this.emptyMessagePanelFadeProgress;
                final EmptyMessagePanel emptyMessagePanel = EmptyMessagePanel.this;
                FlowCollector flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.presentation.EmptyMessagePanel.2.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit(((Number) obj2).floatValue(), (Continuation<? super n>) continuation);
                    }

                    public final Object emit(float f10, Continuation<? super n> continuation) {
                        emptyMessagePanel.emptyMessageTextView.setAlpha(f10);
                        EmptyMessagePanel emptyMessagePanel2 = emptyMessagePanel;
                        emptyMessagePanel2.setBackgroundColor(emptyMessagePanel2.getColorAlphaBound(emptyMessagePanel2.dimColor, (int) (emptyMessagePanel.dimFactor * f10)));
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (mutableStateFlow.collect(flowCollector, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.presentation.EmptyMessagePanel$move$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.presentation.EmptyMessagePanel$move$1", f = "EmptyMessagePanel.kt", i = {}, l = {72, 73}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01631 extends SuspendLambda implements um.e {
        final /* synthetic */ float $currentProgress;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01631(float f10, Continuation<? super C01631> continuation) {
            super(2, continuation);
            this.$currentProgress = f10;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return EmptyMessagePanel.this.new C01631(this.$currentProgress, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 == 1) {
                    uh.a.l0(obj);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
                return n.f17980a;
            }
            uh.a.l0(obj);
            MutableStateFlow mutableStateFlow = EmptyMessagePanel.this.homeFadeProgress;
            Float fBoxFloat = Boxing.boxFloat(this.$currentProgress);
            this.label = 1;
            if (mutableStateFlow.emit(fBoxFloat, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            MutableStateFlow mutableStateFlow2 = EmptyMessagePanel.this.emptyMessagePanelFadeProgress;
            Float fBoxFloat2 = Boxing.boxFloat(this.$currentProgress);
            this.label = 2;
            if (mutableStateFlow2.emit(fBoxFloat2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01631) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public EmptyMessagePanel(Context context, TaskViewMoveListener taskViewMoveListener, Point point) {
        super(context);
        k.m(context, "context");
        k.m(taskViewMoveListener, "taskViewMoveListener");
        k.m(point, "displaySize");
        this.taskViewMoveListener = taskViewMoveListener;
        this.displaySize = point;
        this.tag = "EmptyMessagePanel";
        this.dimColor = getResources().getColor(R.color.recent_dim_color, null);
        this.dimFactor = getResources().getInteger(R.integer.config_recentBgDarkenDimOnly);
        Float fValueOf = Float.valueOf(0.0f);
        this.homeFadeProgress = StateFlowKt.MutableStateFlow(fValueOf);
        this.emptyMessagePanelFadeProgress = StateFlowKt.MutableStateFlow(fValueOf);
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        int i6 = a9.a.f262e;
        a9.a aVar = (a9.a) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.gesture_empty_message_layout, this, false, DataBindingUtil.getDefaultComponent());
        k.l(aVar, "inflate(inflater, this, false)");
        View root = aVar.getRoot();
        k.l(root, "emptyMessageLayoutBinding.root");
        this.emptyMessageTextView = root;
        addView(aVar.getRoot());
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new AnonymousClass1(null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new AnonymousClass2(null), 3, null);
    }

    private final ValueAnimator getDisappearingEmptyMessagePanelWithAnimation(final boolean z2) {
        this.taskViewMoveListener.gotoHome();
        final float fFloatValue = this.homeFadeProgress.getValue().floatValue();
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(300L);
        valueAnimatorOfFloat.setInterpolator(new r8.a(2));
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.honeyspace.gesture.presentation.a
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                EmptyMessagePanel.getDisappearingEmptyMessagePanelWithAnimation$lambda$5$lambda$2(fFloatValue, this, z2, valueAnimator);
            }
        });
        valueAnimatorOfFloat.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.gesture.presentation.EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$lambda$5$$inlined$doOnEnd$1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animator");
                TaskViewMoveListener taskViewMoveListener = this.this$0.taskViewMoveListener;
                taskViewMoveListener.removeOverlayWindow();
                taskViewMoveListener.requestFinishRecentsAnimation();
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
        return valueAnimatorOfFloat;
    }

    public static /* synthetic */ ValueAnimator getDisappearingEmptyMessagePanelWithAnimation$default(EmptyMessagePanel emptyMessagePanel, boolean z2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = false;
        }
        return emptyMessagePanel.getDisappearingEmptyMessagePanelWithAnimation(z2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float getDisappearingEmptyMessagePanelWithAnimation$lambda$5$lambda$1(float f10) {
        float f11 = f10 - 1.0f;
        return (f11 * f11 * f11) + 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getDisappearingEmptyMessagePanelWithAnimation$lambda$5$lambda$2(float f10, EmptyMessagePanel emptyMessagePanel, boolean z2, ValueAnimator valueAnimator) {
        k.m(emptyMessagePanel, "this$0");
        Object animatedValue = valueAnimator.getAnimatedValue();
        k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        float fFloatValue = ((Float) animatedValue).floatValue();
        float f11 = f10 - (f10 * fFloatValue);
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(emptyMessagePanel), null, null, new EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$1(emptyMessagePanel, z2, f10, fFloatValue, f11, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(emptyMessagePanel), null, null, new EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$2(emptyMessagePanel, f11, null), 3, null);
    }

    @Override // com.honeyspace.gesture.presentation.GestureViewInterface
    public void addViewList(List<GroupTask> list) {
        GestureViewInterface.DefaultImpls.addViewList(this, list);
    }

    @Override // com.honeyspace.gesture.presentation.GestureViewInterface
    public void animateToRecentViewPositions(TaskViewInfo taskViewInfo) {
        k.m(taskViewInfo, "taskViewInfo");
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.play(getDisappearingEmptyMessagePanelWithAnimation(true));
        animatorSet.play(taskViewInfo.getRecentEnterAnimation().getRecentEnterAnimator());
        animatorSet.start();
    }

    @Override // com.honeyspace.gesture.presentation.GestureViewInterface
    public void clear() {
        GestureViewInterface.DefaultImpls.clear(this);
    }

    @Override // com.honeyspace.gesture.presentation.GestureViewInterface
    public void disappearTaskListWithAnimation() {
        getDisappearingEmptyMessagePanelWithAnimation$default(this, false, 1, null).start();
    }

    public final int getColorAlphaBound(int i6, int i10) {
        return (16777215 & i6) | (Math.max(Math.min(i10, ScoverState.TYPE_NFC_SMART_COVER), 0) << 24);
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.gesture.presentation.GestureViewInterface
    public int getTargetTaskRecyclerViewPosition() {
        return GestureViewInterface.DefaultImpls.getTargetTaskRecyclerViewPosition(this);
    }

    @Override // com.honeyspace.gesture.presentation.GestureViewInterface
    public boolean isCreatedFromHome() {
        return GestureViewInterface.DefaultImpls.isCreatedFromHome(this);
    }

    @Override // com.honeyspace.gesture.presentation.GestureViewInterface
    public boolean isTaskListAppeared() {
        return GestureViewInterface.DefaultImpls.isTaskListAppeared(this);
    }

    @Override // com.honeyspace.gesture.presentation.GestureViewInterface
    public void move(MotionEvent motionEvent, Rect rect, boolean z2) {
        k.m(motionEvent, "motionEvent");
        k.m(rect, "topDrawnRect");
        float x2 = motionEvent.getX() - this.downPosX;
        if (x2 < 0.0f) {
            x2 = 0.0f;
        }
        float f10 = (x2 / this.displaySize.x) * 2.0f;
        if (f10 > 1.0f) {
            f10 = 1.0f;
        }
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new C01631(f10, null), 3, null);
    }

    @Override // com.honeyspace.gesture.presentation.GestureViewInterface
    public void onActionDownEvent(MotionEvent motionEvent) {
        k.m(motionEvent, "motionEvent");
        this.downPosX = motionEvent.getX();
    }

    @Override // com.honeyspace.gesture.presentation.GestureViewInterface
    public void onStartQuickSwitchLaunchTask(float f10, MotionEvent motionEvent) {
        k.m(motionEvent, "motionEvent");
        getDisappearingEmptyMessagePanelWithAnimation$default(this, false, 1, null).start();
    }

    @Override // com.honeyspace.gesture.presentation.GestureViewInterface
    public void onStartQuickSwitchWithThreeFinger(boolean z2) {
    }

    @Override // com.honeyspace.gesture.presentation.GestureViewInterface
    public void requestAppearTaskList(boolean z2, MotionEvent motionEvent) {
        GestureViewInterface.DefaultImpls.requestAppearTaskList(this, z2, motionEvent);
    }
}
