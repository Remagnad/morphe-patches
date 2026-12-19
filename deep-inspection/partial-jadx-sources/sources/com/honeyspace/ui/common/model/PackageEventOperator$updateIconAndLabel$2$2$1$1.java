package com.honeyspace.ui.common.model;

import android.graphics.Bitmap;
import com.honeyspace.common.Rune;
import com.honeyspace.sdk.source.entity.AppItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.model.PackageEventOperator$updateIconAndLabel$2$2$1$1", f = "PackageEventOperator.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class PackageEventOperator$updateIconAndLabel$2$2$1$1 extends SuspendLambda implements e {
    final /* synthetic */ AppItem $appItem;
    final /* synthetic */ Bitmap $icon;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PackageEventOperator$updateIconAndLabel$2$2$1$1(AppItem appItem, Bitmap bitmap, Continuation<? super PackageEventOperator$updateIconAndLabel$2$2$1$1> continuation) {
        super(2, continuation);
        this.$appItem = appItem;
        this.$icon = bitmap;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new PackageEventOperator$updateIconAndLabel$2$2$1$1(this.$appItem, this.$icon, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        if (!Rune.Companion.getSUPPORT_FOLDER_ICON_CACHE()) {
            this.$appItem.setIconBySoftwareConfig(this.$icon.copy(Bitmap.Config.ARGB_8888, true));
        }
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((PackageEventOperator$updateIconAndLabel$2$2$1$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
