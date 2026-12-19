package com.samsung.app.honeyspace.edge.appsedge.common.ui;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathDashPathEffect;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.sec.android.app.launcher.R;
import gi.k;
import oi.a;

/* JADX INFO: loaded from: classes2.dex */
public final class TabStrip extends View {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f7741e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f7742h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f7743i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f7744j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Path f7745k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Paint f7746l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f7747m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public a f7748n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TabStrip(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        k.m(attributeSet, "attrs");
        float dimension = context.getResources().getDimension(R.dimen.w_tab_circle_size);
        this.f7742h = dimension;
        this.f7741e = dimension / 2.0f;
        float dimension2 = context.getResources().getDimension(R.dimen.w_tab_circle_gap);
        this.f7743i = dimension2;
        this.f7744j = this.f7742h + dimension2;
        this.f7747m = context.getResources().getColor(R.color.setting_app_pair_dot_color, null);
        this.f7745k = new Path();
        Paint paint = new Paint();
        this.f7746l = paint;
        paint.setColor(this.f7747m);
        Paint paint2 = this.f7746l;
        k.j(paint2);
        paint2.setAntiAlias(true);
        Paint paint3 = this.f7746l;
        k.j(paint3);
        paint3.setStrokeWidth(this.f7742h);
        Paint paint4 = this.f7746l;
        k.j(paint4);
        paint4.setStyle(Paint.Style.STROKE);
        Path path = new Path();
        float f10 = this.f7741e;
        path.addCircle(f10, 0.0f, f10, Path.Direction.CW);
        Paint paint5 = this.f7746l;
        k.j(paint5);
        paint5.setPathEffect(new PathDashPathEffect(path, this.f7744j, 0.0f, PathDashPathEffect.Style.ROTATE));
        this.f7748n = new a(0, 0, 0, 0, 0);
    }

    public final a getStyle() {
        return this.f7748n;
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        k.m(canvas, "canvas");
        super.onDraw(canvas);
        Path path = this.f7745k;
        k.j(path);
        Paint paint = this.f7746l;
        k.j(paint);
        canvas.drawPath(path, paint);
    }

    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        super.onMeasure(i6, i10);
        int measuredWidth = (int) (getMeasuredWidth() / this.f7744j);
        if (measuredWidth == 0) {
            return;
        }
        float measuredWidth2 = getMeasuredWidth();
        float f10 = this.f7744j;
        float f11 = measuredWidth2 % f10;
        float f12 = this.f7742h;
        float f13 = f10 * measuredWidth;
        int i11 = (int) (f11 >= f12 ? f13 + f12 : f13 - this.f7743i);
        Path path = this.f7745k;
        k.j(path);
        path.reset();
        Path path2 = this.f7745k;
        k.j(path2);
        path2.moveTo((getMeasuredWidth() - i11) / 2.0f, getMeasuredHeight() / 2.0f);
        Path path3 = this.f7745k;
        k.j(path3);
        path3.lineTo(i11, getMeasuredHeight() / 2.0f);
    }

    public final void setDividerColor(int i6) {
        this.f7747m = i6;
        Paint paint = this.f7746l;
        k.j(paint);
        paint.setColor(this.f7747m);
    }

    public final void setStyle(a aVar) {
        k.m(aVar, "value");
        if (k.d(this.f7748n, aVar)) {
            return;
        }
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
        LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) layoutParams;
        layoutParams2.height = aVar.f19409a;
        layoutParams2.setMarginStart(aVar.f19410b);
        layoutParams2.setMarginEnd(aVar.f19411c);
        layoutParams2.topMargin = aVar.f19412d;
        layoutParams2.bottomMargin = aVar.f19413e;
        this.f7748n = aVar;
    }
}
