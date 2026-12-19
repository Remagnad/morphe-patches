package com.honeyspace.ui.common.gesture;

import android.view.MotionEvent;
import androidx.fragment.app.y;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@Singleton
public final class GestureTouchEventTrackerImpl implements GestureTouchEventTracker, LogTag {
    public static final Companion Companion = new Companion(null);
    public static final int TYPE_HOME = 0;
    public static final int TYPE_RECENTS = 1;
    private final CoroutineDispatcher dispatcher;
    private final MutableSharedFlow<MotionEvent> eventForGestureArea;
    private final MutableSharedFlow<MotionEvent> eventForHome;
    private final SharedFlow<MotionEvent> eventForHomeInGestureTransition;
    private final MutableSharedFlow<MotionEvent> eventForRecent;
    private final SharedFlow<MotionEvent> eventForRecentInGestureArea;
    private final SharedFlow<MotionEvent> eventForRecentInGestureTransition;
    private final CoroutineScope scope;
    private final String tag;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.gesture.GestureTouchEventTrackerImpl$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.gesture.GestureTouchEventTrackerImpl$1", f = "GestureTouchEventTrackerImpl.kt", i = {}, l = {32}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return GestureTouchEventTrackerImpl.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                SharedFlow<MotionEvent> eventForHomeInGestureTransition = GestureTouchEventTrackerImpl.this.getEventForHomeInGestureTransition();
                final GestureTouchEventTrackerImpl gestureTouchEventTrackerImpl = GestureTouchEventTrackerImpl.this;
                FlowCollector<? super MotionEvent> flowCollector = new FlowCollector() { // from class: com.honeyspace.ui.common.gesture.GestureTouchEventTrackerImpl.1.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((MotionEvent) obj2, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(MotionEvent motionEvent, Continuation<? super n> continuation) {
                        gestureTouchEventTrackerImpl.motionHandle(0, motionEvent);
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (eventForHomeInGestureTransition.collect(flowCollector, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.gesture.GestureTouchEventTrackerImpl$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.gesture.GestureTouchEventTrackerImpl$2", f = "GestureTouchEventTrackerImpl.kt", i = {}, l = {37}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return GestureTouchEventTrackerImpl.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                SharedFlow<MotionEvent> eventForRecentInGestureTransition = GestureTouchEventTrackerImpl.this.getEventForRecentInGestureTransition();
                final GestureTouchEventTrackerImpl gestureTouchEventTrackerImpl = GestureTouchEventTrackerImpl.this;
                FlowCollector<? super MotionEvent> flowCollector = new FlowCollector() { // from class: com.honeyspace.ui.common.gesture.GestureTouchEventTrackerImpl.2.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((MotionEvent) obj2, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(MotionEvent motionEvent, Continuation<? super n> continuation) {
                        gestureTouchEventTrackerImpl.motionHandle(1, motionEvent);
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (eventForRecentInGestureTransition.collect(flowCollector, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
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

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    @Inject
    public GestureTouchEventTrackerImpl(CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "dispatcher");
        this.scope = coroutineScope;
        this.dispatcher = coroutineDispatcher;
        this.tag = "GestureTouchEventTrackerImpl";
        MutableSharedFlow<MotionEvent> mutableSharedFlowMutableSharedFlow$default = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.eventForHome = mutableSharedFlowMutableSharedFlow$default;
        MutableSharedFlow<MotionEvent> mutableSharedFlowMutableSharedFlow$default2 = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.eventForRecent = mutableSharedFlowMutableSharedFlow$default2;
        MutableSharedFlow<MotionEvent> mutableSharedFlowMutableSharedFlow$default3 = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.eventForGestureArea = mutableSharedFlowMutableSharedFlow$default3;
        this.eventForHomeInGestureTransition = FlowKt.asSharedFlow(mutableSharedFlowMutableSharedFlow$default);
        this.eventForRecentInGestureTransition = FlowKt.asSharedFlow(mutableSharedFlowMutableSharedFlow$default2);
        this.eventForRecentInGestureArea = FlowKt.asSharedFlow(mutableSharedFlowMutableSharedFlow$default3);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new AnonymousClass1(null), 2, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new AnonymousClass2(null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void motionHandle(int i6, MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            LogTagBuildersKt.info(this, "sendToInputProxy[" + i6 + "]: down - " + motionEvent.getDownTime());
            return;
        }
        if (actionMasked == 1 || actionMasked == 3) {
            LogTagBuildersKt.info(this, "sendToInputProxy[" + i6 + "]: up, cancel - " + motionEvent.getDownTime());
        }
    }

    public final MutableSharedFlow<MotionEvent> getEventForGestureArea() {
        return this.eventForGestureArea;
    }

    public final MutableSharedFlow<MotionEvent> getEventForHome() {
        return this.eventForHome;
    }

    public final MutableSharedFlow<MotionEvent> getEventForRecent() {
        return this.eventForRecent;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.ui.common.gesture.GestureTouchEventTracker
    public SharedFlow<MotionEvent> getEventForHomeInGestureTransition() {
        return this.eventForHomeInGestureTransition;
    }

    @Override // com.honeyspace.ui.common.gesture.GestureTouchEventTracker
    public SharedFlow<MotionEvent> getEventForRecentInGestureArea() {
        return this.eventForRecentInGestureArea;
    }

    @Override // com.honeyspace.ui.common.gesture.GestureTouchEventTracker
    public SharedFlow<MotionEvent> getEventForRecentInGestureTransition() {
        return this.eventForRecentInGestureTransition;
    }
}
