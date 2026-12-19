package com.honeyspace.ui.common.util;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.view.View;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.ui.common.R;
import gi.k;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import n0.g;

/* JADX INFO: loaded from: classes2.dex */
public final class BitmapUtils {
    private static final int DEFAULT_ICON_SIZE = 100;
    private static final float GRAY_FILTER_DISABLE_ALPHA = 1.0f;
    private static final float GRAY_FILTER_DISABLE_BRIGHTNESS = 0.5f;
    private static final float GRAY_FILTER_SATURATION = 0.0f;
    public static final BitmapUtils INSTANCE = new BitmapUtils();
    private static final mm.d defaultIconDrawable$delegate = k.G(BitmapUtils$defaultIconDrawable$2.INSTANCE);

    private BitmapUtils() {
    }

    public static /* synthetic */ Bitmap convertToDimBitmap$default(BitmapUtils bitmapUtils, Context context, Drawable drawable, int i6, int i10, int i11, Object obj) {
        if ((i11 & 4) != 0) {
            i6 = drawable.getIntrinsicWidth();
        }
        if ((i11 & 8) != 0) {
            i10 = drawable.getIntrinsicHeight();
        }
        return bitmapUtils.convertToDimBitmap(context, drawable, i6, i10);
    }

    public static /* synthetic */ Bitmap convertToGrayBitmap$default(BitmapUtils bitmapUtils, Drawable drawable, int i6, int i10, int i11, Object obj) {
        if ((i11 & 2) != 0) {
            i6 = drawable.getIntrinsicWidth();
        }
        if ((i11 & 4) != 0) {
            i10 = drawable.getIntrinsicHeight();
        }
        return bitmapUtils.convertToGrayBitmap(drawable, i6, i10);
    }

    private final Drawable getDefaultIconDrawable() {
        return (Drawable) defaultIconDrawable$delegate.getValue();
    }

    public final Bitmap convertToDimBitmap(Context context, Drawable drawable, int i6, int i10) {
        Bitmap bitmapCopy;
        k.m(context, "context");
        k.m(drawable, SALoggingUtils.SA_SOURCE);
        if (drawable.getIntrinsicWidth() <= 0) {
            i6 = 100;
        }
        if (drawable.getIntrinsicHeight() <= 0) {
            i10 = 100;
        }
        try {
            bitmapCopy = k9.a.v0(drawable, i6, i10, 4).copy(Bitmap.Config.ARGB_8888, true);
        } catch (Exception unused) {
            Drawable defaultIconDrawable = getDefaultIconDrawable();
            bitmapCopy = defaultIconDrawable != null ? k9.a.v0(defaultIconDrawable, i6, i10, 4).copy(Bitmap.Config.ARGB_8888, true) : null;
        }
        k.k(bitmapCopy, "null cannot be cast to non-null type android.graphics.Bitmap");
        Paint paint = new Paint();
        paint.setColorFilter(getDimFilter(context));
        new Canvas(bitmapCopy).drawBitmap(bitmapCopy, 0.0f, 0.0f, paint);
        return bitmapCopy;
    }

    public final Bitmap convertToGrayBitmap(Drawable drawable, int i6, int i10) {
        Bitmap bitmapCopy;
        k.m(drawable, SALoggingUtils.SA_SOURCE);
        if (drawable.getIntrinsicWidth() <= 0) {
            i6 = 100;
        }
        if (drawable.getIntrinsicHeight() <= 0) {
            i10 = 100;
        }
        try {
            bitmapCopy = k9.a.v0(drawable, i6, i10, 4).copy(Bitmap.Config.ARGB_8888, true);
        } catch (Exception unused) {
            Drawable defaultIconDrawable = getDefaultIconDrawable();
            bitmapCopy = defaultIconDrawable != null ? k9.a.v0(defaultIconDrawable, i6, i10, 4).copy(Bitmap.Config.ARGB_8888, true) : null;
        }
        k.k(bitmapCopy, "null cannot be cast to non-null type android.graphics.Bitmap");
        Paint paint = new Paint();
        paint.setColorFilter(getGrayFilter());
        new Canvas(bitmapCopy).drawBitmap(bitmapCopy, 0.0f, 0.0f, paint);
        return bitmapCopy;
    }

    public final Bitmap createColoredBitmap(Resources resources, int i6, int i10) {
        k.m(resources, "resources");
        Bitmap bitmapDecodeResource = BitmapFactory.decodeResource(resources, i6);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmapDecodeResource.getWidth(), bitmapDecodeResource.getHeight(), Bitmap.Config.ARGB_8888);
        bitmapCreateBitmap.setDensity(bitmapDecodeResource.getDensity());
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        Bitmap bitmapExtractAlpha = bitmapDecodeResource.extractAlpha();
        Paint paint = new Paint();
        paint.setColor(i10);
        canvas.drawBitmap(bitmapExtractAlpha, 0.0f, 0.0f, paint);
        bitmapDecodeResource.recycle();
        return bitmapCreateBitmap;
    }

    public final Bitmap drawableToBitmap(Drawable drawable) {
        k.m(drawable, "drawable");
        if (drawable instanceof BitmapDrawable) {
            BitmapDrawable bitmapDrawable = (BitmapDrawable) drawable;
            if (bitmapDrawable.getBitmap() != null) {
                Bitmap bitmap = bitmapDrawable.getBitmap();
                k.l(bitmap, "drawable.bitmap");
                return bitmap;
            }
        }
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
        k.l(bitmapCreateBitmap, "createBitmap(srcWidth, s… Bitmap.Config.ARGB_8888)");
        return bitmapCreateBitmap;
    }

    public final Bitmap getBitmapFromFile(File file) {
        k.m(file, "file");
        return BitmapFactory.decodeFile(file.getAbsolutePath());
    }

    public final ColorFilter getDimFilter(Context context) {
        k.m(context, "context");
        int i6 = R.color.restored_bg_color;
        Object obj = g.f17990a;
        return new PorterDuffColorFilter(o0.c.a(context, i6), PorterDuff.Mode.SRC_ATOP);
    }

    public final ColorFilter getGrayFilter() {
        ColorMatrix colorMatrix = new ColorMatrix();
        colorMatrix.setSaturation(0.0f);
        ColorMatrix colorMatrix2 = new ColorMatrix();
        float[] array = colorMatrix2.getArray();
        array[0] = 0.5f;
        array[6] = 0.5f;
        array[12] = 0.5f;
        array[4] = 127.5f;
        array[9] = 127.5f;
        array[14] = 127.5f;
        array[18] = 1.0f;
        colorMatrix.preConcat(colorMatrix2);
        return new ColorMatrixColorFilter(colorMatrix);
    }

    public final Bitmap outlineViewToBitmap(View view, Path path) {
        k.m(view, "view");
        k.m(path, "clipPath");
        if (view.getWidth() <= 0 || view.getHeight() <= 0) {
            return null;
        }
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(view.getWidth(), view.getHeight(), Bitmap.Config.ARGB_8888);
        view.draw(new Canvas(bitmapCreateBitmap));
        Bitmap bitmapCreateBitmap2 = Bitmap.createBitmap(view.getWidth(), view.getHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap2);
        canvas.clipPath(path);
        canvas.drawBitmap(bitmapCreateBitmap, 0.0f, 0.0f, (Paint) null);
        return bitmapCreateBitmap2;
    }

    public final void saveBitmapToPngFile(File file, Bitmap bitmap) throws IOException {
        k.m(file, "file");
        k.m(bitmap, "bitmap");
        try {
            file.createNewFile();
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            bitmap.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream);
            fileOutputStream.close();
        } catch (Exception unused) {
            file.delete();
        }
    }

    public final Bitmap viewToBitmap(View view) {
        k.m(view, "view");
        if (view.getWidth() <= 0 || view.getHeight() <= 0) {
            return null;
        }
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(view.getWidth(), view.getHeight(), Bitmap.Config.ARGB_8888);
        view.draw(new Canvas(bitmapCreateBitmap));
        return bitmapCreateBitmap;
    }
}
