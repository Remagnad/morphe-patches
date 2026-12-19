package com.honeyspace.gesture.session;

import android.content.Context;
import android.view.MotionEvent;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.common.utils.UserUnlockSource;
import com.honeyspace.gesture.entity.DeviceState;
import com.honeyspace.gesture.inputconsumer.InputConsumer;
import com.honeyspace.gesture.inputproxy.InputMonitorProxy;
import com.honeyspace.gesture.motiondetector.GestureMotionDetector;
import com.honeyspace.gesture.motiondetector.GestureMotionEvent;
import com.honeyspace.gesture.region.RegionPosition;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.NaviMode;
import dagger.hilt.EntryPoints;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;
import nm.m;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class InputSession extends Session {
    public static final Companion Companion = new Companion(null);
    private static final InputConsumer NOT_SET = new InputConsumer() { // from class: com.honeyspace.gesture.session.InputSession$Companion$NOT_SET$1
        private final String name = "NOT_SET";

        @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
        public String getName() {
            return this.name;
        }
    };
    private InputConsumer activatedConsumer;
    private final Context context;
    private final DeviceState deviceState;
    private List<InputConsumer> eventReceivingConsumers;
    private final MutableSharedFlow<String> gestureCancelEvent;
    private final GestureMotionDetector gestureMotionDetector;
    private int gestureType;
    private final boolean hasValidInputConsumer;
    private final List<InputConsumer> inputConsumers;
    private final InputMonitorProxy inputMonitor;
    private final boolean isOverviewDisabled;
    private final ActionListener listener;
    private boolean needToFilterChildConsumer;
    private boolean needToGestureCancel;
    private final RegionPosition regionPosition;
    private final CoroutineScope scope;
    private final SettledListener settledListener;
    private final String tag;
    private final UserUnlockSource userUnlockSource;

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.InputSession$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements c {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(1);
        }

        @Override // um.c
        public final CharSequence invoke(InputConsumer inputConsumer) {
            gi.k.m(inputConsumer, "it");
            return inputConsumer.getName();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.InputSession$4, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.session.InputSession$4", f = "InputSession.kt", i = {}, l = {109}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass4 extends SuspendLambda implements e {
        int label;

        public AnonymousClass4(Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return InputSession.this.new AnonymousClass4(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow mutableSharedFlow = InputSession.this.gestureCancelEvent;
                this.label = 1;
                obj = FlowKt.first(mutableSharedFlow, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            InputSession inputSession = InputSession.this;
            LogTagBuildersKt.info(inputSession, "needToGestureCancel: " + ((String) obj));
            inputSession.needToGestureCancel = true;
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.InputSession$5, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.session.InputSession$5", f = "InputSession.kt", i = {}, l = {222, 117, 118}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass5 extends SuspendLambda implements e {
        int label;

        public AnonymousClass5(Continuation<? super AnonymousClass5> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return InputSession.this.new AnonymousClass5(continuation);
        }

        /* JADX WARN: Code duplicated, block: B:22:0x006a A[RETURN] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            MutableSharedFlow mutableSharedFlow;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 == 1) {
                    uh.a.l0(obj);
                } else if (i6 == 2) {
                    uh.a.l0(obj);
                    mutableSharedFlow = InputSession.this.gestureCancelEvent;
                    this.label = 3;
                    if (mutableSharedFlow.emit("TaskbarLongClickEvent", this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i6 != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
                return n.f17980a;
            }
            uh.a.l0(obj);
            StateFlow<Boolean> userUnlocked = InputSession.this.userUnlockSource.getUserUnlocked();
            InputSession$5$invokeSuspend$$inlined$awaitUserUnlocked$1 inputSession$5$invokeSuspend$$inlined$awaitUserUnlocked$1 = new InputSession$5$invokeSuspend$$inlined$awaitUserUnlocked$1(null);
            this.label = 1;
            if (FlowKt.first(userUnlocked, inputSession$5$invokeSuspend$$inlined$awaitUserUnlocked$1, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            MutableSharedFlow event = HoneySharedDataKt.getEvent(InputSession.this.getHoneySpaceManager().getHoneySharedData(), "TaskbarLongClickEvent");
            if (event != null) {
                this.label = 2;
                if (FlowKt.first(event, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            mutableSharedFlow = InputSession.this.gestureCancelEvent;
            this.label = 3;
            if (mutableSharedFlow.emit("TaskbarLongClickEvent", this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass5) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.InputSession$6, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.session.InputSession$6", f = "InputSession.kt", i = {}, l = {222, 124, 125}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass6 extends SuspendLambda implements e {
        int label;

        public AnonymousClass6(Continuation<? super AnonymousClass6> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return InputSession.this.new AnonymousClass6(continuation);
        }

        /* JADX WARN: Code duplicated, block: B:22:0x006a A[RETURN] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            MutableSharedFlow mutableSharedFlow;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 == 1) {
                    uh.a.l0(obj);
                } else if (i6 == 2) {
                    uh.a.l0(obj);
                    mutableSharedFlow = InputSession.this.gestureCancelEvent;
                    this.label = 3;
                    if (mutableSharedFlow.emit("OpenQuickOption", this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i6 != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
                return n.f17980a;
            }
            uh.a.l0(obj);
            StateFlow<Boolean> userUnlocked = InputSession.this.userUnlockSource.getUserUnlocked();
            InputSession$6$invokeSuspend$$inlined$awaitUserUnlocked$1 inputSession$6$invokeSuspend$$inlined$awaitUserUnlocked$1 = new InputSession$6$invokeSuspend$$inlined$awaitUserUnlocked$1(null);
            this.label = 1;
            if (FlowKt.first(userUnlocked, inputSession$6$invokeSuspend$$inlined$awaitUserUnlocked$1, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            MutableSharedFlow event = HoneySharedDataKt.getEvent(InputSession.this.getHoneySpaceManager().getHoneySharedData(), "OpenQuickOption");
            if (event != null) {
                this.label = 2;
                if (FlowKt.first(event, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            mutableSharedFlow = InputSession.this.gestureCancelEvent;
            this.label = 3;
            if (mutableSharedFlow.emit("OpenQuickOption", this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass6) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.InputSession$dump$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02101 extends k implements c {
        public static final C02101 INSTANCE = new C02101();

        public C02101() {
            super(1);
        }

        @Override // um.c
        public final CharSequence invoke(InputConsumer inputConsumer) {
            gi.k.m(inputConsumer, "it");
            return inputConsumer.getName();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.InputSession$dump$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements c {
        public static final AnonymousClass2 INSTANCE = new AnonymousClass2();

        public AnonymousClass2() {
            super(1);
        }

        @Override // um.c
        public final CharSequence invoke(InputConsumer inputConsumer) {
            gi.k.m(inputConsumer, "it");
            return inputConsumer.getName();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Inject
    public InputSession(CoroutineScope coroutineScope, Context context, InputMonitorProxy inputMonitorProxy, List<? extends InputConsumer> list, ActionListener actionListener, RegionPosition regionPosition, DeviceState deviceState, int i6, boolean z2, SettledListener settledListener, UserUnlockSource userUnlockSource, boolean z3) {
        gi.k.m(coroutineScope, "scope");
        gi.k.m(context, "context");
        gi.k.m(inputMonitorProxy, "inputMonitor");
        gi.k.m(list, "inputConsumers");
        gi.k.m(actionListener, "listener");
        gi.k.m(regionPosition, "regionPosition");
        gi.k.m(deviceState, "deviceState");
        gi.k.m(settledListener, "settledListener");
        gi.k.m(userUnlockSource, "userUnlockSource");
        this.scope = coroutineScope;
        this.context = context;
        this.inputMonitor = inputMonitorProxy;
        this.inputConsumers = list;
        this.listener = actionListener;
        this.regionPosition = regionPosition;
        this.deviceState = deviceState;
        this.settledListener = settledListener;
        this.userUnlockSource = userUnlockSource;
        this.isOverviewDisabled = z3;
        this.tag = "InputSession";
        this.eventReceivingConsumers = new ArrayList();
        this.gestureMotionDetector = new GestureMotionDetector(context, regionPosition, 0, new InputSession$gestureMotionDetector$1(this), z2);
        boolean z9 = true;
        this.gestureType = 1;
        this.gestureCancelEvent = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        LogTagBuildersKt.info(this, "inputConsumers = ".concat(m.M0(list, "|", null, null, AnonymousClass1.INSTANCE, 30)));
        for (InputConsumer inputConsumer : list) {
            inputConsumer.setAction(this.listener);
            inputConsumer.setSettledAction(this.settledListener);
            inputConsumer.launchOnActivate(new InputSession$2$1(this));
        }
        List<InputConsumer> list2 = this.inputConsumers;
        if ((list2 instanceof Collection) && list2.isEmpty()) {
            z9 = false;
        } else {
            Iterator<T> it = list2.iterator();
            while (it.hasNext()) {
                if (!gi.k.d((InputConsumer) it.next(), InputConsumer.Companion.getNO_OP())) {
                }
            }
            z9 = false;
        }
        this.hasValidInputConsumer = z9;
        this.eventReceivingConsumers.addAll(this.inputConsumers);
        BuildersKt__Builders_commonKt.launch$default(getSessionScope(), null, null, new AnonymousClass4(null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(getSessionScope(), null, null, new AnonymousClass5(null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(getSessionScope(), null, null, new AnonymousClass6(null), 3, null);
        this.activatedConsumer = NOT_SET;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final HoneySpaceManager getHoneySpaceManager() {
        return HoneySpaceUtility.DefaultImpls.getHoneySpaceManager$default(((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.context), SingletonEntryPoint.class)).getHoneySpaceUtility(), 0, 1, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean needPilferPointers(InputConsumer inputConsumer) {
        return ((this.deviceState.getNaviMode() == NaviMode.S_GESTURE || this.isOverviewDisabled) && gi.k.d(inputConsumer.getName(), "SpayInputConsumer")) ? false : true;
    }

    @Override // com.honeyspace.gesture.session.Session
    public void dump(PrintWriter printWriter) {
        gi.k.m(printWriter, "pw");
        printWriter.println("InputSession[" + getId() + "]:");
        printWriter.println("  time: " + asDateString(getOpenedTime()) + " ~ " + asDateString(getClosedTime()));
        printWriter.println("  inputConsumers=".concat(m.M0(this.inputConsumers, null, null, null, C02101.INSTANCE, 31)));
        printWriter.println("  eventReceivingConsumers=".concat(m.M0(this.eventReceivingConsumers, null, null, null, AnonymousClass2.INSTANCE, 31)));
        printWriter.println("  activatedConsumer=" + this.activatedConsumer.getName());
        printWriter.println("  needToFilterChildConsumer=" + this.needToFilterChildConsumer);
    }

    public final Context getContext() {
        return this.context;
    }

    public final DeviceState getDeviceState() {
        return this.deviceState;
    }

    public final int getGestureType() {
        return this.gestureType;
    }

    public final boolean getHasValidInputConsumer() {
        return this.hasValidInputConsumer;
    }

    public final ActionListener getListener() {
        return this.listener;
    }

    public final RegionPosition getRegionPosition() {
        return this.regionPosition;
    }

    public final CoroutineScope getScope() {
        return this.scope;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.gesture.session.Session
    public void onClose() {
        super.onClose();
    }

    public final void onGestureMotionEvent(GestureMotionEvent gestureMotionEvent) {
        gi.k.m(gestureMotionEvent, "event");
        Iterator<T> it = this.eventReceivingConsumers.iterator();
        while (it.hasNext()) {
            ((InputConsumer) it.next()).onGestureMotionEvent(gestureMotionEvent);
        }
    }

    public final void onMotionEvent(int i6, MotionEvent motionEvent) {
        gi.k.m(motionEvent, "event");
        if (!getOpened() || getClosed()) {
            return;
        }
        if (this.needToFilterChildConsumer) {
            mm.f fVarSplitBy = InputSessionKt.splitBy(this.eventReceivingConsumers, this.activatedConsumer);
            List list = (List) fVarSplitBy.f17966e;
            List<InputConsumer> list2 = (List) fVarSplitBy.f17967h;
            Iterator it = list.iterator();
            while (it.hasNext()) {
                ((InputConsumer) it.next()).setDelegateActivated(true);
            }
            MotionEvent motionEventObtainCancel = InputSessionKt.obtainCancel(motionEvent);
            for (InputConsumer inputConsumer : list2) {
                inputConsumer.motionEvent(motionEventObtainCancel);
                this.eventReceivingConsumers.remove(inputConsumer);
            }
            motionEventObtainCancel.recycle();
            this.needToFilterChildConsumer = false;
        }
        if (motionEvent.getActionMasked() == 0) {
            this.gestureType = i6;
        }
        if (!this.needToGestureCancel) {
            if (this.hasValidInputConsumer) {
                this.gestureMotionDetector.onTouchEvent(motionEvent);
            }
            Iterator<T> it2 = this.eventReceivingConsumers.iterator();
            while (it2.hasNext()) {
                ((InputConsumer) it2.next()).motionEvent(motionEvent);
            }
            return;
        }
        MotionEvent motionEventObtainCancel2 = InputSessionKt.obtainCancel(motionEvent);
        if (this.hasValidInputConsumer) {
            this.gestureMotionDetector.onTouchEvent(motionEventObtainCancel2);
        }
        Iterator<T> it3 = this.eventReceivingConsumers.iterator();
        while (it3.hasNext()) {
            ((InputConsumer) it3.next()).motionEvent(motionEventObtainCancel2);
        }
        motionEventObtainCancel2.recycle();
        this.needToGestureCancel = false;
        close();
    }

    public final void setGestureType(int i6) {
        this.gestureType = i6;
    }
}
