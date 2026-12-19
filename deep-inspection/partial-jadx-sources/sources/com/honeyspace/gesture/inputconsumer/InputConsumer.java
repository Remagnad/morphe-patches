package com.honeyspace.gesture.inputconsumer;

import android.view.MotionEvent;
import bn.o;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.gesture.entity.ActionEvent;
import com.honeyspace.gesture.entity.SettledEvent;
import com.honeyspace.gesture.motiondetector.GestureMotionEvent;
import com.honeyspace.gesture.region.RegionManager;
import com.honeyspace.gesture.session.ActionListener;
import com.honeyspace.gesture.session.SettledListener;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.m;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public abstract class InputConsumer implements LogTag {
    static final /* synthetic */ o[] $$delegatedProperties;
    public static final Companion Companion;
    private static final InputConsumer NO_OP;
    private final xm.d activated$delegate;
    private final List<um.c> activatedCallbacks;
    private boolean cancelByActivated;
    private boolean delegateActivated;
    private boolean outFromGestureRegion;
    private boolean useKeyInject;
    private ActionListener action = new ActionListener() { // from class: com.honeyspace.gesture.inputconsumer.b
        @Override // com.honeyspace.gesture.session.ActionListener
        public final void onActionEvent(ActionEvent actionEvent) {
            k.m(actionEvent, "it");
        }
    };
    private SettledListener settledAction = new SettledListener() { // from class: com.honeyspace.gesture.inputconsumer.c
        @Override // com.honeyspace.gesture.session.SettledListener
        public final void onSettledEvent(SettledEvent settledEvent) {
            k.m(settledEvent, "it");
        }
    };
    private final mm.d inputConsumerScope$delegate = k.G(new InputConsumer$inputConsumerScope$2(this));
    private final List<OnFinishListener> finishedCallbacks = new ArrayList();

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final InputConsumer getNO_OP() {
            return InputConsumer.NO_OP;
        }
    }

    public interface OnFinishListener {
        void onFinished(InputConsumer inputConsumer);
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.InputConsumer$motionEvent$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.inputconsumer.InputConsumer$motionEvent$1", f = "InputConsumer.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return InputConsumer.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            List list = InputConsumer.this.finishedCallbacks;
            InputConsumer inputConsumer = InputConsumer.this;
            Iterator it = list.iterator();
            while (it.hasNext()) {
                ((OnFinishListener) it.next()).onFinished(inputConsumer);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    static {
        m mVar = new m(InputConsumer.class, "activated", "getActivated()Z");
        a0.f16605a.getClass();
        $$delegatedProperties = new o[]{mVar};
        Companion = new Companion(null);
        NO_OP = new InputConsumer() { // from class: com.honeyspace.gesture.inputconsumer.InputConsumer$Companion$NO_OP$1
            private final String name = "NO_OP";

            @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
            public String getName() {
                return this.name;
            }
        };
    }

    public InputConsumer() {
        final Boolean bool = Boolean.FALSE;
        this.activated$delegate = new xm.b(bool) { // from class: com.honeyspace.gesture.inputconsumer.InputConsumer$special$$inlined$observable$1
            @Override // xm.b
            public void afterChange(o oVar, Boolean bool2, Boolean bool3) {
                k.m(oVar, "property");
                boolean zBooleanValue = bool3.booleanValue();
                boolean zBooleanValue2 = bool2.booleanValue();
                if (!zBooleanValue || zBooleanValue2 == zBooleanValue) {
                    return;
                }
                Iterator it = this.activatedCallbacks.iterator();
                while (it.hasNext()) {
                    ((um.c) it.next()).invoke(this);
                }
                this.activatedCallbacks.clear();
            }
        };
        this.activatedCallbacks = new ArrayList();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void repeatOnFinish(um.c cVar) {
        this.finishedCallbacks.add(new InputConsumer$sam$com_honeyspace_gesture_inputconsumer_InputConsumer_OnFinishListener$0(cVar));
    }

    public void allowInterceptByParent() {
    }

    public void finishTaskMoveAnimation() {
    }

    public final ActionListener getAction() {
        return this.action;
    }

    public final boolean getActivated() {
        return ((Boolean) this.activated$delegate.getValue(this, $$delegatedProperties[0])).booleanValue();
    }

    public final boolean getCancelByActivated() {
        return this.cancelByActivated;
    }

    public final boolean getDelegateActivated() {
        return this.delegateActivated;
    }

    public final CoroutineScope getInputConsumerScope() {
        return (CoroutineScope) this.inputConsumerScope$delegate.getValue();
    }

    public abstract String getName();

    public final SettledListener getSettledAction() {
        return this.settledAction;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return getName();
    }

    public final boolean getUseKeyInject() {
        return this.useKeyInject;
    }

    public final boolean isNoGestureRegion(MotionEvent motionEvent, RegionManager.RegionType regionType, RegionManager regionManager) {
        k.m(motionEvent, "event");
        k.m(regionType, "regionType");
        k.m(regionManager, "regionManager");
        try {
            return this.outFromGestureRegion && regionManager.getRegionType(motionEvent.getX(), motionEvent.getY()) == regionType;
        } catch (NoSuchElementException unused) {
            this.outFromGestureRegion = true;
            return false;
        }
    }

    public final void launchOnActivate(um.c cVar) {
        k.m(cVar, "action");
        this.activatedCallbacks.add(cVar);
    }

    public final void motionEvent(MotionEvent motionEvent) {
        k.m(motionEvent, "event");
        onMotionEvent(motionEvent);
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 1 || actionMasked == 3) {
            this.activatedCallbacks.clear();
            BuildersKt__Builders_commonKt.launch$default(getInputConsumerScope(), null, null, new AnonymousClass1(null), 3, null);
        }
    }

    public void onConsumerAboutToBeSwitched() {
    }

    public void onGestureMotionEvent(GestureMotionEvent gestureMotionEvent) {
        k.m(gestureMotionEvent, "event");
    }

    public void onMotionEvent(MotionEvent motionEvent) {
        k.m(motionEvent, "event");
    }

    public final void setAction(ActionListener actionListener) {
        k.m(actionListener, "<set-?>");
        this.action = actionListener;
    }

    public final void setActivated(boolean z2) {
        this.activated$delegate.setValue(this, $$delegatedProperties[0], Boolean.valueOf(z2));
    }

    public final void setCancelByActivated(boolean z2) {
        this.cancelByActivated = z2;
    }

    public final void setDelegateActivated(boolean z2) {
        this.delegateActivated = z2;
    }

    public final void setSettledAction(SettledListener settledListener) {
        k.m(settledListener, "<set-?>");
        this.settledAction = settledListener;
    }

    public final void setUseKeyInject(boolean z2) {
        this.useKeyInject = z2;
    }
}
