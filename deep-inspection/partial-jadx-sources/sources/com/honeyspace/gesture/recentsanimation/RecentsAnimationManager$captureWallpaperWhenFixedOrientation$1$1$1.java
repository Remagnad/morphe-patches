package com.honeyspace.gesture.recentsanimation;

import android.graphics.Bitmap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1$1$1", f = "RecentsAnimationManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1$1$1 extends SuspendLambda implements e {
    final /* synthetic */ Bitmap $it;
    int label;
    final /* synthetic */ RecentsAnimationManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1$1$1(RecentsAnimationManager recentsAnimationManager, Bitmap bitmap, Continuation<? super RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1$1$1> continuation) {
        super(2, continuation);
        this.this$0 = recentsAnimationManager;
        this.$it = bitmap;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1$1$1(this.this$0, this.$it, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        this.this$0.capturedWallpaper = this.$it;
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1$1$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
