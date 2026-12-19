package l1;

import android.text.InputFilter;
import android.text.Selection;
import android.text.Spannable;
import android.widget.TextView;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class e extends androidx.emoji2.text.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WeakReference f16652a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final WeakReference f16653b;

    public e(TextView textView, f fVar) {
        this.f16652a = new WeakReference(textView);
        this.f16653b = new WeakReference(fVar);
    }

    @Override // androidx.emoji2.text.h
    public final void b() {
        boolean z2;
        int length;
        InputFilter[] filters;
        TextView textView = (TextView) this.f16652a.get();
        InputFilter inputFilter = (InputFilter) this.f16653b.get();
        if (inputFilter != null && textView != null && (filters = textView.getFilters()) != null) {
            int i6 = 0;
            while (true) {
                if (i6 >= filters.length) {
                    z2 = false;
                    break;
                } else {
                    if (filters[i6] == inputFilter) {
                        z2 = true;
                        break;
                    }
                    i6++;
                }
            }
        } else {
            z2 = false;
            break;
        }
        if (z2 && textView.isAttachedToWindow()) {
            CharSequence text = textView.getText();
            androidx.emoji2.text.j jVarA = androidx.emoji2.text.j.a();
            if (text == null) {
                length = 0;
            } else {
                jVarA.getClass();
                length = text.length();
            }
            CharSequence charSequenceF = jVarA.f(0, length, text);
            if (text == charSequenceF) {
                return;
            }
            int selectionStart = Selection.getSelectionStart(charSequenceF);
            int selectionEnd = Selection.getSelectionEnd(charSequenceF);
            textView.setText(charSequenceF);
            if (charSequenceF instanceof Spannable) {
                Spannable spannable = (Spannable) charSequenceF;
                if (selectionStart >= 0 && selectionEnd >= 0) {
                    Selection.setSelection(spannable, selectionStart, selectionEnd);
                } else if (selectionStart >= 0) {
                    Selection.setSelection(spannable, selectionStart);
                } else if (selectionEnd >= 0) {
                    Selection.setSelection(spannable, selectionEnd);
                }
            }
        }
    }
}
