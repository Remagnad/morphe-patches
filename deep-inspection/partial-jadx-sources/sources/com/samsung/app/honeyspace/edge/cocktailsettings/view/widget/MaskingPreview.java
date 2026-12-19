package com.samsung.app.honeyspace.edge.cocktailsettings.view.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.util.AttributeSet;
import android.widget.ImageView;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public class MaskingPreview extends ImageView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Paint f7976e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Path f7977h;

    public MaskingPreview(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        Paint paint = new Paint(1);
        this.f7976e = paint;
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
        this.f7977h = new Path();
    }

    @Override // android.widget.ImageView, android.view.View
    public final void onDraw(Canvas canvas) {
        int iSave = canvas.save();
        int width = getWidth();
        int height = getHeight();
        this.f7977h.reset();
        this.f7977h.setFillType(Path.FillType.EVEN_ODD);
        float f10 = width;
        float f11 = height;
        canvas.saveLayerAlpha(0.0f, 0.0f, f10, f11, ScoverState.TYPE_NFC_SMART_COVER);
        super.onDraw(canvas);
        this.f7977h.addRect(-1.0f, -1.0f, f10 + 1.0f, f11 + 1.0f, Path.Direction.CCW);
        this.f7977h.addRoundRect(1.0f, 1.0f, f10 - 2.0f, f11 - 2.0f, getResources().getDimensionPixelSize(R.dimen.settings_edge_panel_item_radius), getResources().getDimensionPixelSize(R.dimen.settings_edge_panel_item_radius), Path.Direction.CCW);
        canvas.drawPath(this.f7977h, this.f7976e);
        canvas.restoreToCount(iSave);
    }
}
