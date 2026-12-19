package com.honeyspace.ui.common.iconview;

import android.content.pm.ShortcutInfo;
import android.graphics.drawable.Drawable;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.iconview.DeepShortcutIconSupplier$updateIcon$1$baseIcon$1", f = "DeepShortcutIconSupplier.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class DeepShortcutIconSupplier$updateIcon$1$baseIcon$1 extends SuspendLambda implements e {
    final /* synthetic */ ShortcutInfo $shortcutInfo;
    int label;
    final /* synthetic */ DeepShortcutIconSupplier this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DeepShortcutIconSupplier$updateIcon$1$baseIcon$1(DeepShortcutIconSupplier deepShortcutIconSupplier, ShortcutInfo shortcutInfo, Continuation<? super DeepShortcutIconSupplier$updateIcon$1$baseIcon$1> continuation) {
        super(2, continuation);
        this.this$0 = deepShortcutIconSupplier;
        this.$shortcutInfo = shortcutInfo;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new DeepShortcutIconSupplier$updateIcon$1$baseIcon$1(this.this$0, this.$shortcutInfo, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        return this.this$0.getBaseIcon(this.$shortcutInfo);
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Drawable> continuation) {
        return ((DeepShortcutIconSupplier$updateIcon$1$baseIcon$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
