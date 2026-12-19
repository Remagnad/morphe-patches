package l1;

import android.text.InputFilter;
import android.text.method.TransformationMethod;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class i extends w6.e {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final h f16661i;

    public i(TextView textView) {
        super(26);
        this.f16661i = new h(textView);
    }

    @Override // w6.e
    public final InputFilter[] c(InputFilter[] inputFilterArr) {
        return (androidx.emoji2.text.j.f1969j != null) ^ true ? inputFilterArr : this.f16661i.c(inputFilterArr);
    }

    @Override // w6.e
    public final boolean h() {
        return this.f16661i.f16660k;
    }

    @Override // w6.e
    public final void k(boolean z2) {
        if (!(androidx.emoji2.text.j.f1969j != null)) {
            return;
        }
        this.f16661i.k(z2);
    }

    @Override // w6.e
    public final void n(boolean z2) {
        boolean z3 = !(androidx.emoji2.text.j.f1969j != null);
        h hVar = this.f16661i;
        if (z3) {
            hVar.f16660k = z2;
        } else {
            hVar.n(z2);
        }
    }

    @Override // w6.e
    public final TransformationMethod o(TransformationMethod transformationMethod) {
        return (androidx.emoji2.text.j.f1969j != null) ^ true ? transformationMethod : this.f16661i.o(transformationMethod);
    }
}
