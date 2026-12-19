package com.honeyspace.search.plugin.honeyboard.imageloader.transformer;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.media.ExifInterface;
import android.net.Uri;
import android.support.v4.media.e;
import android.util.Log;
import com.honeyspace.gesture.motiondetector.GestureMotionDetector;
import gi.k;
import java.io.InputStream;
import k9.c;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public abstract class BitmapTransformer implements DrawableTransformer {
    public static final int BITMAP_LONG_RATIO = 8;
    public static final Companion Companion = new Companion(null);
    public static final int LIMIT_HEIGHT = 1000;
    public static final int LIMIT_WIDTH = 1000;
    private final String TAG = "BitmapTransformer";

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    private final Bitmap getResizedBitmap(Bitmap bitmap, int i6, int i10) {
        Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmap, i6, i10, true);
        k.l(bitmapCreateScaledBitmap, "createScaledBitmap(oldBi…ewWidth, newHeight, true)");
        if (!k.d(bitmapCreateScaledBitmap, bitmap)) {
            bitmap.recycle();
        }
        return bitmapCreateScaledBitmap;
    }

    private final BitmapFactory.Options getSourceImageSize(Context context, Uri uri) {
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
            e.y("sample size error: ", uri.getAuthority(), getTAG());
        }
        return options;
    }

    public final int calculateInSampleSize(int i6, int i10, int i11, int i12) {
        int i13 = 1;
        if (i6 > i11 || i10 > i12) {
            while (i6 >= i11 && i10 >= i12) {
                i6 /= 2;
                i10 /= 2;
                i13 *= 2;
            }
        }
        return i13;
    }

    public final Rect getCropInfo(int i6, int i10) {
        if (!(i10 / i6 > 8 || i6 / i10 > 8)) {
            return null;
        }
        if (i10 > i6) {
            Integer numValueOf = Integer.valueOf(Math.min(i6, 1000));
            int i11 = i10 >> 1;
            return new Rect(0, i11 - numValueOf.intValue(), numValueOf.intValue(), numValueOf.intValue() + i11);
        }
        Integer numValueOf2 = Integer.valueOf(Math.min(i10, 1000));
        int i12 = i6 >> 1;
        return new Rect(i12 - numValueOf2.intValue(), 0, numValueOf2.intValue() + i12, numValueOf2.intValue());
    }

    public final int getOrientation(Context context, Uri uri) {
        k.m(context, "context");
        k.m(uri, "imageUri");
        int i6 = 0;
        try {
            InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
            if (inputStreamOpenInputStream != null) {
                try {
                    int attributeInt = new ExifInterface(inputStreamOpenInputStream).getAttributeInt("Orientation", 1);
                    if (attributeInt == 3) {
                        i6 = GestureMotionDetector.DEGREE_180;
                    } else if (attributeInt == 6) {
                        i6 = 90;
                    } else if (attributeInt == 8) {
                        i6 = 270;
                    }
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
        } catch (Exception e3) {
            Log.i(getTAG(), "getOrientation: " + e3);
        }
        return i6;
    }

    public String getTAG() {
        return this.TAG;
    }

    public final Bitmap setRotation(Bitmap bitmap, int i6) {
        k.m(bitmap, "bitmap");
        if (i6 <= 0) {
            return bitmap;
        }
        Matrix matrix = new Matrix();
        matrix.postRotate(i6);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap, 0, 0, bitmap.getWidth(), bitmap.getHeight(), matrix, true);
        k.l(bitmapCreateBitmap, "createBitmap(bitmap, 0, …map.height, matrix, true)");
        if (!k.d(bitmapCreateBitmap, bitmap)) {
            bitmap.recycle();
        }
        return bitmapCreateBitmap;
    }

    @Override // com.honeyspace.search.plugin.honeyboard.imageloader.transformer.DrawableTransformer
    public Drawable transformer(Context context, Uri uri) {
        int i6;
        int i10;
        Rect rect;
        int height;
        k.m(context, "context");
        k.m(uri, "uri");
        BitmapFactory.Options sourceImageSize = getSourceImageSize(context, uri);
        int i11 = sourceImageSize.outWidth;
        int i12 = sourceImageSize.outHeight;
        int width = 1000;
        if (i11 <= 0 || i12 <= 0) {
            i6 = i12;
            i10 = i11;
            rect = null;
        } else {
            Rect cropInfo = getCropInfo(i11, i12);
            int iCalculateInSampleSize = calculateInSampleSize(i11, i12, 1000, 1000);
            i6 = i12 / iCalculateInSampleSize;
            i10 = i11 / iCalculateInSampleSize;
            rect = cropInfo;
        }
        Bitmap bitmapTransformerBitmap = transformerBitmap(context, uri, i10, i6, rect);
        if (bitmapTransformerBitmap == null) {
            return null;
        }
        if (bitmapTransformerBitmap.getWidth() > 1000 || bitmapTransformerBitmap.getHeight() > 1000) {
            if (bitmapTransformerBitmap.getWidth() > bitmapTransformerBitmap.getHeight()) {
                height = (bitmapTransformerBitmap.getHeight() * 1000) / bitmapTransformerBitmap.getWidth();
            } else {
                width = (bitmapTransformerBitmap.getWidth() * 1000) / bitmapTransformerBitmap.getHeight();
                height = 1000;
            }
            bitmapTransformerBitmap = getResizedBitmap(bitmapTransformerBitmap, width, height);
        }
        return new BitmapDrawable(context.getResources(), bitmapTransformerBitmap);
    }

    public abstract Bitmap transformerBitmap(Context context, Uri uri, int i6, int i10, Rect rect);
}
