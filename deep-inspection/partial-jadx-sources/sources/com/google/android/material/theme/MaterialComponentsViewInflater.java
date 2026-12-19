package com.google.android.material.theme;

import a7.q;
import android.content.Context;
import android.util.AttributeSet;
import androidx.appcompat.widget.AppCompatButton;
import androidx.appcompat.widget.AppCompatCheckBox;
import androidx.appcompat.widget.AppCompatRadioButton;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.appcompat.widget.r;
import com.google.android.material.button.MaterialButton;
import f.p0;
import l6.c;
import s6.a;

/* JADX INFO: loaded from: classes.dex */
public class MaterialComponentsViewInflater extends p0 {
    @Override // f.p0
    public final r a(Context context, AttributeSet attributeSet) {
        return new q(context, attributeSet);
    }

    @Override // f.p0
    public final AppCompatButton b(Context context, AttributeSet attributeSet) {
        return new MaterialButton(context, attributeSet);
    }

    @Override // f.p0
    public final AppCompatCheckBox c(Context context, AttributeSet attributeSet) {
        return new c(context, attributeSet);
    }

    @Override // f.p0
    public final AppCompatRadioButton d(Context context, AttributeSet attributeSet) {
        return new a(context, attributeSet);
    }

    @Override // f.p0
    public final AppCompatTextView e(Context context, AttributeSet attributeSet) {
        return new b7.a(context, attributeSet);
    }
}
