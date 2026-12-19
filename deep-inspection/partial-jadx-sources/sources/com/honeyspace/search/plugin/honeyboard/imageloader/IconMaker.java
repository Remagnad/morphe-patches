package com.honeyspace.search.plugin.honeyboard.imageloader;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.util.Log;
import c9.w0;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class IconMaker {
    private final int SEM_ICON_MASK_SQUIRCLE = 16;
    private final int SEM_ICON_MASK_COLORTHEME = 32;

    /* JADX INFO: renamed from: com.honeyspace.search.plugin.honeyboard.imageloader.IconMaker$getDrawable$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.search.plugin.honeyboard.imageloader.IconMaker$getDrawable$1", f = "IconMaker.kt", i = {}, l = {26}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ Bitmap $bitmap;
        final /* synthetic */ Context $context;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(Context context, Bitmap bitmap, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$context = context;
            this.$bitmap = bitmap;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = IconMaker.this.new AnonymousClass1(this.$context, this.$bitmap, continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            try {
                if (i6 == 0) {
                    a.l0(obj);
                    FlowCollector flowCollector = (FlowCollector) this.L$0;
                    Drawable drawableFromBitmap = IconMaker.this.getDrawableFromBitmap(this.$context, this.$bitmap);
                    this.label = 1;
                    if (flowCollector.emit(drawableFromBitmap, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i6 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    a.l0(obj);
                }
            } catch (Exception unused) {
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(FlowCollector<? super Drawable> flowCollector, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(flowCollector, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.search.plugin.honeyboard.imageloader.IconMaker$getDrawable$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.search.plugin.honeyboard.imageloader.IconMaker$getDrawable$2", f = "IconMaker.kt", i = {}, l = {41}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        final /* synthetic */ Context $context;
        final /* synthetic */ int $iconType;
        final /* synthetic */ String $mimeType;
        final /* synthetic */ Uri $uri;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(Context context, Uri uri, int i6, String str, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$context = context;
            this.$uri = uri;
            this.$iconType = i6;
            this.$mimeType = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = IconMaker.this.new AnonymousClass2(this.$context, this.$uri, this.$iconType, this.$mimeType, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            try {
                if (i6 == 0) {
                    a.l0(obj);
                    FlowCollector flowCollector = (FlowCollector) this.L$0;
                    Drawable drawableFromUri = IconMaker.this.getDrawableFromUri(this.$context, this.$uri, this.$iconType, this.$mimeType);
                    this.label = 1;
                    if (flowCollector.emit(drawableFromUri, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i6 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    a.l0(obj);
                }
            } catch (Exception | mm.e unused) {
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(FlowCollector<? super Drawable> flowCollector, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(flowCollector, continuation)).invokeSuspend(n.f17980a);
        }
    }

    private final IconAndLabel getActivityIconAndLabelFromPackageManager(PackageManager packageManager, w0 w0Var) {
        Bitmap bitmapFromDrawable = getBitmapFromDrawable(packageManager.semGetActivityIconForIconTray(new ComponentName(w0Var.d(), w0Var.a()), this.SEM_ICON_MASK_SQUIRCLE | this.SEM_ICON_MASK_COLORTHEME));
        CharSequence charSequenceLoadLabel = packageManager.getActivityInfo(new ComponentName(w0Var.d(), w0Var.a()), 0).loadLabel(packageManager);
        k.l(charSequenceLoadLabel, "it");
        return new IconAndLabel(bitmapFromDrawable, charSequenceLoadLabel);
    }

    private final IconAndLabel getApplicationIconAndLabelFromPackageManager(PackageManager packageManager, w0 w0Var) {
        Bitmap bitmapFromDrawable = getBitmapFromDrawable(packageManager.semGetApplicationIconForIconTray(w0Var.d(), this.SEM_ICON_MASK_SQUIRCLE | this.SEM_ICON_MASK_COLORTHEME));
        CharSequence applicationLabel = packageManager.getApplicationLabel(packageManager.getApplicationInfo(w0Var.d(), 0));
        k.l(applicationLabel, "it");
        return new IconAndLabel(bitmapFromDrawable, applicationLabel);
    }

    public static /* synthetic */ Flow getDrawable$default(IconMaker iconMaker, Context context, Uri uri, int i6, String str, int i10, Object obj) {
        if ((i10 & 8) != 0) {
            str = null;
        }
        return iconMaker.getDrawable(context, uri, i6, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Drawable getDrawableFromBitmap(Context context, Bitmap bitmap) {
        if (bitmap != null) {
            return new BitmapDrawable(context.getResources(), bitmap);
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Drawable getDrawableFromUri(Context context, Uri uri, int i6, String str) {
        return i6 == 4 ? new CircleLoaderIcon(new UriLoaderIcon(uri, str)).getDrawable(context) : new UriLoaderIcon(uri, str).getDrawable(context);
    }

    public final Bitmap getBitmapFromDrawable(Drawable drawable) {
        if (drawable == null) {
            return null;
        }
        try {
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
            k.l(bitmapCreateBitmap, "createBitmap(\n          …g.ARGB_8888\n            )");
            Canvas canvas = new Canvas(bitmapCreateBitmap);
            drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
            drawable.draw(canvas);
            return bitmapCreateBitmap;
        } catch (Exception e3) {
            Log.i("getBitmapFromDrawable", e3.toString());
            return null;
        }
    }

    public final Flow<Drawable> getDrawable(Context context, Bitmap bitmap) {
        k.m(context, "context");
        return FlowKt.flow(new AnonymousClass1(context, bitmap, null));
    }

    public final Flow<Drawable> getDrawable(Context context, Uri uri, int i6, String str) {
        k.m(context, "context");
        k.m(uri, "uri");
        return FlowKt.flow(new AnonymousClass2(context, uri, i6, str, null));
    }
}
