package com.honeyspace.transition;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.transition.ShellAnimationRunner$onAnimationStart$r$1$2$1", f = "ShellAnimationRunner.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class ShellAnimationRunner$onAnimationStart$r$1$2$1 extends SuspendLambda implements um.e {
    int label;
    final /* synthetic */ ShellAnimationRunner this$0;

    /* JADX INFO: renamed from: com.honeyspace.transition.ShellAnimationRunner$onAnimationStart$r$1$2$1$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements um.a {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(0);
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m121invoke() {
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m121invoke();
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.ShellAnimationRunner$onAnimationStart$r$1$2$1$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements um.a {
        public static final AnonymousClass2 INSTANCE = new AnonymousClass2();

        public AnonymousClass2() {
            super(0);
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m122invoke() {
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m122invoke();
            return n.f17980a;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ShellAnimationRunner$onAnimationStart$r$1$2$1(ShellAnimationRunner shellAnimationRunner, Continuation<? super ShellAnimationRunner$onAnimationStart$r$1$2$1> continuation) {
        super(2, continuation);
        this.this$0 = shellAnimationRunner;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new ShellAnimationRunner$onAnimationStart$r$1$2$1(this.this$0, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        this.this$0.endCallback.mo181invoke();
        this.this$0.startCallback = AnonymousClass1.INSTANCE;
        this.this$0.endCallback = AnonymousClass2.INSTANCE;
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((ShellAnimationRunner$onAnimationStart$r$1$2$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
