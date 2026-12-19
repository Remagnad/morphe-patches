package com.honeyspace.search.plugin.honeyboard;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.widget.ImageView;
import com.honeyspace.search.plugin.honeyboard.imageloader.LoaderIcon;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.search.plugin.honeyboard.PluginHoneyBoardAdapter$loadImage$1$1", f = "PluginHoneyBoardAdapter.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class PluginHoneyBoardAdapter$loadImage$1$1 extends SuspendLambda implements e {
    final /* synthetic */ LoaderIcon $icon;
    final /* synthetic */ ImageView $view;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PluginHoneyBoardAdapter$loadImage$1$1(LoaderIcon loaderIcon, ImageView imageView, Continuation<? super PluginHoneyBoardAdapter$loadImage$1$1> continuation) {
        super(2, continuation);
        this.$icon = loaderIcon;
        this.$view = imageView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new PluginHoneyBoardAdapter$loadImage$1$1(this.$icon, this.$view, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        LoaderIcon loaderIcon = this.$icon;
        if (loaderIcon != null) {
            final ImageView imageView = this.$view;
            Context context = imageView.getContext();
            k.l(context, "view.context");
            final Drawable drawable = loaderIcon.getDrawable(context);
            imageView.post(new Runnable() { // from class: com.honeyspace.search.plugin.honeyboard.c
                @Override // java.lang.Runnable
                public final void run() {
                    imageView.setImageDrawable(drawable);
                }
            });
        }
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((PluginHoneyBoardAdapter$loadImage$1$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
