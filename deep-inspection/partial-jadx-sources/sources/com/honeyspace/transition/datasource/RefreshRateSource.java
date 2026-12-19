package com.honeyspace.transition.datasource;

import android.content.Context;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Trace;
import android.view.Display;
import androidx.fragment.app.y;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.d;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class RefreshRateSource implements LogTag {
    private final MutableStateFlow<Integer> _singleFrameMs;
    private final d displayManager$delegate;
    private final CoroutineScope scope;
    private final StateFlow<Integer> singleFrameMs;
    private final String tag;

    /* JADX INFO: renamed from: com.honeyspace.transition.datasource.RefreshRateSource$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.transition.datasource.RefreshRateSource$1", f = "RefreshRateSource.kt", i = {0, 0}, l = {56}, m = "invokeSuspend", n = {"handlerThread", "listner"}, s = {"L$0", "L$1"})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        Object L$0;
        Object L$1;
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RefreshRateSource.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            HandlerThread handlerThread;
            DisplayManager.DisplayListener displayListener;
            Throwable th2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                handlerThread = new HandlerThread("RefreshRateSource");
                final RefreshRateSource refreshRateSource = RefreshRateSource.this;
                DisplayManager.DisplayListener displayListener2 = new DisplayManager.DisplayListener() { // from class: com.honeyspace.transition.datasource.RefreshRateSource$1$listner$1
                    @Override // android.hardware.display.DisplayManager.DisplayListener
                    public void onDisplayAdded(int i10) {
                    }

                    @Override // android.hardware.display.DisplayManager.DisplayListener
                    public void onDisplayChanged(int i10) {
                        if (i10 == 0) {
                            refreshRateSource.updateSingleFrameMs();
                        }
                    }

                    @Override // android.hardware.display.DisplayManager.DisplayListener
                    public void onDisplayRemoved(int i10) {
                    }
                };
                RefreshRateSource.this.updateSingleFrameMs();
                try {
                    handlerThread.start();
                    RefreshRateSource.this.getDisplayManager().registerDisplayListener(displayListener2, new Handler(handlerThread.getLooper()));
                    this.L$0 = handlerThread;
                    this.L$1 = displayListener2;
                    this.label = 1;
                    if (DelayKt.awaitCancellation(this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    displayListener = displayListener2;
                } catch (Throwable th3) {
                    displayListener = displayListener2;
                    th2 = th3;
                    RefreshRateSource.this.getDisplayManager().unregisterDisplayListener(displayListener);
                    handlerThread.quit();
                    throw th2;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                displayListener = (RefreshRateSource$1$listner$1) this.L$1;
                handlerThread = (HandlerThread) this.L$0;
                try {
                    a.l0(obj);
                } catch (Throwable th4) {
                    th2 = th4;
                    RefreshRateSource.this.getDisplayManager().unregisterDisplayListener(displayListener);
                    handlerThread.quit();
                    throw th2;
                }
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.datasource.RefreshRateSource$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.transition.datasource.RefreshRateSource$2", f = "RefreshRateSource.kt", i = {}, l = {64}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RefreshRateSource.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                StateFlow<Integer> singleFrameMs = RefreshRateSource.this.getSingleFrameMs();
                final RefreshRateSource refreshRateSource = RefreshRateSource.this;
                FlowCollector<? super Integer> flowCollector = new FlowCollector() { // from class: com.honeyspace.transition.datasource.RefreshRateSource.2.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit(((Number) obj2).intValue(), (Continuation<? super n>) continuation);
                    }

                    public final Object emit(int i10, Continuation<? super n> continuation) {
                        LogTagBuildersKt.info(refreshRateSource, "singleFrameMs " + i10);
                        Trace.setCounter("singleFrameMs", (long) i10);
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (singleFrameMs.collect(flowCollector, this) == coroutine_suspended) {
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

    /* JADX INFO: renamed from: com.honeyspace.transition.datasource.RefreshRateSource$updateSingleFrameMs$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.transition.datasource.RefreshRateSource$updateSingleFrameMs$1", f = "RefreshRateSource.kt", i = {}, l = {75}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02331 extends SuspendLambda implements e {
        final /* synthetic */ int $singleFrameMs;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02331(int i6, Continuation<? super C02331> continuation) {
            super(2, continuation);
            this.$singleFrameMs = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RefreshRateSource.this.new C02331(this.$singleFrameMs, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                MutableStateFlow mutableStateFlow = RefreshRateSource.this._singleFrameMs;
                Integer numBoxInt = Boxing.boxInt(this.$singleFrameMs);
                this.label = 1;
                if (mutableStateFlow.emit(numBoxInt, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02331) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public RefreshRateSource(@ApplicationContext Context context, CoroutineScope coroutineScope) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        this.scope = coroutineScope;
        this.tag = "RefreshRateSource";
        MutableStateFlow<Integer> MutableStateFlow = StateFlowKt.MutableStateFlow(1);
        this._singleFrameMs = MutableStateFlow;
        this.singleFrameMs = FlowKt.asStateFlow(MutableStateFlow);
        this.displayManager$delegate = k.G(new RefreshRateSource$displayManager$2(context));
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass2(null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final DisplayManager getDisplayManager() {
        Object value = this.displayManager$delegate.getValue();
        k.l(value, "<get-displayManager>(...)");
        return (DisplayManager) value;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateSingleFrameMs() {
        Display display = getDisplayManager().getDisplay(0);
        float refreshRate = display != null ? display.getRefreshRate() : -1.0f;
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C02331(refreshRate > 0.0f ? (int) (1000 / refreshRate) : 8, null), 3, null);
    }

    public final StateFlow<Integer> getSingleFrameMs() {
        return this.singleFrameMs;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }
}
