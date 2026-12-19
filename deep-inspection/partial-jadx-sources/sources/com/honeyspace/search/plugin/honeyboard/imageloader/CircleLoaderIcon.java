package com.honeyspace.search.plugin.honeyboard.imageloader;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Shader;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.media.ThumbnailUtils;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class CircleLoaderIcon implements LoaderIcon {
    private final UriLoaderIcon loaderIcon;

    public CircleLoaderIcon(UriLoaderIcon uriLoaderIcon) {
        k.m(uriLoaderIcon, "loaderIcon");
        this.loaderIcon = uriLoaderIcon;
    }

    private final Bitmap getCircularBitmap(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        if (width > height) {
            width = height;
        }
        Bitmap bitmapExtractThumbnail = ThumbnailUtils.extractThumbnail(bitmap, width, width);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmapExtractThumbnail.getWidth(), bitmapExtractThumbnail.getHeight(), Bitmap.Config.ARGB_8888);
        k.l(bitmapCreateBitmap, "createBitmap(\n          …onfig.ARGB_8888\n        )");
        Paint paint = new Paint();
        paint.setAntiAlias(true);
        Shader.TileMode tileMode = Shader.TileMode.CLAMP;
        paint.setShader(new BitmapShader(bitmap, tileMode, tileMode));
        int height2 = bitmapCreateBitmap.getHeight();
        int width2 = bitmapCreateBitmap.getWidth();
        Rect rect = new Rect(0, 0, width2, height2);
        float fHeight = rect.height() / 2.0f;
        float fWidth = rect.width() / 2.0f;
        if (fHeight > fWidth) {
            fHeight = fWidth;
        }
        new Canvas(bitmapCreateBitmap).drawCircle(width2 / 2.0f, height2 / 2.0f, fHeight, paint);
        return bitmapCreateBitmap;
    }

    @Override // com.honeyspace.search.plugin.honeyboard.imageloader.LoaderIcon
    public Drawable getDrawable(Context context) {
        k.m(context, "context");
        Bitmap bitmapFromDrawable = new IconMaker().getBitmapFromDrawable(this.loaderIcon.getDrawable(context));
        if (bitmapFromDrawable != null) {
            return new BitmapDrawable(context.getResources(), getCircularBitmap(bitmapFromDrawable));
        }
        return null;
    }

    @Override // com.honeyspace.search.plugin.honeyboard.imageloader.LoaderIcon
    public String getUid() {
        return this.loaderIcon.getUid();
    }
}
