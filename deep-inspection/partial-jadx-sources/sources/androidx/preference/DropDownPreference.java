package androidx.preference;

import android.content.Context;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.widget.ArrayAdapter;
import android.widget.SpinnerAdapter;
import androidx.appcompat.widget.AppCompatSpinner;
import androidx.appcompat.widget.s1;
import com.sec.android.app.launcher.R;
import s2.c0;

/* JADX INFO: loaded from: classes.dex */
public class DropDownPreference extends ListPreference {

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public final ArrayAdapter f2937o0;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public AppCompatSpinner f2938p0;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public final s1 f2939q0;

    public DropDownPreference(Context context) {
        this(context, null);
    }

    public final void b0(CharSequence[] charSequenceArr) {
        this.f2947j0 = charSequenceArr;
        ArrayAdapter arrayAdapter = this.f2937o0;
        arrayAdapter.clear();
        CharSequence[] charSequenceArr2 = this.f2947j0;
        if (charSequenceArr2 != null) {
            for (CharSequence charSequence : charSequenceArr2) {
                arrayAdapter.add(charSequence.toString());
            }
        }
    }

    public final void c0(int i6) {
        a0(this.f2948k0[i6].toString());
    }

    @Override // androidx.preference.Preference
    public final void q() {
        super.q();
        ArrayAdapter arrayAdapter = this.f2937o0;
        if (arrayAdapter != null) {
            arrayAdapter.notifyDataSetChanged();
        }
    }

    @Override // androidx.preference.Preference
    public final void u(c0 c0Var) {
        AppCompatSpinner appCompatSpinner = (AppCompatSpinner) c0Var.itemView.findViewById(R.id.spinner);
        this.f2938p0 = appCompatSpinner;
        appCompatSpinner.setSoundEffectsEnabled(false);
        this.f2938p0.setDropDownHorizontalOffset(this.f2972e.getResources().getDimensionPixelOffset(R.dimen.sesl_list_dropdown_item_start_padding));
        ArrayAdapter arrayAdapter = this.f2937o0;
        if (!arrayAdapter.equals(this.f2938p0.getAdapter())) {
            this.f2938p0.setAdapter((SpinnerAdapter) arrayAdapter);
        }
        this.f2938p0.setOnItemSelectedListener(this.f2939q0);
        AppCompatSpinner appCompatSpinner2 = this.f2938p0;
        String str = this.f2949l0;
        CharSequence[] charSequenceArr = this.f2948k0;
        int i6 = -1;
        if (str != null && charSequenceArr != null) {
            for (int length = charSequenceArr.length - 1; length >= 0; length--) {
                if (TextUtils.equals(charSequenceArr[length].toString(), str)) {
                    i6 = length;
                    break;
                }
            }
        }
        appCompatSpinner2.setSelection(i6);
        super.u(c0Var);
    }

    @Override // androidx.preference.DialogPreference, androidx.preference.Preference
    public final void v() {
        this.f2938p0.performClick();
    }

    public DropDownPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, R.attr.dropdownPreferenceStyle);
    }

    public DropDownPreference(Context context, AttributeSet attributeSet, int i6) {
        this(context, attributeSet, i6, 0);
    }

    public DropDownPreference(Context context, AttributeSet attributeSet, int i6, int i10) {
        super(context, attributeSet, i6, i10);
        this.f2939q0 = new s1(2, this);
        ArrayAdapter arrayAdapter = new ArrayAdapter(context, R.layout.support_simple_spinner_dropdown_item);
        this.f2937o0 = arrayAdapter;
        arrayAdapter.clear();
        CharSequence[] charSequenceArr = this.f2947j0;
        if (charSequenceArr != null) {
            for (CharSequence charSequence : charSequenceArr) {
                arrayAdapter.add(charSequence.toString());
            }
        }
    }
}
