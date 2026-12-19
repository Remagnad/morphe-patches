package com.honeyspace.ui.common.widget;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Picture;
import android.graphics.Rect;
import android.graphics.RectF;
import com.honeyspace.common.log.SALoggingUtils;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public interface BitmapRenderer {
    public static final Companion Companion = Companion.$$INSTANCE;

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();
        private static final boolean USE_HARDWARE_BITMAP = true;

        private Companion() {
        }

        private final Bitmap createSoftwareBitmap(int i6, int i10, BitmapRenderer bitmapRenderer) {
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(i6, i10, Bitmap.Config.ARGB_8888);
            bitmapRenderer.draw(new Canvas(bitmapCreateBitmap));
            k.l(bitmapCreateBitmap, "result");
            return bitmapCreateBitmap;
        }

        public final Bitmap createBitmap(final Bitmap bitmap, final int i6, final int i10, final int i11, final int i12) {
            k.m(bitmap, SALoggingUtils.SA_SOURCE);
            if (bitmap.getConfig() == Bitmap.Config.HARDWARE) {
                return createHardwareBitmap(i11, i12, new BitmapRenderer() { // from class: com.honeyspace.ui.common.widget.BitmapRenderer$Companion$createBitmap$1
                    @Override // com.honeyspace.ui.common.widget.BitmapRenderer
                    public void draw(Canvas canvas) {
                        if (canvas != null) {
                            Bitmap bitmap2 = bitmap;
                            int i13 = i6;
                            int i14 = i10;
                            canvas.drawBitmap(bitmap2, new Rect(i13, i14, i11 + i13, i12 + i14), new RectF(0.0f, 0.0f, i11, i12), (Paint) null);
                        }
                    }
                });
            }
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap, i6, i10, i11, i12);
            k.l(bitmapCreateBitmap, "{\n                Bitmap…th, height)\n            }");
            return bitmapCreateBitmap;
        }

        public final Bitmap createHardwareBitmap(int i6, int i10, BitmapRenderer bitmapRenderer) {
            k.m(bitmapRenderer, "renderer");
            if (!USE_HARDWARE_BITMAP) {
                return createSoftwareBitmap(i6, i10, bitmapRenderer);
            }
            Picture picture = new Picture();
            bitmapRenderer.draw(picture.beginRecording(i6, i10));
            picture.endRecording();
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(picture);
            k.l(bitmapCreateBitmap, "createBitmap(picture)");
            return bitmapCreateBitmap;
        }
    }

    void draw(Canvas canvas);
}
