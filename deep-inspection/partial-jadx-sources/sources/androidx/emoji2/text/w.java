package androidx.emoji2.text;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.text.style.ReplacementSpan;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class w extends ReplacementSpan {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final o f2016b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Paint.FontMetricsInt f2015a = new Paint.FontMetricsInt();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f2017c = 1.0f;

    public w(o oVar) {
        if (oVar == null) {
            throw new NullPointerException("metadata cannot be null");
        }
        this.f2016b = oVar;
    }

    @Override // android.text.style.ReplacementSpan
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final int getSize(Paint paint, CharSequence charSequence, int i6, int i10, Paint.FontMetricsInt fontMetricsInt) {
        Paint.FontMetricsInt fontMetricsInt2 = this.f2015a;
        paint.getFontMetricsInt(fontMetricsInt2);
        float fAbs = Math.abs(fontMetricsInt2.descent - fontMetricsInt2.ascent) * 1.0f;
        o oVar = this.f2016b;
        k1.a aVarC = oVar.c();
        int iA = aVarC.a(14);
        this.f2017c = fAbs / (iA != 0 ? aVarC.f16022b.getShort(iA + aVarC.f16021a) : (short) 0);
        k1.a aVarC2 = oVar.c();
        int iA2 = aVarC2.a(14);
        if (iA2 != 0) {
            aVarC2.f16022b.getShort(iA2 + aVarC2.f16021a);
        }
        k1.a aVarC3 = oVar.c();
        int iA3 = aVarC3.a(12);
        short s10 = (short) ((iA3 != 0 ? aVarC3.f16022b.getShort(iA3 + aVarC3.f16021a) : (short) 0) * this.f2017c);
        if (fontMetricsInt != null) {
            fontMetricsInt.ascent = fontMetricsInt2.ascent;
            fontMetricsInt.descent = fontMetricsInt2.descent;
            fontMetricsInt.top = fontMetricsInt2.top;
            fontMetricsInt.bottom = fontMetricsInt2.bottom;
        }
        return s10;
    }

    @Override // android.text.style.ReplacementSpan
    public final void draw(Canvas canvas, CharSequence charSequence, int i6, int i10, float f10, int i11, int i12, int i13, Paint paint) {
        j.a().getClass();
        o oVar = this.f2016b;
        h0 h0Var = oVar.f1987b;
        Typeface typeface = (Typeface) h0Var.f24863d;
        Typeface typeface2 = paint.getTypeface();
        paint.setTypeface(typeface);
        canvas.drawText((char[]) h0Var.f24861b, oVar.f1986a * 2, 2, f10, i12, paint);
        paint.setTypeface(typeface2);
    }
}
