package com.honeyspace.ui.common.model;

import android.content.pm.ShortcutInfo;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.model.ItemDataExtensionKt$toDeepShortcut$getShortcutInfo$2$1", f = "ItemDataExtension.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class ItemDataExtensionKt$toDeepShortcut$getShortcutInfo$2$1 extends SuspendLambda implements e {
    final /* synthetic */ ShortcutKey $it;
    final /* synthetic */ ShortcutDataSource $shortcutDataSource;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ItemDataExtensionKt$toDeepShortcut$getShortcutInfo$2$1(ShortcutDataSource shortcutDataSource, ShortcutKey shortcutKey, Continuation<? super ItemDataExtensionKt$toDeepShortcut$getShortcutInfo$2$1> continuation) {
        super(2, continuation);
        this.$shortcutDataSource = shortcutDataSource;
        this.$it = shortcutKey;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new ItemDataExtensionKt$toDeepShortcut$getShortcutInfo$2$1(this.$shortcutDataSource, this.$it, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        return this.$shortcutDataSource.getShortcutInfo(this.$it);
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ShortcutInfo> continuation) {
        return ((ItemDataExtensionKt$toDeepShortcut$getShortcutInfo$2$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
