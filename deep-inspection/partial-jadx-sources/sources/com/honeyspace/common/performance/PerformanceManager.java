package com.honeyspace.common.performance;

import android.os.Debug;
import gi.k;
import java.lang.reflect.InvocationTargetException;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class PerformanceManager {
    private final BinderChecker binderChecker;
    private final FrameChecker frameChecker;
    private final PerformancePolicy policy;

    /* JADX INFO: renamed from: com.honeyspace.common.performance.PerformanceManager$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.performance.PerformanceManager$1", f = "PerformanceManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        /* synthetic */ Object L$0;
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = PerformanceManager.this.new AnonymousClass1(continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws IllegalAccessException, NoSuchMethodException, InstantiationException, ClassNotFoundException, InvocationTargetException {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            if (k.d((String) this.L$0, PerformancePolicy.ENABLED)) {
                PerformanceManager.this.enableAll();
            } else {
                PerformanceManager.this.disableAll();
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(String str, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(str, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[CheckType.values().length];
            try {
                iArr[CheckType.BINDER_CALL_CHECK.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[CheckType.FRAME_CHECK.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    @Inject
    public PerformanceManager(PerformancePolicy performancePolicy, BinderChecker binderChecker, FrameChecker frameChecker, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        k.m(performancePolicy, "policy");
        k.m(binderChecker, "binderChecker");
        k.m(frameChecker, "frameChecker");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "dispatcher");
        this.policy = performancePolicy;
        this.binderChecker = binderChecker;
        this.frameChecker = frameChecker;
        if (Debug.semIsProductDev()) {
            FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(performancePolicy.getSettingEnabled$common_release(), new AnonymousClass1(null)), coroutineDispatcher), coroutineScope);
        }
    }

    private final void disable(CheckType checkType) {
        int i6 = WhenMappings.$EnumSwitchMapping$0[checkType.ordinal()];
        if (i6 == 1) {
            this.binderChecker.disable();
        } else {
            if (i6 != 2) {
                return;
            }
            this.frameChecker.disable();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void disableAll() {
        disable(CheckType.BINDER_CALL_CHECK);
        disable(CheckType.FRAME_CHECK);
    }

    private final void enable(CheckType checkType) throws IllegalAccessException, NoSuchMethodException, InstantiationException, ClassNotFoundException, InvocationTargetException {
        if (this.policy.isEnabled()) {
            int i6 = WhenMappings.$EnumSwitchMapping$0[checkType.ordinal()];
            if (i6 == 1) {
                this.binderChecker.enable(this.policy.getLevel$common_release(), this.policy.getBinderOption$common_release());
            } else {
                if (i6 != 2) {
                    return;
                }
                this.frameChecker.enable(this.policy.getFrameThreshold$common_release(), this.policy.getLevel$common_release());
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void enableAll() throws IllegalAccessException, NoSuchMethodException, InstantiationException, ClassNotFoundException, InvocationTargetException {
        if (this.policy.isEnabled()) {
            this.policy.updateProperties();
            enable(CheckType.BINDER_CALL_CHECK);
            enable(CheckType.FRAME_CHECK);
        }
    }
}
