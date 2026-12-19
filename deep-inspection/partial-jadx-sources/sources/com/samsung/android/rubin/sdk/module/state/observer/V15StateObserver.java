package com.samsung.android.rubin.sdk.module.state.observer;

import android.database.ContentObserver;
import android.net.Uri;
import android.os.Handler;
import com.honeyspace.common.constants.ParserConstants;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CompletableJob;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import mm.d;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "1.5")
public final class V15StateObserver implements StateObserver, CoroutineScope {
    private final d ctx$delegate;
    private final ArrayList<StateListener> listenerPool;
    private final d logger$delegate;
    private final CompletableJob pendingJobs;
    private final ContentObserver runestoneICSObserver;

    /* JADX INFO: renamed from: com.samsung.android.rubin.sdk.module.state.observer.V15StateObserver$registerListener$1, reason: invalid class name */
    @DebugMetadata(c = "com.samsung.android.rubin.sdk.module.state.observer.V15StateObserver$registerListener$1", f = "V15StateObserver.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ StateListener $listener;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(StateListener stateListener, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$listener = stateListener;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return V15StateObserver.this.new AnonymousClass1(this.$listener, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            if (V15StateObserver.this.listenerPool.isEmpty()) {
                V15StateObserver.this.register();
            }
            V15StateObserver.this.listenerPool.add(this.$listener);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.samsung.android.rubin.sdk.module.state.observer.V15StateObserver$unregisterListener$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.samsung.android.rubin.sdk.module.state.observer.V15StateObserver$unregisterListener$1", f = "V15StateObserver.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03341 extends SuspendLambda implements e {
        final /* synthetic */ StateListener $listener;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C03341(StateListener stateListener, Continuation<? super C03341> continuation) {
            super(2, continuation);
            this.$listener = stateListener;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return V15StateObserver.this.new C03341(this.$listener, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            V15StateObserver.this.listenerPool.remove(this.$listener);
            if (V15StateObserver.this.listenerPool.isEmpty()) {
                V15StateObserver.this.unregister();
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C03341) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public V15StateObserver() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.ctx$delegate = k.F(V15StateObserver$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V15StateObserver$special$$inlined$inject$2.INSTANCE);
        this.pendingJobs = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
        final Handler handler = new Handler(InjectorKt.getMainLooper(getCtx()));
        this.runestoneICSObserver = new ContentObserver(handler) { // from class: com.samsung.android.rubin.sdk.module.state.observer.V15StateObserver$runestoneICSObserver$1
            @Override // android.database.ContentObserver
            public void onChange(boolean z2, Uri uri) {
                String queryParameter;
                InjectorKt.d(this.this$0.getLogger(), "ICS Called");
                if (uri == null || (queryParameter = uri.getQueryParameter("enabled")) == null) {
                    return;
                }
                Boolean boolValueOf = Boolean.valueOf(k.d(queryParameter, ParserConstants.VALUE_TRUE));
                V15StateObserver v15StateObserver = this.this$0;
                boolean zBooleanValue = boolValueOf.booleanValue();
                InjectorKt.d(v15StateObserver.getLogger(), "ICS Observer : " + zBooleanValue + ", Pool count: " + v15StateObserver.listenerPool.size());
                Iterator it = v15StateObserver.listenerPool.iterator();
                while (it.hasNext()) {
                    ((StateListener) it.next()).onChange(Boolean.valueOf(zBooleanValue));
                }
            }
        };
        this.listenerPool = new ArrayList<>();
    }

    private final um.a getCtx() {
        return (um.a) this.ctx$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final um.a getLogger() {
        return (um.a) this.logger$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void register() {
        InjectorKt.d(getLogger(), "Registering runestone ics observer");
        InjectorKt.getContentResolver(getCtx()).registerContentObserver(og.a.f19408b, false, this.runestoneICSObserver);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void unregister() {
        InjectorKt.d(getLogger(), "Unregistering runestone ics observer");
        InjectorKt.getContentResolver(getCtx()).unregisterContentObserver(this.runestoneICSObserver);
    }

    @Override // kotlinx.coroutines.CoroutineScope
    public CoroutineContext getCoroutineContext() {
        return Dispatchers.getDefault().plus(this.pendingJobs);
    }

    public final ContentObserver getRunestoneICSObserver$sdk_release() {
        return this.runestoneICSObserver;
    }

    @Override // com.samsung.android.rubin.sdk.module.state.observer.StateObserver
    public ApiResult<n, CommonCode> registerListener(StateListener stateListener) {
        k.m(stateListener, "listener");
        BuildersKt__Builders_commonKt.launch$default(this, null, null, new AnonymousClass1(stateListener, null), 3, null);
        return new ApiResult.SUCCESS(n.f17980a, CommonCode.Companion);
    }

    @Override // com.samsung.android.rubin.sdk.module.state.observer.StateObserver
    public ApiResult<n, CommonCode> unregisterListener(StateListener stateListener) {
        k.m(stateListener, "listener");
        BuildersKt__Builders_commonKt.launch$default(this, null, null, new C03341(stateListener, null), 3, null);
        return new ApiResult.SUCCESS(n.f17980a, CommonCode.Companion);
    }
}
