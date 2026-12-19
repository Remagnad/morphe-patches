package androidx.emoji2.text;

import android.text.PrecomputedText;
import android.text.Spannable;
import android.text.SpannableString;
import java.util.stream.IntStream;

/* JADX INFO: loaded from: classes.dex */
public final class x implements Spannable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f2018e = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Spannable f2019h;

    public x(Spannable spannable) {
        this.f2019h = spannable;
    }

    @Override // java.lang.CharSequence
    public final char charAt(int i6) {
        return this.f2019h.charAt(i6);
    }

    @Override // java.lang.CharSequence
    public final IntStream chars() {
        return this.f2019h.chars();
    }

    @Override // java.lang.CharSequence
    public final IntStream codePoints() {
        return this.f2019h.codePoints();
    }

    @Override // android.text.Spanned
    public final int getSpanEnd(Object obj) {
        return this.f2019h.getSpanEnd(obj);
    }

    @Override // android.text.Spanned
    public final int getSpanFlags(Object obj) {
        return this.f2019h.getSpanFlags(obj);
    }

    @Override // android.text.Spanned
    public final int getSpanStart(Object obj) {
        return this.f2019h.getSpanStart(obj);
    }

    @Override // android.text.Spanned
    public final Object[] getSpans(int i6, int i10, Class cls) {
        return this.f2019h.getSpans(i6, i10, cls);
    }

    @Override // java.lang.CharSequence
    public final int length() {
        return this.f2019h.length();
    }

    @Override // android.text.Spanned
    public final int nextSpanTransition(int i6, int i10, Class cls) {
        return this.f2019h.nextSpanTransition(i6, i10, cls);
    }

    @Override // android.text.Spannable
    public final void removeSpan(Object obj) {
        Spannable spannable = this.f2019h;
        if (!this.f2018e && (spannable instanceof PrecomputedText)) {
            this.f2019h = new SpannableString(spannable);
        }
        this.f2018e = true;
        this.f2019h.removeSpan(obj);
    }

    @Override // android.text.Spannable
    public final void setSpan(Object obj, int i6, int i10, int i11) {
        Spannable spannable = this.f2019h;
        if (!this.f2018e && (spannable instanceof PrecomputedText)) {
            this.f2019h = new SpannableString(spannable);
        }
        this.f2018e = true;
        this.f2019h.setSpan(obj, i6, i10, i11);
    }

    @Override // java.lang.CharSequence
    public final CharSequence subSequence(int i6, int i10) {
        return this.f2019h.subSequence(i6, i10);
    }

    @Override // java.lang.CharSequence
    public final String toString() {
        return this.f2019h.toString();
    }

    public x(CharSequence charSequence) {
        this.f2019h = new SpannableString(charSequence);
    }
}
