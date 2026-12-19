package l1;

import android.os.Bundle;
import android.text.Editable;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.view.inputmethod.InputConnectionWrapper;
import android.widget.EditText;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class d extends InputConnectionWrapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextView f16650a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final w6.e f16651b;

    public d(EditText editText, InputConnection inputConnection, EditorInfo editorInfo) {
        w6.e eVar = new w6.e(24);
        super(inputConnection, false);
        this.f16650a = editText;
        this.f16651b = eVar;
        if (androidx.emoji2.text.j.f1969j != null) {
            androidx.emoji2.text.j jVarA = androidx.emoji2.text.j.a();
            if (!(jVarA.b() == 1) || editorInfo == null) {
                return;
            }
            if (editorInfo.extras == null) {
                editorInfo.extras = new Bundle();
            }
            jVarA.f1974e.F(editorInfo);
        }
    }

    @Override // android.view.inputmethod.InputConnectionWrapper, android.view.inputmethod.InputConnection
    public final boolean deleteSurroundingText(int i6, int i10) {
        Editable editableText = this.f16650a.getEditableText();
        this.f16651b.getClass();
        return w6.e.e(this, editableText, i6, i10, false) || super.deleteSurroundingText(i6, i10);
    }

    @Override // android.view.inputmethod.InputConnectionWrapper, android.view.inputmethod.InputConnection
    public final boolean deleteSurroundingTextInCodePoints(int i6, int i10) {
        Editable editableText = this.f16650a.getEditableText();
        this.f16651b.getClass();
        return w6.e.e(this, editableText, i6, i10, true) || super.deleteSurroundingTextInCodePoints(i6, i10);
    }
}
