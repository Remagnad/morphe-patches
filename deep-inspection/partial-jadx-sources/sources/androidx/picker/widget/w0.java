package androidx.picker.widget;

import android.icu.text.DecimalFormatSymbols;
import java.util.Formatter;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class w0 implements s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final StringBuilder f2787a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public char f2788b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Formatter f2789c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object[] f2790d;

    public w0() {
        StringBuilder sb2 = new StringBuilder();
        this.f2787a = sb2;
        this.f2790d = new Object[1];
        Locale locale = Locale.getDefault();
        this.f2789c = new Formatter(sb2, locale);
        this.f2788b = DecimalFormatSymbols.getInstance(locale).getZeroDigit();
    }
}
