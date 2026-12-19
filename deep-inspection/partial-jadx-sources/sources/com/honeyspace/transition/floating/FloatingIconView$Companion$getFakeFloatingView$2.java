package com.honeyspace.transition.floating;

import android.graphics.RectF;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.transition.floating.FloatingIconView$Companion$getFakeFloatingView$2", f = "FloatingIconView.kt", i = {}, l = {450}, m = "invokeSuspend", n = {}, s = {})
public final class FloatingIconView$Companion$getFakeFloatingView$2 extends SuspendLambda implements e {
    final /* synthetic */ RectF $positionOut;
    final /* synthetic */ FloatingIconView $view;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FloatingIconView$Companion$getFakeFloatingView$2(FloatingIconView floatingIconView, RectF rectF, Continuation<? super FloatingIconView$Companion$getFakeFloatingView$2> continuation) {
        super(2, continuation);
        this.$view = floatingIconView;
        this.$positionOut = rectF;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new FloatingIconView$Companion$getFakeFloatingView$2(this.$view, this.$positionOut, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableStateFlow mutableStateFlow = this.$view._finalPosition;
            RectF rectF = new RectF(this.$positionOut);
            this.label = 1;
            if (mutableStateFlow.emit(rectF, this) == coroutine_suspended) {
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
        return ((FloatingIconView$Companion$getFakeFloatingView$2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
