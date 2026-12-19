package com.honeyspace.ui.common.widget;

import android.view.View;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.widget.HoneyAppWidgetHostView$addView$1$1$1", f = "HoneyAppWidgetHostView.kt", i = {}, l = {301}, m = "invokeSuspend", n = {}, s = {})
public final class HoneyAppWidgetHostView$addView$1$1$1 extends SuspendLambda implements um.e {
    int label;
    final /* synthetic */ HoneyAppWidgetHostView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HoneyAppWidgetHostView$addView$1$1$1(HoneyAppWidgetHostView honeyAppWidgetHostView, Continuation<? super HoneyAppWidgetHostView$addView$1$1$1> continuation) {
        super(2, continuation);
        this.this$0 = honeyAppWidgetHostView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new HoneyAppWidgetHostView$addView$1$1$1(this.this$0, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.label = 1;
            if (DelayKt.delay(1000L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        View view = this.this$0.initialWidgetView;
        if (view != null) {
            view.setAlpha(1.0f);
        }
        HoneyAppWidgetHostView honeyAppWidgetHostView = this.this$0;
        honeyAppWidgetHostView.removeView(honeyAppWidgetHostView.cachedImageView);
        this.this$0.cachedImageView = null;
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((HoneyAppWidgetHostView$addView$1$1$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
