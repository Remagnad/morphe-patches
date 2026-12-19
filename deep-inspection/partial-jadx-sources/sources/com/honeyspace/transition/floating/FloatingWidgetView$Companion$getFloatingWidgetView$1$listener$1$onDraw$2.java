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
@DebugMetadata(c = "com.honeyspace.transition.floating.FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1$onDraw$2", f = "FloatingWidgetView.kt", i = {}, l = {343}, m = "invokeSuspend", n = {}, s = {})
public final class FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1$onDraw$2 extends SuspendLambda implements e {
    final /* synthetic */ RectF $newPosition;
    final /* synthetic */ FloatingWidgetView $view;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1$onDraw$2(FloatingWidgetView floatingWidgetView, RectF rectF, Continuation<? super FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1$onDraw$2> continuation) {
        super(2, continuation);
        this.$view = floatingWidgetView;
        this.$newPosition = rectF;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1$onDraw$2(this.$view, this.$newPosition, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableStateFlow mutableStateFlow = this.$view._finalPosition;
            RectF rectF = this.$newPosition;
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
        return ((FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1$onDraw$2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
