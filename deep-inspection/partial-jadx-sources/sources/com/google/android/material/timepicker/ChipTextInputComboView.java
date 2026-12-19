package com.google.android.material.timepicker;

import android.content.Context;
import android.content.res.Configuration;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Checkable;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.TextView;
import com.google.android.material.chip.Chip;
import com.google.android.material.textfield.TextInputLayout;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
class ChipTextInputComboView extends FrameLayout implements Checkable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Chip f5326e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextInputLayout f5327h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final EditText f5328i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final q f5329j;

    public ChipTextInputComboView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        Chip chip = (Chip) layoutInflaterFrom.inflate(R.layout.material_time_chip, (ViewGroup) this, false);
        this.f5326e = chip;
        chip.setAccessibilityClassName("android.view.View");
        TextInputLayout textInputLayout = (TextInputLayout) layoutInflaterFrom.inflate(R.layout.material_time_input, (ViewGroup) this, false);
        this.f5327h = textInputLayout;
        EditText editText = textInputLayout.getEditText();
        this.f5328i = editText;
        editText.setVisibility(4);
        q qVar = new q(this);
        this.f5329j = qVar;
        editText.addTextChangedListener(qVar);
        editText.setImeHintLocales(getContext().getResources().getConfiguration().getLocales());
        addView(chip);
        addView(textInputLayout);
        TextView textView = (TextView) findViewById(R.id.material_label);
        WeakHashMap weakHashMap = y0.f25901a;
        editText.setId(l0.a());
        l0.h(textView, editText.getId());
        editText.setSaveEnabled(false);
        editText.setLongClickable(false);
    }

    public final void a(String str) {
        this.f5326e.setText(l.a(getResources(), str, "%02d"));
        EditText editText = this.f5328i;
        if (TextUtils.isEmpty(editText.getText())) {
            return;
        }
        q qVar = this.f5329j;
        editText.removeTextChangedListener(qVar);
        editText.setText((CharSequence) null);
        editText.addTextChangedListener(qVar);
    }

    @Override // android.widget.Checkable
    public final boolean isChecked() {
        return this.f5326e.isChecked();
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        this.f5328i.setImeHintLocales(getContext().getResources().getConfiguration().getLocales());
    }

    @Override // android.widget.Checkable
    public final void setChecked(boolean z2) {
        Chip chip = this.f5326e;
        chip.setChecked(z2);
        int i6 = z2 ? 0 : 4;
        EditText editText = this.f5328i;
        editText.setVisibility(i6);
        chip.setVisibility(z2 ? 8 : 0);
        if (isChecked()) {
            editText.requestFocus();
            editText.post(new androidx.activity.e(22, editText));
            if (TextUtils.isEmpty(editText.getText())) {
                return;
            }
            editText.setSelection(editText.getText().length());
        }
    }

    @Override // android.view.View
    public final void setOnClickListener(View.OnClickListener onClickListener) {
        this.f5326e.setOnClickListener(onClickListener);
    }

    @Override // android.view.View
    public final void setTag(int i6, Object obj) {
        this.f5326e.setTag(i6, obj);
    }

    @Override // android.widget.Checkable
    public final void toggle() {
        this.f5326e.toggle();
    }
}
