package com.google.android.material.timepicker;

import android.content.Context;
import android.content.res.Resources;
import android.text.InputFilter;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.google.android.material.button.MaterialButtonToggleGroup;
import com.google.android.material.textfield.TextInputLayout;
import com.sec.android.app.launcher.R;
import java.util.Arrays;
import java.util.Locale;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class s implements z, o {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f5424e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final l f5425h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final q f5426i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final q f5427j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ChipTextInputComboView f5428k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ChipTextInputComboView f5429l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final EditText f5430m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final EditText f5431n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public MaterialButtonToggleGroup f5432o;

    public s(LinearLayout linearLayout, l lVar) {
        q qVar = new q(0, this);
        this.f5426i = qVar;
        q qVar2 = new q(1, this);
        this.f5427j = qVar2;
        this.f5424e = linearLayout;
        this.f5425h = lVar;
        Resources resources = linearLayout.getResources();
        ChipTextInputComboView chipTextInputComboView = (ChipTextInputComboView) linearLayout.findViewById(R.id.material_minute_text_input);
        this.f5428k = chipTextInputComboView;
        ChipTextInputComboView chipTextInputComboView2 = (ChipTextInputComboView) linearLayout.findViewById(R.id.material_hour_text_input);
        this.f5429l = chipTextInputComboView2;
        TextView textView = (TextView) chipTextInputComboView.findViewById(R.id.material_label);
        TextView textView2 = (TextView) chipTextInputComboView2.findViewById(R.id.material_label);
        textView.setText(resources.getString(R.string.material_timepicker_minute));
        textView2.setText(resources.getString(R.string.material_timepicker_hour));
        chipTextInputComboView.setTag(R.id.selection_type, 12);
        chipTextInputComboView2.setTag(R.id.selection_type, 10);
        if (lVar.f5401i == 0) {
            MaterialButtonToggleGroup materialButtonToggleGroup = (MaterialButtonToggleGroup) linearLayout.findViewById(R.id.material_clock_period_toggle);
            this.f5432o = materialButtonToggleGroup;
            materialButtonToggleGroup.f5074i.add(new t(1, this));
            this.f5432o.setVisibility(0);
            d();
        }
        u uVar = new u(1, this);
        chipTextInputComboView2.setOnClickListener(uVar);
        chipTextInputComboView.setOnClickListener(uVar);
        EditText editText = chipTextInputComboView2.f5328i;
        InputFilter[] filters = editText.getFilters();
        InputFilter[] inputFilterArr = (InputFilter[]) Arrays.copyOf(filters, filters.length + 1);
        inputFilterArr[filters.length] = lVar.f5400h;
        editText.setFilters(inputFilterArr);
        EditText editText2 = chipTextInputComboView.f5328i;
        InputFilter[] filters2 = editText2.getFilters();
        InputFilter[] inputFilterArr2 = (InputFilter[]) Arrays.copyOf(filters2, filters2.length + 1);
        inputFilterArr2[filters2.length] = lVar.f5399e;
        editText2.setFilters(inputFilterArr2);
        TextInputLayout textInputLayout = chipTextInputComboView2.f5327h;
        EditText editText3 = textInputLayout.getEditText();
        this.f5430m = editText3;
        TextInputLayout textInputLayout2 = chipTextInputComboView.f5327h;
        EditText editText4 = textInputLayout2.getEditText();
        this.f5431n = editText4;
        p pVar = new p(chipTextInputComboView2, chipTextInputComboView, lVar);
        y0.j(chipTextInputComboView2.f5326e, new r(linearLayout.getContext(), R.string.material_hour_selection, lVar, 0));
        y0.j(chipTextInputComboView.f5326e, new r(linearLayout.getContext(), R.string.material_minute_selection, lVar, 1));
        editText3.addTextChangedListener(qVar2);
        editText4.addTextChangedListener(qVar);
        a(lVar);
        EditText editText5 = textInputLayout.getEditText();
        EditText editText6 = textInputLayout2.getEditText();
        editText5.setImeOptions(268435461);
        editText6.setImeOptions(268435462);
        editText5.setOnEditorActionListener(pVar);
        editText5.setOnKeyListener(pVar);
        editText6.setOnKeyListener(pVar);
    }

    public final void a(l lVar) {
        EditText editText = this.f5430m;
        q qVar = this.f5427j;
        editText.removeTextChangedListener(qVar);
        EditText editText2 = this.f5431n;
        q qVar2 = this.f5426i;
        editText2.removeTextChangedListener(qVar2);
        Locale locale = this.f5424e.getResources().getConfiguration().locale;
        String str = String.format(locale, "%02d", Integer.valueOf(lVar.f5403k));
        String str2 = String.format(locale, "%02d", Integer.valueOf(lVar.b()));
        this.f5428k.a(str);
        this.f5429l.a(str2);
        editText.addTextChangedListener(qVar);
        editText2.addTextChangedListener(qVar2);
        d();
    }

    @Override // com.google.android.material.timepicker.o
    public final void b() {
        a(this.f5425h);
    }

    @Override // com.google.android.material.timepicker.z
    public final void c(int i6) {
        this.f5425h.f5404l = i6;
        this.f5428k.setChecked(i6 == 12);
        this.f5429l.setChecked(i6 == 10);
        d();
    }

    public final void d() {
        MaterialButtonToggleGroup materialButtonToggleGroup = this.f5432o;
        if (materialButtonToggleGroup == null) {
            return;
        }
        materialButtonToggleGroup.b(this.f5425h.f5405m == 0 ? R.id.material_clock_period_am_button : R.id.material_clock_period_pm_button, true);
    }

    @Override // com.google.android.material.timepicker.o
    public final void hide() {
        LinearLayout linearLayout = this.f5424e;
        View focusedChild = linearLayout.getFocusedChild();
        if (focusedChild != null) {
            Context context = focusedChild.getContext();
            Object obj = n0.g.f17990a;
            InputMethodManager inputMethodManager = (InputMethodManager) o0.c.b(context, InputMethodManager.class);
            if (inputMethodManager != null) {
                inputMethodManager.hideSoftInputFromWindow(focusedChild.getWindowToken(), 0);
            }
        }
        linearLayout.setVisibility(8);
    }

    @Override // com.google.android.material.timepicker.o
    public final void show() {
        this.f5424e.setVisibility(0);
        c(this.f5425h.f5404l);
    }
}
