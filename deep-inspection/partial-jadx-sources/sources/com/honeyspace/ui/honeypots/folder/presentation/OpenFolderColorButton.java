package com.honeyspace.ui.honeypots.folder.presentation;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.util.AttributeSet;
import android.widget.ImageView;
import androidx.appcompat.widget.b3;
import cb.h;
import com.honeyspace.ui.common.parser.a;
import com.honeyspace.ui.common.util.BitmapUtils;
import com.sec.android.app.launcher.R;
import gi.k;
import hb.i0;
import k9.c;

/* JADX INFO: loaded from: classes2.dex */
public final class OpenFolderColorButton extends ImageView {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public OpenFolderColorButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
    }

    public final void a(i0 i0Var) {
        Bitmap bitmapDecodeResource;
        k.m(i0Var, "viewModel");
        int i6 = i0Var.f13085q;
        int colorIndex = i0Var.S().getColorIndex(i6);
        boolean z2 = false;
        if (i0Var.S().supportThemeColor() || colorIndex == -1 || (i0Var.S().isNightModeTheme() && colorIndex == 0)) {
            BitmapUtils bitmapUtils = BitmapUtils.INSTANCE;
            Resources resources = getContext().getResources();
            k.l(resources, "context.resources");
            bitmapDecodeResource = bitmapUtils.createColoredBitmap(resources, R.drawable.folder_color, i6);
        } else {
            bitmapDecodeResource = BitmapFactory.decodeResource(getResources(), a.a(b3.i(5)[colorIndex]));
        }
        k.l(bitmapDecodeResource, "this");
        Resources resources2 = getResources();
        k.l(resources2, "resources");
        h hVar = i0Var.H;
        if (hVar != null && hVar.f4424r) {
            z2 = true;
        }
        Bitmap bitmapX = c.x(bitmapDecodeResource, resources2, z2);
        Resources resources3 = getResources();
        k.l(resources3, "resources");
        setBackground(new BitmapDrawable(resources3, bitmapX));
    }
}
