package androidx.picker.widget;

import android.text.Spanned;
import android.text.TextUtils;
import android.text.method.NumberKeyListener;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class d1 extends NumberKeyListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e1 f2541a;

    public d1(e1 e1Var) {
        this.f2541a = e1Var;
    }

    @Override // android.text.method.NumberKeyListener, android.text.InputFilter
    public final CharSequence filter(CharSequence charSequence, int i6, int i10, Spanned spanned, int i11, int i12) {
        e1 e1Var = this.f2541a;
        if (e1Var.f2568l == null) {
            CharSequence charSequenceFilter = super.filter(charSequence, i6, i10, spanned, i11, i12);
            if (charSequenceFilter == null) {
                charSequenceFilter = charSequence.subSequence(i6, i10);
            }
            String str = String.valueOf(spanned.subSequence(0, i11)) + ((Object) charSequenceFilter) + ((Object) spanned.subSequence(i12, spanned.length()));
            if ("".equals(str)) {
                return str;
            }
            if (e1Var.p(str) <= e1Var.f2572n && str.length() <= e1Var.m(e1Var.f2572n).length()) {
                return charSequenceFilter;
            }
            if (e1Var.f2559g0) {
                if (e1Var.W0 == null) {
                    e1.a(e1Var);
                }
                e1Var.W0.show();
            }
            return "";
        }
        String strValueOf = String.valueOf(charSequence.subSequence(i6, i10));
        String lowerCase = String.valueOf(String.valueOf(spanned.subSequence(0, i11)) + ((Object) strValueOf) + ((Object) spanned.subSequence(i12, spanned.length()))).toLowerCase();
        e1Var.getClass();
        boolean z2 = "vi".equals(Locale.getDefault().getLanguage()) && "inputType=month_edittext".equals(e1Var.f2555e.getPrivateImeOptions());
        for (String str2 : e1Var.f2568l) {
            String lowerCase2 = str2.toLowerCase();
            if ((z2 && lowerCase2.equals(lowerCase)) || lowerCase2.startsWith(lowerCase)) {
                return strValueOf;
            }
        }
        if (e1Var.f2559g0 && !TextUtils.isEmpty(lowerCase)) {
            if (e1Var.W0 == null) {
                e1.a(e1Var);
            }
            e1Var.W0.show();
        }
        return "";
    }

    @Override // android.text.method.NumberKeyListener
    public final char[] getAcceptedChars() {
        return e1.f2546c1;
    }

    @Override // android.text.method.KeyListener
    public final int getInputType() {
        return 1;
    }
}
