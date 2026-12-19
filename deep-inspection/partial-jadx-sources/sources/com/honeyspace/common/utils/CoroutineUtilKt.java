package com.honeyspace.common.utils;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.DebugProbesKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CancellableContinuation;
import kotlinx.coroutines.CancellableContinuationImpl;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class CoroutineUtilKt {

    /* JADX INFO: renamed from: com.honeyspace.common.utils.CoroutineUtilKt$callOnCancellation$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.utils.CoroutineUtilKt$callOnCancellation$1", f = "CoroutineUtil.kt", i = {}, l = {37}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ um.a $handler;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(um.a aVar, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$handler = aVar;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$handler, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                um.a aVar = this.$handler;
                this.L$0 = aVar;
                this.label = 1;
                CancellableContinuationImpl cancellableContinuationImpl = new CancellableContinuationImpl(IntrinsicsKt.intercepted(this), 1);
                cancellableContinuationImpl.initCancellability();
                cancellableContinuationImpl.invokeOnCancellation(new CoroutineUtilKt$callOnCancellation$1$1$1(aVar));
                Object result = cancellableContinuationImpl.getResult();
                if (result == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                    DebugProbesKt.probeCoroutineSuspended(this);
                }
                if (result == coroutine_suspended) {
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

    public static final Object awaitEnd(Animator animator, Continuation<? super n> continuation) {
        final CancellableContinuationImpl cancellableContinuationImpl = new CancellableContinuationImpl(IntrinsicsKt.intercepted(continuation), 1);
        cancellableContinuationImpl.initCancellability();
        animator.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.common.utils.CoroutineUtilKt$awaitEnd$2$listener$1
            private boolean endedSuccessfully = true;

            public final boolean getEndedSuccessfully() {
                return this.endedSuccessfully;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator2) {
                k.m(animator2, "animator");
                this.endedSuccessfully = false;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator2) {
                k.m(animator2, "animator");
                animator2.removeListener(this);
                boolean z2 = this.endedSuccessfully;
                CancellableContinuation<n> cancellableContinuation = cancellableContinuationImpl;
                if (z2) {
                    cancellableContinuation.resumeWith(n.f17980a);
                } else {
                    CancellableContinuation.DefaultImpls.cancel$default(cancellableContinuation, null, 1, null);
                }
            }

            public final void setEndedSuccessfully(boolean z2) {
                this.endedSuccessfully = z2;
            }
        });
        cancellableContinuationImpl.invokeOnCancellation(new CoroutineUtilKt$awaitEnd$2$1(animator));
        Object result = cancellableContinuationImpl.getResult();
        if (result == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            DebugProbesKt.probeCoroutineSuspended(continuation);
        }
        return result == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? result : n.f17980a;
    }

    public static final Job callOnCancellation(CoroutineScope coroutineScope, um.a aVar) {
        k.m(coroutineScope, "<this>");
        k.m(aVar, "handler");
        return BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(aVar, null), 3, null);
    }
}
