package com.honeyspace.common.utils;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Trace;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.omc.OpenMarketCustomizationOperator;
import dagger.hilt.android.qualifiers.ApplicationContext;
import dn.n;
import dn.o;
import gi.k;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.Set;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import mm.f;
import nm.m;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class BroadcastDispatcher implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final int MAX_SECTION_LEN = 100;
    private final MutableSharedFlow<f> broadcasts;
    private final Context context;
    private final CoroutineDispatcher dispatcher;
    private final Map<String, Receiver> receivers;
    private final CoroutineScope scope;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    public final class Receiver extends BroadcastReceiver {
        private final String action;
        private Intent stickyIntent;
        final /* synthetic */ BroadcastDispatcher this$0;
        private final Set<BroadcastToken> tokens;

        public Receiver(BroadcastDispatcher broadcastDispatcher, String str) {
            k.m(str, "action");
            this.this$0 = broadcastDispatcher;
            this.action = str;
            this.tokens = new LinkedHashSet();
        }

        private final void register() {
            IntentFilter intentFilter = new IntentFilter(this.action);
            if (n.F0(this.action, "android.intent.action.PACKAGE_")) {
                intentFilter.addDataScheme(OpenMarketCustomizationOperator.OMC_COLS_PACKAGE);
            }
            this.this$0.context.registerReceiver(this, intentFilter, 2);
        }

        private final void unregister() {
            try {
                this.this$0.context.unregisterReceiver(this);
            } catch (IllegalArgumentException unused) {
                throw new IllegalStateException(("Trying to unregister unregistered receiver for action " + this.action).toString());
            }
        }

        public final boolean addToken(BroadcastToken broadcastToken) {
            k.m(broadcastToken, "broadcastToken");
            try {
                Trace.beginSection(o.Q0(BroadcastDispatcher.MAX_SECTION_LEN, "addToken " + broadcastToken));
                if (this.tokens.add(broadcastToken)) {
                    if (this.tokens.size() == 1) {
                        register();
                        return true;
                    }
                    Intent intent = this.stickyIntent;
                    if (intent != null) {
                        MutableSharedFlow mutableSharedFlow = this.this$0.broadcasts;
                        Set setSingleton = Collections.singleton(broadcastToken);
                        k.l(setSingleton, "singleton(element)");
                        mutableSharedFlow.tryEmit(new f(intent, setSingleton));
                    }
                }
                return false;
            } finally {
                Trace.endSection();
            }
        }

        public final String getAction() {
            return this.action;
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (k.d(intent != null ? intent.getAction() : null, this.action)) {
                if (isInitialStickyBroadcast() || this.stickyIntent != null) {
                    this.stickyIntent = intent;
                }
                this.this$0.broadcasts.tryEmit(new f(intent, m.a1(this.tokens)));
            }
        }

        public final boolean removeToken(BroadcastToken broadcastToken) {
            k.m(broadcastToken, "broadcastToken");
            try {
                Trace.beginSection(o.Q0(BroadcastDispatcher.MAX_SECTION_LEN, "removeToken " + broadcastToken));
                if (!this.tokens.remove(broadcastToken) || !this.tokens.isEmpty()) {
                    return false;
                }
                unregister();
                return true;
            } finally {
                Trace.endSection();
            }
        }

        public String toString() {
            return "Receiver(" + this.action + ", tokens=" + this.tokens + ")";
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.BroadcastDispatcher$getBroadcasts$3, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.utils.BroadcastDispatcher$getBroadcasts$3", f = "BroadcastDispatcher.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass3 extends SuspendLambda implements e {
        final /* synthetic */ BroadcastToken $token;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass3(BroadcastToken broadcastToken, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$token = broadcastToken;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<mm.n> create(Object obj, Continuation<?> continuation) {
            return BroadcastDispatcher.this.new AnonymousClass3(this.$token, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            BroadcastDispatcher.this.addToken(this.$token);
            return mm.n.f17980a;
        }

        @Override // um.e
        public final Object invoke(FlowCollector<? super Intent> flowCollector, Continuation<? super mm.n> continuation) {
            return ((AnonymousClass3) create(flowCollector, continuation)).invokeSuspend(mm.n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.BroadcastDispatcher$getBroadcasts$4, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.utils.BroadcastDispatcher$getBroadcasts$4", f = "BroadcastDispatcher.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass4 extends SuspendLambda implements um.f {
        final /* synthetic */ BroadcastToken $token;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass4(BroadcastToken broadcastToken, Continuation<? super AnonymousClass4> continuation) {
            super(3, continuation);
            this.$token = broadcastToken;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            BroadcastDispatcher.this.removeToken(this.$token);
            return mm.n.f17980a;
        }

        @Override // um.f
        public final Object invoke(FlowCollector<? super Intent> flowCollector, Throwable th2, Continuation<? super mm.n> continuation) {
            return BroadcastDispatcher.this.new AnonymousClass4(this.$token, continuation).invokeSuspend(mm.n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.BroadcastDispatcher$removeToken$1, reason: invalid class name */
    public static final class AnonymousClass1 extends kotlin.jvm.internal.k implements c {
        final /* synthetic */ BroadcastToken $token;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(BroadcastToken broadcastToken) {
            super(1);
            this.$token = broadcastToken;
        }

        @Override // um.c
        public final Boolean invoke(Map.Entry<String, Receiver> entry) {
            k.m(entry, "<name for destructuring parameter 0>");
            return Boolean.valueOf(entry.getValue().removeToken(this.$token));
        }
    }

    @Inject
    public BroadcastDispatcher(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "dispatcher");
        this.context = context;
        this.scope = coroutineScope;
        this.dispatcher = coroutineDispatcher;
        this.tag = "BroadcastDispatcher";
        this.broadcasts = SharedFlowKt.MutableSharedFlow$default(64, 0, null, 6, null);
        this.receivers = new LinkedHashMap();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void addToken(BroadcastToken broadcastToken) {
        for (String str : broadcastToken.getActions()) {
            Map<String, Receiver> map = this.receivers;
            Receiver receiver = map.get(str);
            if (receiver == null) {
                receiver = new Receiver(this, str);
                map.put(str, receiver);
            }
            receiver.addToken(broadcastToken);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean removeToken(BroadcastToken broadcastToken) {
        Set<Map.Entry<String, Receiver>> setEntrySet = this.receivers.entrySet();
        AnonymousClass1 anonymousClass1 = new AnonymousClass1(broadcastToken);
        k.m(setEntrySet, "<this>");
        Iterator<T> it = setEntrySet.iterator();
        boolean z2 = false;
        while (it.hasNext()) {
            if (((Boolean) anonymousClass1.invoke(it.next())).booleanValue()) {
                it.remove();
                z2 = true;
            }
        }
        return z2;
    }

    public final Flow<Intent> getBroadcasts(final BroadcastToken broadcastToken) {
        k.m(broadcastToken, "token");
        final MutableSharedFlow<f> mutableSharedFlow = this.broadcasts;
        final Flow<f> flow = new Flow<f>() { // from class: com.honeyspace.common.utils.BroadcastDispatcher$getBroadcasts$$inlined$filter$1

            /* JADX INFO: renamed from: com.honeyspace.common.utils.BroadcastDispatcher$getBroadcasts$$inlined$filter$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements FlowCollector {
                final /* synthetic */ FlowCollector $this_unsafeFlow;
                final /* synthetic */ BroadcastToken $token$inlined;

                /* JADX INFO: renamed from: com.honeyspace.common.utils.BroadcastDispatcher$getBroadcasts$$inlined$filter$1$2$1, reason: invalid class name */
                @DebugMetadata(c = "com.honeyspace.common.utils.BroadcastDispatcher$getBroadcasts$$inlined$filter$1$2", f = "BroadcastDispatcher.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
                public static final class AnonymousClass1 extends ContinuationImpl {
                    Object L$0;
                    Object L$1;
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

                public AnonymousClass2(FlowCollector flowCollector, BroadcastToken broadcastToken) {
                    this.$this_unsafeFlow = flowCollector;
                    this.$token$inlined = broadcastToken;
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
                        if (((Set) ((f) obj).f17967h).contains(this.$token$inlined)) {
                            anonymousClass1.label = 1;
                            if (flowCollector.emit(obj, anonymousClass1) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        }
                    } else {
                        if (i10 != 1) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        uh.a.l0(obj2);
                    }
                    return mm.n.f17980a;
                }
            }

            @Override // kotlinx.coroutines.flow.Flow
            public Object collect(FlowCollector<? super f> flowCollector, Continuation continuation) {
                Object objCollect = mutableSharedFlow.collect(new AnonymousClass2(flowCollector, broadcastToken), continuation);
                return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : mm.n.f17980a;
            }
        };
        return FlowKt.flowOn(FlowKt.onCompletion(FlowKt.onStart(new Flow<Intent>() { // from class: com.honeyspace.common.utils.BroadcastDispatcher$getBroadcasts$$inlined$map$1

            /* JADX INFO: renamed from: com.honeyspace.common.utils.BroadcastDispatcher$getBroadcasts$$inlined$map$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements FlowCollector {
                final /* synthetic */ FlowCollector $this_unsafeFlow;

                /* JADX INFO: renamed from: com.honeyspace.common.utils.BroadcastDispatcher$getBroadcasts$$inlined$map$1$2$1, reason: invalid class name */
                @DebugMetadata(c = "com.honeyspace.common.utils.BroadcastDispatcher$getBroadcasts$$inlined$map$1$2", f = "BroadcastDispatcher.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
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
                        Intent intent = (Intent) ((f) obj).f17966e;
                        anonymousClass1.label = 1;
                        if (flowCollector.emit(intent, anonymousClass1) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        if (i10 != 1) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        uh.a.l0(obj2);
                    }
                    return mm.n.f17980a;
                }
            }

            @Override // kotlinx.coroutines.flow.Flow
            public Object collect(FlowCollector<? super Intent> flowCollector, Continuation continuation) {
                Object objCollect = flow.collect(new AnonymousClass2(flowCollector), continuation);
                return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : mm.n.f17980a;
            }
        }, new AnonymousClass3(broadcastToken, null)), new AnonymousClass4(broadcastToken, null)), this.dispatcher);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final Flow<Intent> invoke(String... strArr) {
        k.m(strArr, "actions");
        return getBroadcasts(new BroadcastToken((String[]) Arrays.copyOf(strArr, strArr.length)));
    }
}
