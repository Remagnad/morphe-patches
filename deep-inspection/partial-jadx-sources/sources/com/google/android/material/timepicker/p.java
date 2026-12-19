package com.google.android.material.timepicker;

import android.text.Editable;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.View;
import android.widget.EditText;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class p implements TextView.OnEditorActionListener, View.OnKeyListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ChipTextInputComboView f5416e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ChipTextInputComboView f5417h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final l f5418i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f5419j = false;

    public p(ChipTextInputComboView chipTextInputComboView, ChipTextInputComboView chipTextInputComboView2, l lVar) {
        this.f5416e = chipTextInputComboView;
        this.f5417h = chipTextInputComboView2;
        this.f5418i = lVar;
    }

    public final void a(int i6) {
        this.f5417h.setChecked(i6 == 12);
        this.f5416e.setChecked(i6 == 10);
        this.f5418i.f5404l = i6;
    }

    @Override // android.widget.TextView.OnEditorActionListener
    public final boolean onEditorAction(TextView textView, int i6, KeyEvent keyEvent) {
        boolean z2 = i6 == 5;
        if (z2) {
            a(12);
        }
        return z2;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0032  */
    @Override // android.view.View.OnKeyListener
    public final boolean onKey(View view, int i6, KeyEvent keyEvent) {
        if (this.f5419j) {
            return false;
        }
        boolean z2 = true;
        this.f5419j = true;
        EditText editText = (EditText) view;
        if (this.f5418i.f5404l == 12) {
            if (i6 == 67 && keyEvent.getAction() == 0 && TextUtils.isEmpty(editText.getText())) {
                a(10);
            } else {
                z2 = false;
            }
        } else {
            Editable text = editText.getText();
            if (text != null) {
                if (i6 >= 7 && i6 <= 16 && keyEvent.getAction() == 1 && editText.getSelectionStart() == 2 && text.length() == 2) {
                    a(12);
                } else {
                    z2 = false;
                }
            } else {
                z2 = false;
            }
        }
        this.f5419j = false;
        return z2;
    }
}
