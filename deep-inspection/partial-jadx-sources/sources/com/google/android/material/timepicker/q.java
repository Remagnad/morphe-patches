package com.google.android.material.timepicker;

import android.text.Editable;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public final class q extends r6.n {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f5420e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f5421h;

    public /* synthetic */ q(int i6, Object obj) {
        this.f5420e = i6;
        this.f5421h = obj;
    }

    @Override // android.text.TextWatcher
    public final void afterTextChanged(Editable editable) {
        int i6 = this.f5420e;
        Object obj = this.f5421h;
        switch (i6) {
            case 0:
                try {
                    if (TextUtils.isEmpty(editable)) {
                        l lVar = ((s) obj).f5425h;
                        lVar.getClass();
                        lVar.f5403k = 0;
                    } else {
                        int i10 = Integer.parseInt(editable.toString());
                        l lVar2 = ((s) obj).f5425h;
                        lVar2.getClass();
                        lVar2.f5403k = i10 % 60;
                    }
                } catch (NumberFormatException unused) {
                    return;
                }
                break;
            case 1:
                try {
                    if (TextUtils.isEmpty(editable)) {
                        ((s) obj).f5425h.c(0);
                    } else {
                        ((s) obj).f5425h.c(Integer.parseInt(editable.toString()));
                    }
                } catch (NumberFormatException unused2) {
                    return;
                }
                break;
            default:
                if (!TextUtils.isEmpty(editable)) {
                    ChipTextInputComboView chipTextInputComboView = (ChipTextInputComboView) obj;
                    chipTextInputComboView.f5326e.setText(l.a(chipTextInputComboView.getResources(), editable, "%02d"));
                } else {
                    ChipTextInputComboView chipTextInputComboView2 = (ChipTextInputComboView) obj;
                    chipTextInputComboView2.f5326e.setText(l.a(chipTextInputComboView2.getResources(), "00", "%02d"));
                }
                break;
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ q(ChipTextInputComboView chipTextInputComboView) {
        this(2, chipTextInputComboView);
        this.f5420e = 2;
    }
}
