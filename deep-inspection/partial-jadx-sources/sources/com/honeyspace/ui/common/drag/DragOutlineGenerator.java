package com.honeyspace.ui.common.drag;

import android.graphics.Bitmap;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RectF;
import android.util.DisplayMetrics;
import com.honeyspace.common.constants.ParserConstants;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class DragOutlineGenerator {
    private static final float APP_WIDGET_OUTLINE_PADDING_WEIGHT = 4.0f;
    private static final int BLUR_MASK_RADIUS = 2;
    private static final int BRIGHT_OUTLINE_DRAW_COUNT_APP_ICON = 7;
    private static final int BRIGHT_OUTLINE_DRAW_COUNT_WIDGET = 3;
    private static final int DRAG_BITMAP_PADDING = 6;
    public static final DragOutlineGenerator INSTANCE = new DragOutlineGenerator();

    private DragOutlineGenerator() {
    }

    private final Bitmap calculateBlur(Bitmap bitmap, Paint paint, int[] iArr, BlurMaskFilter blurMaskFilter) {
        paint.setMaskFilter(blurMaskFilter);
        Bitmap bitmapExtractAlpha = bitmap.extractAlpha(paint, iArr);
        k.l(bitmapExtractAlpha, "srcDst.extractAlpha(blurPaint, innerBlurOffset)");
        return bitmapExtractAlpha;
    }

    private final Paint createPaint(int i6, boolean z2) {
        Paint paint = new Paint();
        paint.setFilterBitmap(true);
        paint.setAntiAlias(true);
        if (z2) {
            paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
        } else {
            paint.setColor(i6);
        }
        return paint;
    }

    private final Bitmap createScaledBitmap(Bitmap bitmap, DisplayMetrics displayMetrics) {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap.getScaledWidth(displayMetrics) + 6, bitmap.getScaledHeight(displayMetrics) + 6, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        canvas.drawBitmap(bitmap, 3.0f, 3.0f, (Paint) null);
        canvas.setBitmap(null);
        k.l(bitmapCreateBitmap, "createBitmap(\n          …)\n            }\n        }");
        return bitmapCreateBitmap;
    }

    private final void drawBlur(Canvas canvas, int[] iArr, Bitmap bitmap, Paint paint, int i6) {
        for (int i10 = 0; i10 < i6; i10++) {
            canvas.drawBitmap(bitmap, iArr[0], iArr[1], paint);
        }
    }

    private final void drawWidgetDragOutline(Bitmap bitmap, Canvas canvas, int i6, float f10) {
        Bitmap bitmapExtractAlpha = bitmap.extractAlpha();
        int[] iArr = new int[2];
        BlurMaskFilter blurMaskFilter = new BlurMaskFilter(2.0f, BlurMaskFilter.Blur.OUTER);
        k.l(bitmapExtractAlpha, "glowShape");
        Bitmap bitmapCalculateBlur = calculateBlur(bitmapExtractAlpha, createPaint(i6, false), iArr, blurMaskFilter);
        int[] iArr2 = new int[2];
        Bitmap bitmapCalculateBlur2 = calculateBlur(bitmapExtractAlpha, createPaint(i6, false), iArr2, new BlurMaskFilter(f10, BlurMaskFilter.Blur.OUTER));
        canvas.setBitmap(bitmap);
        canvas.drawColor(0, PorterDuff.Mode.CLEAR);
        drawBlur(canvas, iArr, bitmapCalculateBlur, createPaint(i6, false), 1);
        drawBlur(canvas, iArr2, bitmapCalculateBlur2, createPaint(i6, false), 3);
        canvas.setBitmap(null);
        bitmapCalculateBlur2.recycle();
        bitmapCalculateBlur.recycle();
        bitmapExtractAlpha.recycle();
    }

    public final Bitmap createIconDragOutline(Bitmap bitmap, int i6, DisplayMetrics displayMetrics) {
        k.m(bitmap, ParserConstants.ATTR_ICON);
        k.m(displayMetrics, "displayMetrics");
        Bitmap bitmapCopy = bitmap.copy(Bitmap.Config.ARGB_8888, true);
        k.l(bitmapCopy, "bitmap");
        Bitmap bitmapCreateScaledBitmap = createScaledBitmap(bitmapCopy, displayMetrics);
        Canvas canvas = new Canvas();
        canvas.setBitmap(bitmapCreateScaledBitmap);
        createIconDragOutline(bitmapCreateScaledBitmap, canvas, i6);
        canvas.setBitmap(null);
        return bitmapCreateScaledBitmap;
    }

    public final Bitmap createWidgetDragOutline(int i6, int i10, float f10, Bitmap bitmap) {
        k.m(bitmap, "bmp");
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        Paint paint = new Paint();
        paint.setAntiAlias(true);
        float f11 = APP_WIDGET_OUTLINE_PADDING_WEIGHT * f10;
        Canvas canvas = new Canvas();
        canvas.setBitmap(bitmapCreateBitmap);
        float f12 = i10;
        canvas.drawRoundRect(new RectF(f11, f11, width - f11, height - f11), f12, f12, paint);
        k.l(bitmapCreateBitmap, "outline");
        drawWidgetDragOutline(bitmapCreateBitmap, canvas, i6, f10);
        canvas.setBitmap(null);
        return bitmapCreateBitmap;
    }

    private final void createIconDragOutline(Bitmap bitmap, Canvas canvas, int i6) {
        int[] iArr = new int[2];
        Bitmap bitmapCalculateBlur = calculateBlur(bitmap, createPaint(i6, false), iArr, new BlurMaskFilter(2.0f, BlurMaskFilter.Blur.OUTER));
        int[] iArr2 = new int[2];
        Bitmap bitmapCalculateBlur2 = calculateBlur(bitmap, createPaint(i6, false), iArr2, new BlurMaskFilter(2.0f, BlurMaskFilter.Blur.SOLID));
        canvas.setBitmap(bitmap);
        canvas.drawColor(0, PorterDuff.Mode.CLEAR);
        drawBlur(canvas, iArr, bitmapCalculateBlur, createPaint(i6, false), 7);
        drawBlur(canvas, iArr2, bitmapCalculateBlur2, createPaint(i6, true), 1);
        canvas.setBitmap(null);
        bitmapCalculateBlur.recycle();
        bitmapCalculateBlur2.recycle();
    }
}
