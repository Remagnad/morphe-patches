package com.honeyspace.ui.common.pagereorder;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.util.FloatProperty;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewParent;
import cn.m;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.animation.SpringAnimationBuilder;
import com.honeyspace.ui.common.util.VibratorUtil;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.JobKt__JobKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import m6.q;
import mm.d;
import mm.f;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class PageReorder implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final float EXPANSION_ANIM_FACTOR = 1.05f;
    private static final int INVALID_RANK = -1;
    private static final long PAGE_REORDER_ANIMATION_DURATION = 300;
    private static final long REORDERING_SIDE_PAGE_HOVER_TIMEOUT_MS = 100;
    private static final float SHRINK_ANIM_FACTOR = 0.96f;
    private final PageReorder$SCALE_PROPERTY$1 SCALE_PROPERTY;
    private float cellLayoutScale;
    private final Context context;
    private int currentScroll;
    private int distanceBetweenCellLayout;
    private f dragStart;
    private final d expansionAnimationBuilder$delegate;
    private FastRecyclerView fastRecyclerView;
    private int fromRank;
    private final HoneySharedData honeySharedData;
    private final CoroutineScope honeySpaceScope;
    private boolean isStartedPageReordering;
    private f latestTouchPoint;
    private final CoroutineDispatcher mainDispatcher;
    private e notifyPageReorder;
    private float originalScale;
    private f originalTranslation;
    private float originalWidth;
    private ObjectAnimator pageReorderingAnimation;
    private Job pageReorderingJob;
    private f pageThreshold;
    private final d shrinkAnimationBuilder$delegate;
    private AnimatorSet springAnimation;
    private Job springAnimationJob;
    private final String tag;
    private View target;
    private int targetScroll;
    private f touchDown;
    private final VibratorUtil vibratorUtil;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    public enum PagePosition {
        LEFT,
        RIGHT
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.pagereorder.PageReorder$getPageRank$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements e {
        final /* synthetic */ FastRecyclerView $this_getPageRank;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(FastRecyclerView fastRecyclerView) {
            super(2);
            this.$this_getPageRank = fastRecyclerView;
        }

        public final Boolean invoke(int i6, View view) {
            gi.k.m(view, "<anonymous parameter 1>");
            return (Boolean) this.$this_getPageRank.isValidCellLayoutRank().invoke(Integer.valueOf(i6));
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            return invoke(((Number) obj).intValue(), (View) obj2);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.pagereorder.PageReorder$sendPageReorderAnimationEvent$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.pagereorder.PageReorder$sendPageReorderAnimationEvent$1", f = "PageReorder.kt", i = {}, l = {371}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02861 extends SuspendLambda implements e {
        final /* synthetic */ boolean $start;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02861(boolean z2, Continuation<? super C02861> continuation) {
            super(2, continuation);
            this.$start = z2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return PageReorder.this.new C02861(this.$start, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(PageReorder.this.honeySharedData, "StartPageReorder");
                if (event != null) {
                    Boolean boolBoxBoolean = Boxing.boxBoolean(this.$start);
                    this.label = 1;
                    if (event.emit(boolBoxBoolean, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
            return ((C02861) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.pagereorder.PageReorder$startReorderPageJob$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.pagereorder.PageReorder$startReorderPageJob$1", f = "PageReorder.kt", i = {}, l = {289, 290}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02871 extends SuspendLambda implements e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.ui.common.pagereorder.PageReorder$startReorderPageJob$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.pagereorder.PageReorder$startReorderPageJob$1$1", f = "PageReorder.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00591 extends SuspendLambda implements e {
            int label;
            final /* synthetic */ PageReorder this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00591(PageReorder pageReorder, Continuation<? super C00591> continuation) {
                super(2, continuation);
                this.this$0 = pageReorder;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new C00591(this.this$0, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                this.this$0.pageReorderingAnimation.start();
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((C00591) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        public C02871(Continuation<? super C02871> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return PageReorder.this.new C02871(continuation);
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
            this.label = 1;
            if (DelayKt.delay(100L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            CoroutineDispatcher coroutineDispatcher = PageReorder.this.mainDispatcher;
            C00591 c00591 = new C00591(PageReorder.this, null);
            this.label = 2;
            if (BuildersKt.withContext(coroutineDispatcher, c00591, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02871) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.pagereorder.PageReorder$startSpringAnimationJob$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.pagereorder.PageReorder$startSpringAnimationJob$1", f = "PageReorder.kt", i = {}, l = {208, 209}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02881 extends SuspendLambda implements e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.ui.common.pagereorder.PageReorder$startSpringAnimationJob$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.pagereorder.PageReorder$startSpringAnimationJob$1$1", f = "PageReorder.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00601 extends SuspendLambda implements e {
            int label;
            final /* synthetic */ PageReorder this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00601(PageReorder pageReorder, Continuation<? super C00601> continuation) {
                super(2, continuation);
                this.this$0 = pageReorder;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new C00601(this.this$0, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                this.this$0.startSpringAnimation();
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((C00601) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        public C02881(Continuation<? super C02881> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return PageReorder.this.new C02881(continuation);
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
            long tapTimeout = ViewConfiguration.getTapTimeout();
            this.label = 1;
            if (DelayKt.delay(tapTimeout, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            CoroutineDispatcher coroutineDispatcher = PageReorder.this.mainDispatcher;
            C00601 c00601 = new C00601(PageReorder.this, null);
            this.label = 2;
            if (BuildersKt.withContext(coroutineDispatcher, c00601, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02881) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX WARN: Type inference failed for: r2v13, types: [com.honeyspace.ui.common.pagereorder.PageReorder$SCALE_PROPERTY$1] */
    @Inject
    public PageReorder(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, HoneySharedData honeySharedData, VibratorUtil vibratorUtil) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "honeySpaceScope");
        gi.k.m(coroutineDispatcher, "mainDispatcher");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(vibratorUtil, "vibratorUtil");
        this.context = context;
        this.honeySpaceScope = coroutineScope;
        this.mainDispatcher = coroutineDispatcher;
        this.honeySharedData = honeySharedData;
        this.vibratorUtil = vibratorUtil;
        this.tag = "PageReorder";
        this.notifyPageReorder = PageReorder$notifyPageReorder$1.INSTANCE;
        this.fromRank = -1;
        this.target = new View(context);
        Float fValueOf = Float.valueOf(0.0f);
        this.originalTranslation = new f(fValueOf, fValueOf);
        this.pageThreshold = new f(0, 0);
        this.touchDown = new f(fValueOf, fValueOf);
        this.dragStart = new f(fValueOf, fValueOf);
        this.shrinkAnimationBuilder$delegate = gi.k.G(new PageReorder$shrinkAnimationBuilder$2(this));
        this.expansionAnimationBuilder$delegate = gi.k.G(new PageReorder$expansionAnimationBuilder$2(this));
        this.latestTouchPoint = new f(fValueOf, fValueOf);
        this.springAnimationJob = JobKt__JobKt.Job$default((Job) null, 1, (Object) null);
        this.pageReorderingJob = JobKt__JobKt.Job$default((Job) null, 1, (Object) null);
        this.pageReorderingAnimation = new ObjectAnimator();
        this.SCALE_PROPERTY = new FloatProperty<View>() { // from class: com.honeyspace.ui.common.pagereorder.PageReorder$SCALE_PROPERTY$1
            @Override // android.util.Property
            public Float get(View view) {
                gi.k.m(view, "view");
                return Float.valueOf(view.getScaleX());
            }

            @Override // android.util.FloatProperty
            public void setValue(View view, float f10) {
                gi.k.m(view, "view");
                ViewExtensionKt.setScale(view, f10);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void _set_target_$lambda$2$lambda$1(PageReorder pageReorder, View view, int i6, int i10, int i11, int i12) {
        gi.k.m(pageReorder, "this$0");
        pageReorder.currentScroll = i6;
        if (pageReorder.isStartedPageReordering) {
            pageReorder.target.setTranslationX(pageReorder.getTargetTranslationX());
        }
    }

    private final n cancelPageReorderingJob() {
        Job job = this.pageReorderingJob;
        if (!job.isActive()) {
            job = null;
        }
        if (job == null) {
            return null;
        }
        Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        return n.f17980a;
    }

    private final ObjectAnimator createPageAnimationMoveTo(final View view, float f10) {
        final float translationX = view.getTranslationX();
        ObjectAnimator objectAnimatorAnimateTranslationX = ViewExtensionKt.animateTranslationX(view, f10 + translationX);
        objectAnimatorAnimateTranslationX.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.ui.common.pagereorder.PageReorder$createPageAnimationMoveTo$lambda$28$$inlined$doOnEnd$1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                gi.k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                gi.k.m(animator, "animator");
                view.setTranslationX(translationX);
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
                gi.k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                gi.k.m(animator, "animator");
            }
        });
        return objectAnimatorAnimateTranslationX;
    }

    private final void endPageReorder(String str, boolean z2) {
        LogTagBuildersKt.info(this, "endPageReorder, " + str + ", immediately? " + z2 + ", active? " + isActiveTouchEvent());
        if (isActiveTouchEvent()) {
            Job job = this.springAnimationJob;
            if (!job.isActive()) {
                job = null;
            }
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            AnimatorSet animatorSet = this.springAnimation;
            if (animatorSet != null) {
                if (!animatorSet.isRunning()) {
                    animatorSet = null;
                }
                if (animatorSet != null) {
                    animatorSet.cancel();
                }
            }
            Job job2 = this.pageReorderingJob;
            if (!job2.isActive()) {
                job2 = null;
            }
            if (job2 != null) {
                Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
            }
            ObjectAnimator objectAnimator = this.pageReorderingAnimation;
            ObjectAnimator objectAnimator2 = objectAnimator.isRunning() ? objectAnimator : null;
            if (objectAnimator2 != null) {
                objectAnimator2.cancel();
            }
            if (!isStartedSpringAnimation()) {
                LogTagBuildersKt.info(this, "skip below, not start springAnimation");
                return;
            }
            revertScaleAnimation(z2);
            if (!this.isStartedPageReordering) {
                LogTagBuildersKt.info(this, "skip below, not start reordering");
                return;
            }
            this.isStartedPageReordering = false;
            startDropAnimation(z2);
            LogTagBuildersKt.info(this, "notifyPageReorder? " + this.fromRank + " -> " + getToRank());
            if (this.fromRank == getToRank()) {
                return;
            }
            if (getToRank() == -1) {
                LogTagBuildersKt.warn(this, "pageReorder to invalidRank!!");
            } else {
                this.notifyPageReorder.invoke(Integer.valueOf(this.fromRank), Integer.valueOf(getToRank()));
            }
        }
    }

    public static /* synthetic */ void endPageReorder$default(PageReorder pageReorder, String str, boolean z2, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            z2 = false;
        }
        pageReorder.endPageReorder(str, z2);
    }

    private final int getDistanceBetweenCellLayoutStart() {
        return (int) (this.distanceBetweenCellLayout + this.originalWidth);
    }

    private final float getDragDiffX() {
        return ((Number) this.latestTouchPoint.f17966e).floatValue() - ((Number) this.dragStart.f17966e).floatValue();
    }

    private final float getDragDiffY() {
        return ((Number) this.latestTouchPoint.f17967h).floatValue() - ((Number) this.dragStart.f17967h).floatValue();
    }

    private final SpringAnimationBuilder getExpansionAnimationBuilder() {
        return (SpringAnimationBuilder) this.expansionAnimationBuilder$delegate.getValue();
    }

    private final int getPageMovementDiff(PagePosition pagePosition) {
        return getDistanceBetweenCellLayoutStart() * (pagePosition == PagePosition.LEFT ? -1 : 1) * (isRtl() ? -1 : 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final PagePosition getPagePosition(int i6) {
        FastRecyclerView fastRecyclerView = this.fastRecyclerView;
        if (fastRecyclerView != null) {
            return i6 == fastRecyclerView.getNextPage() ? PagePosition.LEFT : PagePosition.RIGHT;
        }
        gi.k.Z("fastRecyclerView");
        throw null;
    }

    private final int getPageRank(FastRecyclerView fastRecyclerView, View view) {
        int i6 = 0;
        for (Object obj : m.A0(k9.a.B(fastRecyclerView), new AnonymousClass1(fastRecyclerView))) {
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            if (gi.k.d(view, obj)) {
                return i6;
            }
            i6++;
        }
        return -1;
    }

    private final int getScrollDiffX() {
        return this.currentScroll - this.targetScroll;
    }

    private final SpringAnimationBuilder getShrinkAnimationBuilder() {
        return (SpringAnimationBuilder) this.shrinkAnimationBuilder$delegate.getValue();
    }

    private final float getTargetTranslationX() {
        return ((Number) this.originalTranslation.f17966e).floatValue() + getDragDiffX() + getScrollDiffX();
    }

    private final float getTargetTranslationY() {
        return ((Number) this.originalTranslation.f17967h).floatValue() + getDragDiffY();
    }

    private final int getToRank() {
        FastRecyclerView fastRecyclerView = this.fastRecyclerView;
        if (fastRecyclerView != null) {
            return getPageRank(fastRecyclerView, this.target);
        }
        gi.k.Z("fastRecyclerView");
        throw null;
    }

    private final f getTouchPoint(MotionEvent motionEvent) {
        return new f(Float.valueOf(motionEvent.getRawX()), Float.valueOf(motionEvent.getRawY()));
    }

    private final boolean isRtl() {
        return android.support.v4.media.e.i(this.context) == 1;
    }

    private final void movePage() {
        this.target.setTranslationX(getTargetTranslationX());
        this.target.setTranslationY(getTargetTranslationY());
    }

    public static /* synthetic */ n notifyStateChange$default(PageReorder pageReorder, HoneyState honeyState, boolean z2, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            z2 = false;
        }
        return pageReorder.notifyStateChange(honeyState, z2);
    }

    private final void reorderPageBy(int i6) {
        FastRecyclerView fastRecyclerView = this.fastRecyclerView;
        if (fastRecyclerView == null) {
            gi.k.Z("fastRecyclerView");
            throw null;
        }
        final int iIndexOfChild = fastRecyclerView.indexOfChild(this.target);
        final int i10 = iIndexOfChild + i6;
        if (!this.pageReorderingJob.isActive() && i10 >= 0) {
            FastRecyclerView fastRecyclerView2 = this.fastRecyclerView;
            if (fastRecyclerView2 == null) {
                gi.k.Z("fastRecyclerView");
                throw null;
            }
            if (fastRecyclerView2.getPageCount() - 1 == i10) {
                return;
            }
            FastRecyclerView fastRecyclerView3 = this.fastRecyclerView;
            if (fastRecyclerView3 == null) {
                gi.k.Z("fastRecyclerView");
                throw null;
            }
            if (((Boolean) fastRecyclerView3.isValidCellLayoutRank().invoke(Integer.valueOf(i10))).booleanValue() && !this.pageReorderingAnimation.isRunning()) {
                LogTagBuildersKt.info(this, "reorderPage To " + i10);
                FastRecyclerView fastRecyclerView4 = this.fastRecyclerView;
                if (fastRecyclerView4 == null) {
                    gi.k.Z("fastRecyclerView");
                    throw null;
                }
                float left = fastRecyclerView4.getChildAt(iIndexOfChild).getLeft() - fastRecyclerView4.getChildAt(i10).getLeft();
                FastRecyclerView fastRecyclerView5 = this.fastRecyclerView;
                if (fastRecyclerView5 == null) {
                    gi.k.Z("fastRecyclerView");
                    throw null;
                }
                final boolean z2 = !fastRecyclerView5.getFrViewModel().isPageCenterOnScreen(i10);
                final PagePosition pagePosition = getPagePosition(iIndexOfChild);
                FastRecyclerView fastRecyclerView6 = this.fastRecyclerView;
                if (fastRecyclerView6 == null) {
                    gi.k.Z("fastRecyclerView");
                    throw null;
                }
                if (fastRecyclerView6.getNextPage() != 0) {
                    FastRecyclerView fastRecyclerView7 = this.fastRecyclerView;
                    if (fastRecyclerView7 == null) {
                        gi.k.Z("fastRecyclerView");
                        throw null;
                    }
                    iIndexOfChild = fastRecyclerView7.isCandidatePage(i10) ? i10 : i10 + i6;
                }
                FastRecyclerView fastRecyclerView8 = this.fastRecyclerView;
                if (fastRecyclerView8 == null) {
                    gi.k.Z("fastRecyclerView");
                    throw null;
                }
                final int scrollForPage = fastRecyclerView8.getScrollForPage(iIndexOfChild);
                FastRecyclerView fastRecyclerView9 = this.fastRecyclerView;
                if (fastRecyclerView9 == null) {
                    gi.k.Z("fastRecyclerView");
                    throw null;
                }
                View childAt = fastRecyclerView9.getChildAt(i10);
                gi.k.l(childAt, "fastRecyclerView.getChildAt(targetIdx)");
                ObjectAnimator objectAnimatorCreatePageAnimationMoveTo = createPageAnimationMoveTo(childAt, left);
                objectAnimatorCreatePageAnimationMoveTo.setDuration(300L);
                objectAnimatorCreatePageAnimationMoveTo.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.ui.common.pagereorder.PageReorder$reorderPageBy$lambda$22$$inlined$doOnStart$1
                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationCancel(Animator animator) {
                        gi.k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        gi.k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationRepeat(Animator animator) {
                        gi.k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationStart(Animator animator) {
                        gi.k.m(animator, "animator");
                        LogTagBuildersKt.info(this.this$0, "doOnStart PageReorderingAnimation");
                        if (z2) {
                            FastRecyclerView fastRecyclerView10 = this.this$0.fastRecyclerView;
                            if (fastRecyclerView10 != null) {
                                fastRecyclerView10.snapToPage(iIndexOfChild);
                            } else {
                                gi.k.Z("fastRecyclerView");
                                throw null;
                            }
                        }
                    }
                });
                objectAnimatorCreatePageAnimationMoveTo.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.ui.common.pagereorder.PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1
                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationCancel(Animator animator) {
                        gi.k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        gi.k.m(animator, "animator");
                        LogTagBuildersKt.info(this.this$0, "doOnEnd PageReorderingAnimation");
                        PageReorder.PagePosition pagePosition2 = this.this$0.getPagePosition(i10);
                        if (!(pagePosition2 != pagePosition)) {
                            pagePosition2 = null;
                        }
                        if (pagePosition2 != null) {
                            this.this$0.updateDragInfo(pagePosition2);
                        }
                        FastRecyclerView fastRecyclerView10 = this.this$0.fastRecyclerView;
                        if (fastRecyclerView10 == null) {
                            gi.k.Z("fastRecyclerView");
                            throw null;
                        }
                        fastRecyclerView10.removeView(this.this$0.target);
                        if (z2) {
                            this.this$0.targetScroll = scrollForPage;
                        }
                        FastRecyclerView fastRecyclerView11 = this.this$0.fastRecyclerView;
                        if (fastRecyclerView11 != null) {
                            fastRecyclerView11.addView(this.this$0.target, i10);
                        } else {
                            gi.k.Z("fastRecyclerView");
                            throw null;
                        }
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationRepeat(Animator animator) {
                        gi.k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationStart(Animator animator) {
                        gi.k.m(animator, "animator");
                    }
                });
                objectAnimatorCreatePageAnimationMoveTo.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.ui.common.pagereorder.PageReorder$reorderPageBy$lambda$22$$inlined$doOnCancel$1
                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationCancel(Animator animator) {
                        gi.k.m(animator, "animator");
                        LogTagBuildersKt.info(this.this$0, "doOnCancel PageReorderingAnimation");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        gi.k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationRepeat(Animator animator) {
                        gi.k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationStart(Animator animator) {
                        gi.k.m(animator, "animator");
                    }
                });
                startReorderPageJob();
                this.pageReorderingAnimation = objectAnimatorCreatePageAnimationMoveTo;
            }
        }
    }

    private final void revertScaleAnimation(boolean z2) {
        LogTagBuildersKt.info(this, "revertScaleAnimation, " + ViewExtensionKt.getScale(this.target) + " -> " + this.originalScale);
        if (z2) {
            ViewExtensionKt.setScale(this.target, this.originalScale);
        } else {
            ViewExtensionKt.animateScale(this.target, this.originalScale).start();
        }
    }

    public static /* synthetic */ void revertScaleAnimation$default(PageReorder pageReorder, boolean z2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = false;
        }
        pageReorder.revertScaleAnimation(z2);
    }

    private final Job sendPageReorderAnimationEvent(boolean z2) {
        return BuildersKt__Builders_commonKt.launch$default(this.honeySpaceScope, null, null, new C02861(z2, null), 3, null);
    }

    private final void setPageThreshold(f fVar) {
        this.pageThreshold = fVar;
        LogTagBuildersKt.info(this, "updatePageThreshold = " + fVar.f17966e + " - " + fVar.f17967h);
    }

    private final void setTarget(View view) {
        this.target = view;
        this.originalWidth = view.getWidth() * this.cellLayoutScale;
        this.originalTranslation = new f(Float.valueOf(view.getTranslationX()), Float.valueOf(view.getTranslationY()));
        ViewParent parent = view.getParent();
        gi.k.k(parent, "null cannot be cast to non-null type com.honeyspace.ui.common.FastRecyclerView");
        FastRecyclerView fastRecyclerView = (FastRecyclerView) parent;
        this.distanceBetweenCellLayout = (int) (fastRecyclerView.getDistanceBetweenChildrenStart() - this.originalWidth);
        this.targetScroll = fastRecyclerView.getScrollX();
        this.currentScroll = fastRecyclerView.getScrollX();
        fastRecyclerView.setOnScrollChangeListener(new q(1, this));
        this.fastRecyclerView = fastRecyclerView;
        this.originalScale = fastRecyclerView.getChildScaleX();
        FastRecyclerView fastRecyclerView2 = this.fastRecyclerView;
        if (fastRecyclerView2 == null) {
            gi.k.Z("fastRecyclerView");
            throw null;
        }
        this.fromRank = getPageRank(fastRecyclerView2, view);
        int[] iArr = new int[2];
        view.getLocationOnScreen(iArr);
        Integer numValueOf = Integer.valueOf(iArr[0] - this.distanceBetweenCellLayout);
        int i6 = iArr[0];
        FastRecyclerView fastRecyclerView3 = this.fastRecyclerView;
        if (fastRecyclerView3 != null) {
            setPageThreshold(new f(numValueOf, Integer.valueOf(fastRecyclerView3.getDistanceBetweenChildrenStart() + i6)));
        } else {
            gi.k.Z("fastRecyclerView");
            throw null;
        }
    }

    private final void startDropAnimation(boolean z2) {
        LogTagBuildersKt.info(this, "startDropAnimation, " + this.latestTouchPoint + " -> " + this.dragStart);
        sendPageReorderAnimationEvent(false);
        if (z2) {
            this.target.setTranslationX(((Number) this.originalTranslation.f17966e).floatValue());
            this.target.setTranslationY(((Number) this.originalTranslation.f17967h).floatValue());
            this.target.setVisibility(0);
        } else {
            float targetTranslationX = getTargetTranslationX() - ((Number) this.originalTranslation.f17966e).floatValue();
            float targetTranslationY = getTargetTranslationY() - ((Number) this.originalTranslation.f17967h).floatValue();
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(1.0f, 0.0f);
            valueAnimatorOfFloat.addUpdateListener(new a(valueAnimatorOfFloat, this, targetTranslationX, targetTranslationY));
            valueAnimatorOfFloat.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startDropAnimation$lambda$38$lambda$37(ValueAnimator valueAnimator, PageReorder pageReorder, float f10, float f11, ValueAnimator valueAnimator2) {
        gi.k.m(pageReorder, "this$0");
        Object animatedValue = valueAnimator.getAnimatedValue();
        gi.k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        float fFloatValue = ((Float) animatedValue).floatValue();
        pageReorder.target.setTranslationX((f10 * fFloatValue) + ((Number) pageReorder.originalTranslation.f17966e).floatValue());
        pageReorder.target.setTranslationY((f11 * fFloatValue) + ((Number) pageReorder.originalTranslation.f17967h).floatValue());
    }

    private final Job startReorderPageJob() {
        Job jobLaunch$default = BuildersKt__Builders_commonKt.launch$default(this.honeySpaceScope, null, null, new C02871(null), 3, null);
        this.pageReorderingJob = jobLaunch$default;
        return jobLaunch$default;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startReordering() {
        LogTagBuildersKt.info(this, "startReordering, dragStart = " + this.latestTouchPoint + ", target = " + this.target);
        this.isStartedPageReordering = true;
        this.dragStart = this.latestTouchPoint;
        VibratorUtil.performHapticFeedback$default(this.vibratorUtil, this.target, 0, 2, null);
        sendPageReorderAnimationEvent(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startSpringAnimation() {
        AnimatorSet animatorSet = new AnimatorSet();
        SpringAnimationBuilder shrinkAnimationBuilder = getShrinkAnimationBuilder();
        shrinkAnimationBuilder.setStartValue(this.originalScale);
        shrinkAnimationBuilder.setEndValue(this.originalScale * 0.96f);
        SpringAnimationBuilder expansionAnimationBuilder = getExpansionAnimationBuilder();
        expansionAnimationBuilder.setStartValue(this.originalScale * 0.96f);
        expansionAnimationBuilder.setEndValue(this.originalScale * EXPANSION_ANIM_FACTOR);
        ValueAnimator valueAnimatorBuild = expansionAnimationBuilder.build(this.target, this.SCALE_PROPERTY);
        valueAnimatorBuild.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.ui.common.pagereorder.PageReorder$startSpringAnimation$lambda$14$lambda$10$$inlined$doOnStart$1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                gi.k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                gi.k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
                gi.k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                gi.k.m(animator, "animator");
                this.this$0.startReordering();
            }
        });
        animatorSet.playSequentially(shrinkAnimationBuilder.build(this.target, this.SCALE_PROPERTY), valueAnimatorBuild);
        animatorSet.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.ui.common.pagereorder.PageReorder$startSpringAnimation$lambda$14$$inlined$doOnStart$1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                gi.k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                gi.k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
                gi.k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                gi.k.m(animator, "animator");
                LogTagBuildersKt.info(this.this$0, "doOnStart SpringAnimation");
            }
        });
        animatorSet.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.ui.common.pagereorder.PageReorder$startSpringAnimation$lambda$14$$inlined$doOnEnd$1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                gi.k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                gi.k.m(animator, "animator");
                LogTagBuildersKt.info(this.this$0, "doOnEnd SpringAnimation");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
                gi.k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                gi.k.m(animator, "animator");
            }
        });
        animatorSet.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.ui.common.pagereorder.PageReorder$startSpringAnimation$lambda$14$$inlined$doOnCancel$1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                gi.k.m(animator, "animator");
                LogTagBuildersKt.info(this.this$0, "doOnCancel SpringAnimation");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                gi.k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
                gi.k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                gi.k.m(animator, "animator");
            }
        });
        animatorSet.start();
        this.springAnimation = animatorSet;
    }

    private final Job startSpringAnimationJob() {
        Job jobLaunch$default = BuildersKt__Builders_commonKt.launch$default(this.honeySpaceScope, null, null, new C02881(null), 3, null);
        this.springAnimationJob = jobLaunch$default;
        return jobLaunch$default;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateDragInfo(PagePosition pagePosition) {
        int pageMovementDiff = getPageMovementDiff(pagePosition);
        f fVar = this.dragStart;
        this.dragStart = new f(Float.valueOf(((Number) fVar.f17966e).floatValue() + pageMovementDiff), fVar.f17967h);
        f fVar2 = this.pageThreshold;
        setPageThreshold(new f(Integer.valueOf(((Number) fVar2.f17966e).intValue() + pageMovementDiff), Integer.valueOf(((Number) fVar2.f17967h).intValue() + pageMovementDiff)));
        movePage();
    }

    public final Context getContext() {
        return this.context;
    }

    public final int getFromRank() {
        return this.fromRank;
    }

    public final e getNotifyPageReorder() {
        return this.notifyPageReorder;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void handleTouchEvent(MotionEvent motionEvent) {
        gi.k.m(motionEvent, "event");
        this.latestTouchPoint = getTouchPoint(motionEvent);
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 1) {
            ObjectAnimator objectAnimator = this.pageReorderingAnimation;
            if (!objectAnimator.isRunning()) {
                objectAnimator = null;
            }
            if (objectAnimator != null) {
                objectAnimator.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.ui.common.pagereorder.PageReorder$handleTouchEvent$$inlined$doOnEnd$1
                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationCancel(Animator animator) {
                        gi.k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        gi.k.m(animator, "animator");
                        PageReorder.endPageReorder$default(this.this$0, "touch up", false, 2, null);
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationRepeat(Animator animator) {
                        gi.k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationStart(Animator animator) {
                        gi.k.m(animator, "animator");
                    }
                });
                return;
            } else {
                endPageReorder$default(this, "touch up", false, 2, null);
                return;
            }
        }
        if (actionMasked != 2) {
            if (actionMasked == 5) {
                if (isStartedSpringAnimation()) {
                    return;
                }
                endPageReorder$default(this, "ACTION_POINTER_DOWN", false, 2, null);
                return;
            } else {
                LogTagBuildersKt.info(this, "else touchEvent? " + motionEvent.getActionMasked());
                return;
            }
        }
        if (!this.isStartedPageReordering) {
            float fAbs = Math.abs(((Number) this.touchDown.f17966e).floatValue() - motionEvent.getRawX());
            float fAbs2 = Math.abs(((Number) this.touchDown.f17967h).floatValue() - motionEvent.getRawY());
            float scaledTouchSlop = ViewConfiguration.get(this.context).getScaledTouchSlop();
            if (fAbs > scaledTouchSlop || fAbs2 > scaledTouchSlop) {
                endPageReorder$default(this, "out of slop", false, 2, null);
                return;
            }
            return;
        }
        movePage();
        if (motionEvent.getRawX() < ((Number) this.pageThreshold.f17966e).intValue()) {
            reorderPageBy(isRtl() ? 1 : -1);
        } else if (motionEvent.getRawX() > ((Number) this.pageThreshold.f17967h).intValue()) {
            reorderPageBy(isRtl() ? -1 : 1);
        } else {
            cancelPageReorderingJob();
        }
    }

    public final boolean isActiveTouchEvent() {
        if (this.springAnimationJob.isActive()) {
            return true;
        }
        AnimatorSet animatorSet = this.springAnimation;
        return (animatorSet != null && animatorSet.isRunning()) || this.isStartedPageReordering;
    }

    public final boolean isStartedPageReordering() {
        return this.isStartedPageReordering;
    }

    public final boolean isStartedSpringAnimation() {
        Job job = this.springAnimationJob;
        return job.isCompleted() && !job.isCancelled();
    }

    public final n notifyStateChange(HoneyState honeyState, boolean z2) {
        gi.k.m(honeyState, "honeyState");
        if (!(!gi.k.d(honeyState, HomeScreen.Edit.INSTANCE) || z2)) {
            honeyState = null;
        }
        if (honeyState == null) {
            return null;
        }
        LogTagBuildersKt.info(this, "notifyStateChange, screenChanged? " + z2 + ", changeState? " + honeyState);
        endPageReorder("state or screen changed", true);
        return n.f17980a;
    }

    public final void setNotifyPageReorder(e eVar) {
        gi.k.m(eVar, "<set-?>");
        this.notifyPageReorder = eVar;
    }

    public final void setupReorderingPage(View view, MotionEvent motionEvent) {
        gi.k.m(view, "view");
        gi.k.m(motionEvent, "event");
        LogTagBuildersKt.info(this, "setupReorderingPage");
        setTarget(view);
        this.touchDown = getTouchPoint(motionEvent);
        startSpringAnimationJob();
    }

    public final void updateCellLayoutScale(float f10) {
        this.cellLayoutScale = f10;
    }
}
