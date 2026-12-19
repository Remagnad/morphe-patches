package com.honeyspace.ui.honeypots.folder.presentation;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.SemBlurInfo;
import android.view.View;
import android.view.WindowManager;
import com.honeyspace.sdk.BackgroundUtils;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class BlurBackground extends View {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public BlurBackground(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
    }

    public final SemBlurInfo.Builder a(BackgroundUtils backgroundUtils, int i6, Rect rect, int i10) {
        k.m(backgroundUtils, "backgroundUtil");
        k.m(rect, "blurRect");
        Context context = getContext();
        k.l(context, "context");
        Object systemService = context.getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        Bitmap bitmapTakeScreenshot = backgroundUtils.takeScreenshot(((WindowManager) systemService).getDefaultDisplay().getDisplayId(), i6, true, rect, rect.width(), rect.height(), false, 0, true);
        if (bitmapTakeScreenshot == null) {
            return null;
        }
        SemBlurInfo.Builder builder = new SemBlurInfo.Builder(1);
        builder.setBitmap(bitmapTakeScreenshot);
        builder.setRadius(i10);
        semSetBlurInfo(builder.build());
        setVisibility(0);
        return builder;
    }
}
