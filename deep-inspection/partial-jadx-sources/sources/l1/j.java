package l1;

import android.text.Editable;
import android.text.Selection;
import android.text.Spannable;
import android.text.TextWatcher;
import android.widget.EditText;
import androidx.appcompat.widget.f4;

/* JADX INFO: loaded from: classes.dex */
public final class j implements TextWatcher {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final EditText f16662e;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public f4 f16664i;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f16663h = false;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f16665j = true;

    public j(EditText editText) {
        this.f16662e = editText;
    }

    public static void a(EditText editText, int i6) {
        int length;
        if (i6 == 1 && editText != null && editText.isAttachedToWindow()) {
            Editable editableText = editText.getEditableText();
            int selectionStart = Selection.getSelectionStart(editableText);
            int selectionEnd = Selection.getSelectionEnd(editableText);
            androidx.emoji2.text.j jVarA = androidx.emoji2.text.j.a();
            if (editableText == null) {
                length = 0;
            } else {
                jVarA.getClass();
                length = editableText.length();
            }
            jVarA.f(0, length, editableText);
            if (selectionStart >= 0 && selectionEnd >= 0) {
                Selection.setSelection(editableText, selectionStart, selectionEnd);
            } else if (selectionStart >= 0) {
                Selection.setSelection(editableText, selectionStart);
            } else if (selectionEnd >= 0) {
                Selection.setSelection(editableText, selectionEnd);
            }
        }
    }

    @Override // android.text.TextWatcher
    public final void afterTextChanged(Editable editable) {
    }

    @Override // android.text.TextWatcher
    public final void beforeTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
    }

    /* JADX WARN: Code duplicated, block: B:13:0x001b  */
    @Override // android.text.TextWatcher
    public final void onTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        boolean z2;
        EditText editText = this.f16662e;
        if (editText.isInEditMode()) {
            return;
        }
        if (this.f16665j) {
            z2 = false;
            if (!this.f16663h) {
                if (!(androidx.emoji2.text.j.f1969j != null)) {
                    z2 = true;
                }
            }
        } else {
            z2 = true;
        }
        if (!z2 && i10 <= i11 && (charSequence instanceof Spannable)) {
            int iB = androidx.emoji2.text.j.a().b();
            if (iB != 0) {
                if (iB == 1) {
                    androidx.emoji2.text.j.a().f(i6, i11 + i6, (Spannable) charSequence);
                    return;
                } else if (iB != 3) {
                    return;
                }
            }
            androidx.emoji2.text.j jVarA = androidx.emoji2.text.j.a();
            if (this.f16664i == null) {
                this.f16664i = new f4(editText);
            }
            jVarA.g(this.f16664i);
        }
    }
}
