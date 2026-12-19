package com.google.android.material.timepicker;

import android.text.InputFilter;
import android.text.Spanned;

/* JADX INFO: loaded from: classes.dex */
public final class i implements InputFilter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f5394a;

    public i(int i6) {
        this.f5394a = i6;
    }

    @Override // android.text.InputFilter
    public final CharSequence filter(CharSequence charSequence, int i6, int i10, Spanned spanned, int i11, int i12) {
        try {
            StringBuilder sb2 = new StringBuilder(spanned);
            sb2.replace(i11, i12, charSequence.subSequence(i6, i10).toString());
            if (Integer.parseInt(sb2.toString()) <= this.f5394a) {
                return null;
            }
            return "";
        } catch (NumberFormatException unused) {
            return "";
        }
    }
}
