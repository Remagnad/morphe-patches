package com.honeyspace.search.ui.honeypot.presentation.content;

import android.content.Context;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.util.TypedValue;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class AppLabelTextView extends ContrastTextView {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f6317l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final float f6318m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final float f6319n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final float f6320o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final float f6321p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppLabelTextView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6317l = "AppLabelTextView";
        this.f6318m = -0.4f;
        this.f6319n = -0.7f;
        this.f6320o = 0.95f;
        this.f6321p = 1.05f;
    }

    private final float getLabelLength() {
        Paint paint = new Paint();
        paint.setTextSize(getTextSize());
        paint.setFontFeatureSettings(getFontFeatureSettings());
        paint.setLetterSpacing(getLetterSpacing());
        paint.setTypeface(getTypeface());
        return paint.measureText(getText().toString());
    }

    @Override // com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView, android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6317l;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x001e  */
    @Override // android.widget.TextView, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        boolean z3;
        super.onLayout(z2, i6, i10, i11, i12);
        if (getText() != null) {
            CharSequence text = getText();
            if (text == null) {
                z3 = false;
            } else {
                if (text.length() == 0) {
                    z3 = true;
                } else {
                    z3 = false;
                }
            }
            if (z3) {
                return;
            }
            float f10 = 0.0f;
            if ((getTextSize() == 0.0f) || getWidth() == 0) {
                return;
            }
            if (!(getLetterSpacing() == 0.0f)) {
                setLetterSpacing(0.0f);
            }
            if (getLabelLength() > ((float) getWidth()) * this.f6321p) {
                f10 = this.f6319n;
            } else {
                if (getLabelLength() > ((float) getWidth()) * this.f6320o) {
                    f10 = this.f6318m;
                }
            }
            setLetterSpacing(TypedValue.applyDimension(1, f10, getResources().getDisplayMetrics()) / getTextSize());
            CharSequence text2 = getText();
            LogTagBuildersKt.info(this, ((Object) text2) + " : letterSpacing " + getLetterSpacing() + " : width " + getWidth());
        }
    }
}
