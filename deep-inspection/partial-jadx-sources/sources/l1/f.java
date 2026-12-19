package l1;

import android.text.InputFilter;
import android.text.Spanned;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class f implements InputFilter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextView f16654a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public e f16655b;

    public f(TextView textView) {
        this.f16654a = textView;
    }

    @Override // android.text.InputFilter
    public final CharSequence filter(CharSequence charSequence, int i6, int i10, Spanned spanned, int i11, int i12) {
        TextView textView = this.f16654a;
        if (textView.isInEditMode()) {
            return charSequence;
        }
        int iB = androidx.emoji2.text.j.a().b();
        if (iB != 0) {
            boolean z2 = true;
            if (iB == 1) {
                if (i12 == 0 && i11 == 0 && spanned.length() == 0 && charSequence == textView.getText()) {
                    z2 = false;
                }
                if (!z2 || charSequence == null) {
                    return charSequence;
                }
                if (i6 != 0 || i10 != charSequence.length()) {
                    charSequence = charSequence.subSequence(i6, i10);
                }
                return androidx.emoji2.text.j.a().f(0, charSequence.length(), charSequence);
            }
            if (iB != 3) {
                return charSequence;
            }
        }
        androidx.emoji2.text.j jVarA = androidx.emoji2.text.j.a();
        if (this.f16655b == null) {
            this.f16655b = new e(textView, this);
        }
        jVarA.g(this.f16655b);
        return charSequence;
    }
}
