package a7;

import android.widget.EditText;
import com.google.android.material.textfield.TextInputLayout;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ l f185a;

    public k(l lVar) {
        this.f185a = lVar;
    }

    public final void a(TextInputLayout textInputLayout) {
        l lVar = this.f185a;
        if (lVar.w == textInputLayout.getEditText()) {
            return;
        }
        EditText editText = lVar.w;
        j jVar = lVar.f204z;
        if (editText != null) {
            editText.removeTextChangedListener(jVar);
            if (lVar.w.getOnFocusChangeListener() == lVar.b().e()) {
                lVar.w.setOnFocusChangeListener(null);
            }
        }
        EditText editText2 = textInputLayout.getEditText();
        lVar.w = editText2;
        if (editText2 != null) {
            editText2.addTextChangedListener(jVar);
        }
        lVar.b().m(lVar.w);
        lVar.i(lVar.b());
    }
}
