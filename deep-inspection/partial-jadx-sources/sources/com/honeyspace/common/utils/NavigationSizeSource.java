package com.honeyspace.common.utils;

import android.content.BroadcastReceiver;
import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.hardware.display.DisplayManager;
import androidx.fragment.app.y;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.omc.OpenMarketCustomizationOperator;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.SharingStarted;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.d;
import mm.k;
import mm.n;
import um.e;
import um.h;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class NavigationSizeSource implements LogTag {
    private static final String ACTION_OVERLAY_CHANGED = "android.intent.action.OVERLAY_CHANGED";
    public static final Companion Companion = new Companion(null);
    private static final String NAVBAR_SIZE = "navigation_bar_height";
    private static final String NAVIGATION_BAR_SIZE_RES_NAME = "navigation_bar_gesture_height";
    private final MutableStateFlow<Integer> _info;
    private final MutableStateFlow<Integer> _navibarGestureBaseHeight;
    private final MutableStateFlow<Integer> _navibarHeight;
    private final d androidResource$delegate;
    private final Context context;
    private final MutableStateFlow<Integer> density;
    private final d displayManager$delegate;
    private final StateFlow<Boolean> gestureHint;
    private final StateFlow<Float> gestureSensitivityScale;
    private final StateFlow<Integer> info;
    private final StateFlow<Integer> navibarGestureBaseHeight;
    private final StateFlow<Integer> navibarHeight;
    private final CoroutineScope scope;
    private final String tag;
    private final TaskChangerSource taskChangerSource;
    private final d windowContext$delegate;

    /* JADX INFO: renamed from: com.honeyspace.common.utils.NavigationSizeSource$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.utils.NavigationSizeSource$1", f = "NavigationSizeSource.kt", i = {}, l = {106}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.common.utils.NavigationSizeSource$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.common.utils.NavigationSizeSource$1$1", f = "NavigationSizeSource.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00111 extends SuspendLambda implements h {
            /* synthetic */ Object L$0;
            /* synthetic */ Object L$1;
            /* synthetic */ boolean Z$0;
            int label;
            final /* synthetic */ NavigationSizeSource this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00111(NavigationSizeSource navigationSizeSource, Continuation<? super C00111> continuation) {
                super(5, continuation);
                this.this$0 = navigationSizeSource;
            }

            @Override // um.h
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3, Object obj4, Object obj5) {
                return invoke(((Boolean) obj).booleanValue(), (Float) obj2, (Integer) obj3, ((Number) obj4).intValue(), (Continuation<? super k>) obj5);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                boolean z2 = this.Z$0;
                Float f10 = (Float) this.L$0;
                Integer num = (Integer) this.L$1;
                LogTagBuildersKt.info(this.this$0, "hint = " + z2 + ", sensitivity = " + f10 + ", taskChangerGestureSize = " + num);
                return this.this$0.loadGestureBarHeight();
            }

            public final Object invoke(boolean z2, Float f10, Integer num, int i6, Continuation<? super k> continuation) {
                C00111 c00111 = new C00111(this.this$0, continuation);
                c00111.Z$0 = z2;
                c00111.L$0 = f10;
                c00111.L$1 = num;
                return c00111.invokeSuspend(n.f17980a);
            }
        }

        /* JADX INFO: renamed from: com.honeyspace.common.utils.NavigationSizeSource$1$2, reason: invalid class name */
        public static final class AnonymousClass2<T> implements FlowCollector {
            final /* synthetic */ NavigationSizeSource this$0;

            public AnonymousClass2(NavigationSizeSource navigationSizeSource) {
                this.this$0 = navigationSizeSource;
            }

            @Override // kotlinx.coroutines.flow.FlowCollector
            public /* bridge */ /* synthetic */ Object emit(Object obj, Continuation continuation) {
                return emit((k) obj, (Continuation<? super n>) continuation);
            }

            /* JADX WARN: Code duplicated, block: B:27:0x00b5 A[RETURN] */
            /* JADX WARN: Code duplicated, block: B:7:0x0013  */
            public final Object emit(k kVar, Continuation<? super n> continuation) {
                NavigationSizeSource$1$2$emit$1 navigationSizeSource$1$2$emit$1;
                int iIntValue;
                int iIntValue2;
                AnonymousClass2<T> anonymousClass2;
                int i6;
                MutableStateFlow mutableStateFlow;
                Integer numBoxInt;
                if (continuation instanceof NavigationSizeSource$1$2$emit$1) {
                    navigationSizeSource$1$2$emit$1 = (NavigationSizeSource$1$2$emit$1) continuation;
                    int i10 = navigationSizeSource$1$2$emit$1.label;
                    if ((i10 & Integer.MIN_VALUE) != 0) {
                        navigationSizeSource$1$2$emit$1.label = i10 - Integer.MIN_VALUE;
                    } else {
                        navigationSizeSource$1$2$emit$1 = new NavigationSizeSource$1$2$emit$1(this, continuation);
                    }
                } else {
                    navigationSizeSource$1$2$emit$1 = new NavigationSizeSource$1$2$emit$1(this, continuation);
                }
                Object obj = navigationSizeSource$1$2$emit$1.result;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i11 = navigationSizeSource$1$2$emit$1.label;
                if (i11 != 0) {
                    if (i11 == 1) {
                        int i12 = navigationSizeSource$1$2$emit$1.I$1;
                        int i13 = navigationSizeSource$1$2$emit$1.I$0;
                        AnonymousClass2<T> anonymousClass3 = (AnonymousClass2) navigationSizeSource$1$2$emit$1.L$0;
                        uh.a.l0(obj);
                        iIntValue2 = i12;
                        this = anonymousClass3;
                        iIntValue = i13;
                    } else if (i11 == 2) {
                        i6 = navigationSizeSource$1$2$emit$1.I$0;
                        anonymousClass2 = (AnonymousClass2) navigationSizeSource$1$2$emit$1.L$0;
                        uh.a.l0(obj);
                        mutableStateFlow = anonymousClass2.this$0._navibarHeight;
                        numBoxInt = Boxing.boxInt(i6);
                        navigationSizeSource$1$2$emit$1.L$0 = null;
                        navigationSizeSource$1$2$emit$1.label = 3;
                        if (mutableStateFlow.emit(numBoxInt, navigationSizeSource$1$2$emit$1) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        if (i11 != 3) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        uh.a.l0(obj);
                    }
                    return n.f17980a;
                }
                uh.a.l0(obj);
                int iIntValue3 = ((Number) kVar.f17976e).intValue();
                iIntValue = ((Number) kVar.f17977h).intValue();
                iIntValue2 = ((Number) kVar.f17978i).intValue();
                MutableStateFlow mutableStateFlow2 = this.this$0._info;
                Integer numBoxInt2 = Boxing.boxInt(iIntValue3);
                navigationSizeSource$1$2$emit$1.L$0 = this;
                navigationSizeSource$1$2$emit$1.I$0 = iIntValue;
                navigationSizeSource$1$2$emit$1.I$1 = iIntValue2;
                navigationSizeSource$1$2$emit$1.label = 1;
                if (mutableStateFlow2.emit(numBoxInt2, navigationSizeSource$1$2$emit$1) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                MutableStateFlow mutableStateFlow3 = this.this$0._navibarGestureBaseHeight;
                Integer numBoxInt3 = Boxing.boxInt(iIntValue);
                navigationSizeSource$1$2$emit$1.L$0 = this;
                navigationSizeSource$1$2$emit$1.I$0 = iIntValue2;
                navigationSizeSource$1$2$emit$1.label = 2;
                if (mutableStateFlow3.emit(numBoxInt3, navigationSizeSource$1$2$emit$1) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                int i14 = iIntValue2;
                anonymousClass2 = this;
                i6 = i14;
                mutableStateFlow = anonymousClass2.this$0._navibarHeight;
                numBoxInt = Boxing.boxInt(i6);
                navigationSizeSource$1$2$emit$1.L$0 = null;
                navigationSizeSource$1$2$emit$1.label = 3;
                if (mutableStateFlow.emit(numBoxInt, navigationSizeSource$1$2$emit$1) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return n.f17980a;
            }
        }

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return NavigationSizeSource.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                Flow flowCombine = FlowKt.combine(NavigationSizeSource.this.getGestureHint(), NavigationSizeSource.this.gestureSensitivityScale, NavigationSizeSource.this.taskChangerSource.getTaskChangerGestureSize(), NavigationSizeSource.this.density, new C00111(NavigationSizeSource.this, null));
                AnonymousClass2 anonymousClass2 = new AnonymousClass2(NavigationSizeSource.this);
                this.label = 1;
                if (flowCombine.collect(anonymousClass2, this) == coroutine_suspended) {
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

    /* JADX INFO: renamed from: com.honeyspace.common.utils.NavigationSizeSource$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.utils.NavigationSizeSource$2", f = "NavigationSizeSource.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return NavigationSizeSource.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            NavigationSizeSource navigationSizeSource = NavigationSizeSource.this;
            BroadcastReceiver broadcastReceiver = navigationSizeSource.broadcastReceiver(new NavigationSizeSource$2$receiver$1(navigationSizeSource));
            IntentFilter intentFilter = new IntentFilter(NavigationSizeSource.ACTION_OVERLAY_CHANGED);
            intentFilter.addDataScheme(OpenMarketCustomizationOperator.OMC_COLS_PACKAGE);
            intentFilter.addDataSchemeSpecificPart("android", 0);
            NavigationSizeSource.this.context.registerReceiver(broadcastReceiver, intentFilter, 2);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.NavigationSizeSource$3, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.utils.NavigationSizeSource$3", f = "NavigationSizeSource.kt", i = {0}, l = {143}, m = "invokeSuspend", n = {"callbacks"}, s = {"L$0"})
    public static final class AnonymousClass3 extends SuspendLambda implements e {
        Object L$0;
        int label;

        public AnonymousClass3(Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return NavigationSizeSource.this.new AnonymousClass3(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            ComponentCallbacks componentCallbacks;
            Throwable th2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                final NavigationSizeSource navigationSizeSource = NavigationSizeSource.this;
                ComponentCallbacks componentCallbacks2 = new ComponentCallbacks() { // from class: com.honeyspace.common.utils.NavigationSizeSource$3$callbacks$1
                    @Override // android.content.ComponentCallbacks
                    public void onConfigurationChanged(Configuration configuration) {
                        gi.k.m(configuration, "configuration");
                        navigationSizeSource.density.setValue(Integer.valueOf(configuration.densityDpi));
                    }

                    @Override // android.content.ComponentCallbacks
                    public void onLowMemory() {
                    }
                };
                try {
                    NavigationSizeSource.this.getWindowContext().registerComponentCallbacks(componentCallbacks2);
                    NavigationSizeSource.this.density.setValue(Boxing.boxInt(NavigationSizeSource.this.getWindowContext().getResources().getConfiguration().densityDpi));
                    this.L$0 = componentCallbacks2;
                    this.label = 1;
                    if (DelayKt.awaitCancellation(this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    componentCallbacks = componentCallbacks2;
                } catch (Throwable th3) {
                    componentCallbacks = componentCallbacks2;
                    th2 = th3;
                    NavigationSizeSource.this.getWindowContext().unregisterComponentCallbacks(componentCallbacks);
                    throw th2;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                componentCallbacks = (NavigationSizeSource$3$callbacks$1) this.L$0;
                try {
                    uh.a.l0(obj);
                } catch (Throwable th4) {
                    th2 = th4;
                    NavigationSizeSource.this.getWindowContext().unregisterComponentCallbacks(componentCallbacks);
                    throw th2;
                }
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.NavigationSizeSource$updateNaviSize$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.common.utils.NavigationSizeSource$updateNaviSize$1", f = "NavigationSizeSource.kt", i = {0, 0, 1}, l = {199, 200, HttpStatusCodes.STATUS_CODE_CREATED}, m = "invokeSuspend", n = {"infoWithoutScale", "navibarHeight", "navibarHeight"}, s = {"I$0", "I$1", "I$0"})
    public static final class C01391 extends SuspendLambda implements e {
        int I$0;
        int I$1;
        Object L$0;
        int label;

        public C01391(Continuation<? super C01391> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return NavigationSizeSource.this.new C01391(continuation);
        }

        /* JADX WARN: Code duplicated, block: B:22:0x009a A[RETURN] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            NavigationSizeSource navigationSizeSource;
            int i6;
            int i10;
            NavigationSizeSource navigationSizeSource2;
            MutableStateFlow mutableStateFlow;
            Integer numBoxInt;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i11 = this.label;
            if (i11 != 0) {
                if (i11 == 1) {
                    i10 = this.I$1;
                    i6 = this.I$0;
                    navigationSizeSource = (NavigationSizeSource) this.L$0;
                    uh.a.l0(obj);
                } else if (i11 == 2) {
                    i10 = this.I$0;
                    navigationSizeSource2 = (NavigationSizeSource) this.L$0;
                    uh.a.l0(obj);
                    mutableStateFlow = navigationSizeSource2._navibarHeight;
                    numBoxInt = Boxing.boxInt(i10);
                    this.L$0 = null;
                    this.label = 3;
                    if (mutableStateFlow.emit(numBoxInt, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i11 != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
                return n.f17980a;
            }
            uh.a.l0(obj);
            k kVarLoadGestureBarHeight = NavigationSizeSource.this.loadGestureBarHeight();
            NavigationSizeSource navigationSizeSource3 = NavigationSizeSource.this;
            int iIntValue = ((Number) kVarLoadGestureBarHeight.f17976e).intValue();
            int iIntValue2 = ((Number) kVarLoadGestureBarHeight.f17977h).intValue();
            int iIntValue3 = ((Number) kVarLoadGestureBarHeight.f17978i).intValue();
            MutableStateFlow mutableStateFlow2 = navigationSizeSource3._info;
            Integer numBoxInt2 = Boxing.boxInt(iIntValue);
            this.L$0 = navigationSizeSource3;
            this.I$0 = iIntValue2;
            this.I$1 = iIntValue3;
            this.label = 1;
            if (mutableStateFlow2.emit(numBoxInt2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            navigationSizeSource = navigationSizeSource3;
            i6 = iIntValue2;
            i10 = iIntValue3;
            MutableStateFlow mutableStateFlow3 = navigationSizeSource._navibarGestureBaseHeight;
            Integer numBoxInt3 = Boxing.boxInt(i6);
            this.L$0 = navigationSizeSource;
            this.I$0 = i10;
            this.label = 2;
            if (mutableStateFlow3.emit(numBoxInt3, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            navigationSizeSource2 = navigationSizeSource;
            mutableStateFlow = navigationSizeSource2._navibarHeight;
            numBoxInt = Boxing.boxInt(i10);
            this.L$0 = null;
            this.label = 3;
            if (mutableStateFlow.emit(numBoxInt, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01391) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public NavigationSizeSource(CoroutineScope coroutineScope, @ApplicationContext Context context, GlobalSettingsDataSource globalSettingsDataSource, TaskChangerSource taskChangerSource) {
        gi.k.m(coroutineScope, "scope");
        gi.k.m(context, "context");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(taskChangerSource, "taskChangerSource");
        this.scope = coroutineScope;
        this.context = context;
        this.taskChangerSource = taskChangerSource;
        this.tag = "NavigationSizeSource";
        this.androidResource$delegate = gi.k.G(new NavigationSizeSource$androidResource$2(this));
        SettingsKey.Type type = SettingsKey.Type.GLOBAL;
        final StateFlow stateFlow = globalSettingsDataSource.get(new SettingsKey(type, "navigation_bar_gesture_hint", SettingsKey.Data.INT, 1));
        this.gestureHint = FlowKt.stateIn(new Flow<Boolean>() { // from class: com.honeyspace.common.utils.NavigationSizeSource$special$$inlined$map$1

            /* JADX INFO: renamed from: com.honeyspace.common.utils.NavigationSizeSource$special$$inlined$map$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements FlowCollector {
                final /* synthetic */ FlowCollector $this_unsafeFlow;

                /* JADX INFO: renamed from: com.honeyspace.common.utils.NavigationSizeSource$special$$inlined$map$1$2$1, reason: invalid class name */
                @DebugMetadata(c = "com.honeyspace.common.utils.NavigationSizeSource$special$$inlined$map$1$2", f = "NavigationSizeSource.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
                public static final class AnonymousClass1 extends ContinuationImpl {
                    Object L$0;
                    int label;
                    /* synthetic */ Object result;

                    public AnonymousClass1(Continuation continuation) {
                        super(continuation);
                    }

                    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                    public final Object invokeSuspend(Object obj) {
                        this.result = obj;
                        this.label |= Integer.MIN_VALUE;
                        return AnonymousClass2.this.emit(null, this);
                    }
                }

                public AnonymousClass2(FlowCollector flowCollector) {
                    this.$this_unsafeFlow = flowCollector;
                }

                /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                @Override // kotlinx.coroutines.flow.FlowCollector
                public final Object emit(Object obj, Continuation continuation) {
                    AnonymousClass1 anonymousClass1;
                    if (continuation instanceof AnonymousClass1) {
                        anonymousClass1 = (AnonymousClass1) continuation;
                        int i6 = anonymousClass1.label;
                        if ((i6 & Integer.MIN_VALUE) != 0) {
                            anonymousClass1.label = i6 - Integer.MIN_VALUE;
                        } else {
                            anonymousClass1 = new AnonymousClass1(continuation);
                        }
                    } else {
                        anonymousClass1 = new AnonymousClass1(continuation);
                    }
                    Object obj2 = anonymousClass1.result;
                    Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                    int i10 = anonymousClass1.label;
                    if (i10 == 0) {
                        uh.a.l0(obj2);
                        FlowCollector flowCollector = this.$this_unsafeFlow;
                        Integer num = (Integer) obj;
                        Boolean boolBoxBoolean = Boxing.boxBoolean(num != null && num.intValue() == 1);
                        anonymousClass1.label = 1;
                        if (flowCollector.emit(boolBoxBoolean, anonymousClass1) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        if (i10 != 1) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        uh.a.l0(obj2);
                    }
                    return n.f17980a;
                }
            }

            @Override // kotlinx.coroutines.flow.Flow
            public Object collect(FlowCollector<? super Boolean> flowCollector, Continuation continuation) {
                Object objCollect = stateFlow.collect(new AnonymousClass2(flowCollector), continuation);
                return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
            }
        }, coroutineScope, SharingStarted.Companion.WhileSubscribed$default(SharingStarted.Companion, 0L, 0L, 3, null), Boolean.TRUE);
        this.gestureSensitivityScale = globalSettingsDataSource.get(new SettingsKey(type, "bottom_gesture_inset_scale", SettingsKey.Data.FLOAT, Float.valueOf(0.625f)));
        MutableStateFlow<Integer> MutableStateFlow = StateFlowKt.MutableStateFlow(-1);
        this._info = MutableStateFlow;
        this.info = FlowKt.asStateFlow(MutableStateFlow);
        MutableStateFlow<Integer> MutableStateFlow2 = StateFlowKt.MutableStateFlow(-1);
        this._navibarGestureBaseHeight = MutableStateFlow2;
        this.navibarGestureBaseHeight = FlowKt.asStateFlow(MutableStateFlow2);
        MutableStateFlow<Integer> MutableStateFlow3 = StateFlowKt.MutableStateFlow(-1);
        this._navibarHeight = MutableStateFlow3;
        this.navibarHeight = FlowKt.asStateFlow(MutableStateFlow3);
        this.displayManager$delegate = gi.k.G(new NavigationSizeSource$displayManager$2(this));
        this.windowContext$delegate = gi.k.G(new NavigationSizeSource$windowContext$2(this));
        this.density = StateFlowKt.MutableStateFlow(0);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass2(null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass3(null), 3, null);
    }

    private final int bottomGestureHeight() {
        return getAndroidResource().getDimensionPixelSize(getResId(NAVIGATION_BAR_SIZE_RES_NAME, "dimen"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final BroadcastReceiver broadcastReceiver(final e eVar) {
        return new BroadcastReceiver() { // from class: com.honeyspace.common.utils.NavigationSizeSource.broadcastReceiver.1
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context, Intent intent) {
                gi.k.m(context, "context");
                gi.k.m(intent, "intent");
                eVar.invoke(context, intent);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Context createWindowContext(int i6) {
        Context contextCreateWindowContext = this.context.createWindowContext(getDisplayManager().getDisplay(i6), 2, null);
        gi.k.l(contextCreateWindowContext, "context.createWindowCont…           null\n        )");
        return contextCreateWindowContext;
    }

    private final float gestureInsetScale(boolean z2) {
        if (z2 || Rune.Companion.getSUPPORT_SEARCLE()) {
            return 1.0f;
        }
        return gestureSensitivityScale();
    }

    private final float gestureSensitivityScale() {
        Float value = this.gestureSensitivityScale.getValue();
        if (value != null) {
            return value.floatValue();
        }
        return 0.625f;
    }

    private final Resources getAndroidResource() {
        Object value = this.androidResource$delegate.getValue();
        gi.k.l(value, "<get-androidResource>(...)");
        return (Resources) value;
    }

    private final DisplayManager getDisplayManager() {
        Object value = this.displayManager$delegate.getValue();
        gi.k.l(value, "<get-displayManager>(...)");
        return (DisplayManager) value;
    }

    private final int getResId(String str, String str2) {
        return this.context.getResources().getIdentifier(str, str2, "android");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Context getWindowContext() {
        return (Context) this.windowContext$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final k loadGestureBarHeight() {
        int iBottomGestureHeight = bottomGestureHeight();
        int iSoftNaviHeight = softNaviHeight();
        if (this.taskChangerSource.getTaskChangerGestureSize().getValue().intValue() != -1) {
            return new k(this.taskChangerSource.getTaskChangerGestureSize().getValue(), Integer.valueOf(iBottomGestureHeight), Integer.valueOf(iSoftNaviHeight));
        }
        k kVar = new k(Integer.valueOf((int) (gestureInsetScale(gestureHintEnabled()) * iBottomGestureHeight)), Integer.valueOf(iBottomGestureHeight), Integer.valueOf(iSoftNaviHeight));
        LogTagBuildersKt.info(this, "loadGestureBarHeight " + kVar);
        return kVar;
    }

    private final int softNaviHeight() {
        return getAndroidResource().getDimensionPixelSize(getResId(NAVBAR_SIZE, "dimen"));
    }

    public final boolean gestureHintEnabled() {
        return this.gestureHint.getValue().booleanValue();
    }

    public final StateFlow<Boolean> getGestureHint() {
        return this.gestureHint;
    }

    public final StateFlow<Integer> getInfo() {
        return this.info;
    }

    public final StateFlow<Integer> getNavibarGestureBaseHeight() {
        return this.navibarGestureBaseHeight;
    }

    public final StateFlow<Integer> getNavibarHeight() {
        return this.navibarHeight;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void updateNaviSize() {
        LogTagBuildersKt.info(this, "naviSize update: manual");
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C01391(null), 3, null);
    }
}
