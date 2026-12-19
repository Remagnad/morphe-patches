package com.honeyspace.ui.common.drag;

import android.graphics.Bitmap;
import android.graphics.Point;

/* JADX INFO: loaded from: classes2.dex */
public interface OutlineBitmapProvider {

    public static final class DefaultImpls {
        public static Bitmap getRequestedSizeOutlineBitmap(OutlineBitmapProvider outlineBitmapProvider, int i6, int i10, int i11) {
            return null;
        }
    }

    Point getCenterPosition();

    Bitmap getOutlineBitmap(int i6);

    Bitmap getRequestedSizeOutlineBitmap(int i6, int i10, int i11);
}
