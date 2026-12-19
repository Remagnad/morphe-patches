package com.honeyspace.common.utils;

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

/* JADX INFO: loaded from: classes.dex */
public final class NavigationSizeSource$2$receiver$1 extends k implements e {
    final /* synthetic */ NavigationSizeSource this$0;

    /* JADX INFO: renamed from: com.honeyspace.common.utils.NavigationSizeSource$2$receiver$1$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.utils.NavigationSizeSource$2$receiver$1$1", f = "NavigationSizeSource.kt", i = {0, 0, 1}, l = {117, 118, 119}, m = "invokeSuspend", n = {"infoWithoutScale", "navibarHeight", "navibarHeight"}, s = {"I$0", "I$1", "I$0"})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int I$0;
        int I$1;
        Object L$0;
        int label;
        final /* synthetic */ NavigationSizeSource this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(NavigationSizeSource navigationSizeSource, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.this$0 = navigationSizeSource;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.this$0, continuation);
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
            mm.k kVarLoadGestureBarHeight = this.this$0.loadGestureBarHeight();
            NavigationSizeSource navigationSizeSource3 = this.this$0;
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
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public NavigationSizeSource$2$receiver$1(NavigationSizeSource navigationSizeSource) {
        super(2);
        this.this$0 = navigationSizeSource;
    }

    @Override // um.e
    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        invoke((Context) obj, (Intent) obj2);
        return n.f17980a;
    }

    public final void invoke(Context context, Intent intent) {
        gi.k.m(context, "<anonymous parameter 0>");
        gi.k.m(intent, "<anonymous parameter 1>");
        BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, null, null, new AnonymousClass1(this.this$0, null), 3, null);
    }
}
