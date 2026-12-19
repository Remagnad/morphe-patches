package com.honeyspace.common.utils;

import android.view.View;
import android.view.ViewConfiguration;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.common.utils.ViewExtensionKt$setLongPressTouchListener$2$onTouch$1", f = "ViewExtension.kt", i = {}, l = {111}, m = "invokeSuspend", n = {}, s = {})
public final class ViewExtensionKt$setLongPressTouchListener$2$onTouch$1 extends SuspendLambda implements e {
    final /* synthetic */ um.a $longClickHandler;
    final /* synthetic */ View $this_setLongPressTouchListener;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ViewExtensionKt$setLongPressTouchListener$2$onTouch$1(um.a aVar, View view, Continuation<? super ViewExtensionKt$setLongPressTouchListener$2$onTouch$1> continuation) {
        super(2, continuation);
        this.$longClickHandler = aVar;
        this.$this_setLongPressTouchListener = view;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new ViewExtensionKt$setLongPressTouchListener$2$onTouch$1(this.$longClickHandler, this.$this_setLongPressTouchListener, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            long longPressTimeout = ViewConfiguration.getLongPressTimeout();
            this.label = 1;
            if (DelayKt.delay(longPressTimeout, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        this.$longClickHandler.mo181invoke();
        this.$this_setLongPressTouchListener.setPressed(false);
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((ViewExtensionKt$setLongPressTouchListener$2$onTouch$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
