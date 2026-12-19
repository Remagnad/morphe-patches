package com.samsung.app.honeyspace.edge.appsedge.common;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.util.AttributeSet;
import android.widget.RelativeLayout;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class RoundedCornerLayout extends RelativeLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f7733e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f7734h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float f7735i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Paint f7736j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RoundedCornerLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7733e = true;
        this.f7734h = true;
        this.f7735i = getResources().getDimensionPixelSize(R.dimen.settings_chunk_single_column_corner_radius);
        Paint paint = new Paint(1);
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
        this.f7736j = paint;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchDraw(Canvas canvas) {
        k.m(canvas, "canvas");
        if (this.f7733e) {
            super.dispatchDraw(canvas);
            return;
        }
        int iSave = canvas.save();
        Path path = new Path();
        path.reset();
        path.setFillType(Path.FillType.EVEN_ODD);
        canvas.saveLayerAlpha(0.0f, 0.0f, canvas.getWidth(), canvas.getHeight(), ScoverState.TYPE_NFC_SMART_COVER, 31);
        super.dispatchDraw(canvas);
        path.addRect(-1.0f, -1.0f, canvas.getWidth() + 1, canvas.getHeight() + 1, Path.Direction.CCW);
        float width = canvas.getWidth();
        float height = canvas.getHeight();
        float f10 = this.f7735i;
        path.addRoundRect(0.0f, 0.0f, width, height, f10, f10, Path.Direction.CCW);
        canvas.drawPath(path, this.f7736j);
        canvas.restoreToCount(iSave);
    }

    public final boolean getFromPanel() {
        return this.f7733e;
    }

    public final boolean getSingleColumn() {
        return this.f7734h;
    }

    public final void setFromPanel(boolean z2) {
        this.f7733e = z2;
    }

    public final void setSingleColumn(boolean z2) {
        this.f7734h = z2;
    }
}
