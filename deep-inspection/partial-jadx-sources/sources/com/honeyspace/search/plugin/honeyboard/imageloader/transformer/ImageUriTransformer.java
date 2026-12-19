package com.honeyspace.search.plugin.honeyboard.imageloader.transformer;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.ImageDecoder;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.util.Log;
import gi.k;
import java.io.InputStream;
import k9.c;

/* JADX INFO: loaded from: classes.dex */
public final class ImageUriTransformer extends BitmapTransformer {
    private final String TAG = "ImageUriTransformer";

    private final Bitmap getBitmapByDecoder(Context context, Uri uri, int i6, int i10, Rect rect) {
        try {
            Drawable drawableDecodeDrawable = ImageDecoder.decodeDrawable(ImageDecoder.createSource(context.getContentResolver(), uri), new a(rect, i6, i10, 0));
            k.l(drawableDecodeDrawable, "decodeDrawable(\n        …OR_SOFTWARE\n            }");
            if (drawableDecodeDrawable instanceof BitmapDrawable) {
                return ((BitmapDrawable) drawableDecodeDrawable).getBitmap();
            }
            return null;
        } catch (Exception unused) {
            Log.d(getTAG(), "getBitmapByDecoder: crop error");
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getBitmapByDecoder$lambda$4(Rect rect, int i6, int i10, ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
        k.m(imageDecoder, "decoder");
        k.m(imageInfo, "<anonymous parameter 1>");
        k.m(source, "<anonymous parameter 2>");
        if (rect != null) {
            imageDecoder.setCrop(rect);
        } else if (i6 > 0 && i10 > 0) {
            imageDecoder.setTargetSize(i6, i10);
        }
        imageDecoder.setAllocator(1);
    }

    private final Bitmap getCroppedBitmap(Bitmap bitmap, int i6, int i10) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        if (height <= width) {
            if (height <= i10) {
                i10 = height;
            }
            i6 = i10;
        } else if (width <= i6) {
            i6 = width;
        }
        int i11 = i6 >> 1;
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap, (width >> 1) - i11, (height >> 1) - i11, i6, i6);
        k.l(bitmapCreateBitmap, "createBitmap(\n          …    pivotOffset\n        )");
        if (!k.d(bitmap, bitmapCreateBitmap)) {
            bitmap.recycle();
        }
        return bitmapCreateBitmap;
    }

    @Override // com.honeyspace.search.plugin.honeyboard.imageloader.transformer.BitmapTransformer
    public String getTAG() {
        return this.TAG;
    }

    @Override // com.honeyspace.search.plugin.honeyboard.imageloader.transformer.BitmapTransformer
    public Bitmap transformerBitmap(Context context, Uri uri, int i6, int i10, Rect rect) {
        k.m(context, "context");
        k.m(uri, "uri");
        BitmapFactory.Options options = new BitmapFactory.Options();
        try {
            InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
            if (inputStreamOpenInputStream != null) {
                try {
                    options.inJustDecodeBounds = true;
                    BitmapFactory.decodeStream(inputStreamOpenInputStream, null, options);
                    c.l(inputStreamOpenInputStream, null);
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        c.l(inputStreamOpenInputStream, th2);
                        throw th3;
                    }
                }
            }
        } catch (Exception unused) {
            Log.d("ImageUriTransformer", "transformerBitmap: decode error");
        }
        int i11 = options.outWidth;
        if (i11 > i6 || options.outHeight > i10) {
            options.inSampleSize = calculateInSampleSize(i11, options.outHeight, i6, i10);
        }
        try {
            InputStream inputStreamOpenInputStream2 = context.getContentResolver().openInputStream(uri);
            if (inputStreamOpenInputStream2 != null) {
                try {
                    options.inJustDecodeBounds = false;
                    Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpenInputStream2, null, options);
                    if (bitmapDecodeStream != null && rect != null) {
                        bitmapDecodeStream = getCroppedBitmap(bitmapDecodeStream, rect.width(), rect.height());
                    }
                    if (bitmapDecodeStream != null) {
                        bitmapDecodeStream = setRotation(bitmapDecodeStream, getOrientation(context, uri));
                    }
                    c.l(inputStreamOpenInputStream2, null);
                    return bitmapDecodeStream;
                } catch (Throwable th4) {
                    try {
                        throw th4;
                    } catch (Throwable th5) {
                        c.l(inputStreamOpenInputStream2, th4);
                        throw th5;
                    }
                }
            }
        } catch (Exception unused2) {
            Log.d("ImageUriTransformer", "transformerBitmap: transform error");
        }
        Bitmap bitmapByDecoder = getBitmapByDecoder(context, uri, i6, i10, rect);
        if (bitmapByDecoder != null) {
            return bitmapByDecoder;
        }
        try {
            InputStream inputStreamOpenInputStream3 = context.getContentResolver().openInputStream(uri);
            if (inputStreamOpenInputStream3 != null) {
                try {
                    Drawable drawableCreateFromStream = Drawable.createFromStream(inputStreamOpenInputStream3, uri.getLastPathSegment());
                    if (drawableCreateFromStream instanceof BitmapDrawable) {
                        Bitmap bitmap = ((BitmapDrawable) drawableCreateFromStream).getBitmap();
                        c.l(inputStreamOpenInputStream3, null);
                        return bitmap;
                    }
                    c.l(inputStreamOpenInputStream3, null);
                } catch (Throwable th6) {
                    try {
                        throw th6;
                    } catch (Throwable th7) {
                        c.l(inputStreamOpenInputStream3, th6);
                        throw th7;
                    }
                }
                Log.d("ImageUriTransformer", "transformerBitmap: create error");
            }
        } catch (Exception unused3) {
            Log.d("ImageUriTransformer", "transformerBitmap: create error");
        }
        return null;
    }
}
