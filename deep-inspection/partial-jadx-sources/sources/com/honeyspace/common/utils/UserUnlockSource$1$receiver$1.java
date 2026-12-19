package com.honeyspace.common.utils;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;
import um.e;
import um.f;

/* JADX INFO: loaded from: classes.dex */
public final class UserUnlockSource$1$receiver$1 extends k implements f {
    final /* synthetic */ UserUnlockSource this$0;

    /* JADX INFO: renamed from: com.honeyspace.common.utils.UserUnlockSource$1$receiver$1$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.utils.UserUnlockSource$1$receiver$1$1", f = "UserUnlockSource.kt", i = {}, l = {35}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;
        final /* synthetic */ UserUnlockSource this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(UserUnlockSource userUnlockSource, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.this$0 = userUnlockSource;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.this$0, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableStateFlow mutableStateFlow = this.this$0._userUnlocked;
                Boolean boolBoxBoolean = Boxing.boxBoolean(true);
                this.label = 1;
                if (mutableStateFlow.emit(boolBoxBoolean, this) == coroutine_suspended) {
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

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public UserUnlockSource$1$receiver$1(UserUnlockSource userUnlockSource) {
        super(3);
        this.this$0 = userUnlockSource;
    }

    @Override // um.f
    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        invoke((Context) obj, (Intent) obj2, (BroadcastReceiver) obj3);
        return n.f17980a;
    }

    public final void invoke(Context context, Intent intent, BroadcastReceiver broadcastReceiver) {
        gi.k.m(context, "<anonymous parameter 0>");
        gi.k.m(intent, "<anonymous parameter 1>");
        gi.k.m(broadcastReceiver, "receiver");
        BuildersKt__Builders_commonKt.launch$default(this.this$0.applicationScope, null, null, new AnonymousClass1(this.this$0, null), 3, null);
        this.this$0.context.unregisterReceiver(broadcastReceiver);
    }
}
