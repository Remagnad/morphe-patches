package com.honeyspace.gesture;

import android.content.Context;
import android.os.Bundle;
import com.android.systemui.shared.launcher.AssistUtilsCompat;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.android.wm.shell.splitscreen.d;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.entity.SettledEvent;
import com.honeyspace.gesture.keyinject.KeyInjector;
import com.honeyspace.gesture.session.SettledListener;
import com.honeyspace.gesture.utils.Vibrator;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class SettledEventImpl implements SettledListener, LogTag {
    public static final Companion Companion = new Companion(null);
    private static final String OPA_BUNDLE_TRIGGER = "triggered_by";
    private static final int OPA_BUNDLE_TRIGGER_DIAG_SWIPE_GESTURE = 83;
    private final Context context;
    private final KeyInjector keyInjector;
    private final CoroutineScope scope;
    private final d splitScreen;
    private final SystemUiProxy systemUiProxy;
    private final String tag;
    private final Vibrator vibrator;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.SettledEventImpl$closeSystemWindow$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.SettledEventImpl$closeSystemWindow$1", f = "SettledEventImpl.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ String $reason;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(String str, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$reason = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$reason, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            ActivityManagerWrapper.getInstance().closeSystemWindows(this.$reason);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public SettledEventImpl(CoroutineScope coroutineScope, @ApplicationContext Context context, KeyInjector keyInjector, SystemUiProxy systemUiProxy, Vibrator vibrator, d dVar) {
        k.m(coroutineScope, "scope");
        k.m(context, "context");
        k.m(keyInjector, "keyInjector");
        k.m(systemUiProxy, "systemUiProxy");
        k.m(vibrator, "vibrator");
        k.m(dVar, "splitScreen");
        this.scope = coroutineScope;
        this.context = context;
        this.keyInjector = keyInjector;
        this.systemUiProxy = systemUiProxy;
        this.vibrator = vibrator;
        this.splitScreen = dVar;
        this.tag = "SettledEventImpl";
    }

    private final void closeSystemWindow(String str) {
        LogTagBuildersKt.info(this, "closeSystemWindow, " + str);
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new AnonymousClass1(str, null), 3, null);
    }

    private final void injectKey(int i6, int i10) {
        LogTagBuildersKt.info(this, "injectKey = " + i6);
        this.keyInjector.injectKey(i6, ActivityManagerWrapper.getInstance().getCurrentUserId(), i10);
    }

    private final void notifyAccessibilityButtonClicked(int i6) {
        LogTagBuildersKt.info(this, "notifyAccessibilityButtonClicked = " + i6);
        this.systemUiProxy.notifyAccessibilityButtonClicked(i6);
    }

    private final void notifyAccessibilityButtonLongClicked() {
        LogTagBuildersKt.info(this, "notifyAccessibilityButtonLongClicked");
        this.systemUiProxy.notifyAccessibilityButtonLongClicked();
    }

    private final void startGoogleAssistant() {
        LogTagBuildersKt.info(this, "startGoogleAssistant");
        Bundle bundle = new Bundle();
        this.vibrator.vibrate(Vibrator.Companion.getVIBRATION_COMMON_V());
        bundle.putInt(OPA_BUNDLE_TRIGGER, 83);
        bundle.putInt(AssistUtilsCompat.INVOCATION_TYPE_KEY, 1);
        this.systemUiProxy.startAssistant(bundle);
    }

    private final void startSplitByTwoTouchSwipeIfPossible() {
        LogTagBuildersKt.info(this, "startSplitByTwoTouchSwipeIfPossible");
        this.splitScreen.j(4);
    }

    private final void stopScreenPinning() {
        LogTagBuildersKt.info(this, "stopScreenPinning");
        this.vibrator.vibrate(Vibrator.Companion.getVIBRATION_COMMON_V());
        this.systemUiProxy.stopScreenPinning();
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.gesture.session.SettledListener
    public void onSettledEvent(SettledEvent settledEvent) {
        k.m(settledEvent, "event");
        LogTagBuildersKt.info(this, "onSettledEvent: " + settledEvent);
        if (settledEvent instanceof SettledEvent.KeyPressEvent) {
            SettledEvent.KeyPressEvent keyPressEvent = (SettledEvent.KeyPressEvent) settledEvent;
            injectKey(keyPressEvent.getKeyCode(), keyPressEvent.getDisplayId());
            return;
        }
        if (settledEvent instanceof SettledEvent.StartAssistantEvent) {
            startGoogleAssistant();
            return;
        }
        if (settledEvent instanceof SettledEvent.AccessibilityButtonClickedEvent) {
            notifyAccessibilityButtonClicked(((SettledEvent.AccessibilityButtonClickedEvent) settledEvent).getDisplayId());
            return;
        }
        if (settledEvent instanceof SettledEvent.AccessibilityButtonLongClickedEvent) {
            notifyAccessibilityButtonLongClicked();
            return;
        }
        if (settledEvent instanceof SettledEvent.CloseSystemWindowEvent) {
            closeSystemWindow(((SettledEvent.CloseSystemWindowEvent) settledEvent).getReason());
        } else if (settledEvent instanceof SettledEvent.StopScreenPinningEvent) {
            stopScreenPinning();
        } else if (settledEvent instanceof SettledEvent.StartSplitByTwoTouchSwipeEvent) {
            startSplitByTwoTouchSwipeIfPossible();
        }
    }
}
