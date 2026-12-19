package androidx.preference;

import android.R;
import android.os.Bundle;
import android.os.SystemClock;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import androidx.activity.e;

/* JADX INFO: loaded from: classes.dex */
public class EditTextPreferenceDialogFragmentCompat extends PreferenceDialogFragmentCompat {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public EditText f2943o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public CharSequence f2944p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final e f2945q = new e(11, this);

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f2946r = -1;

    @Override // androidx.preference.PreferenceDialogFragmentCompat
    public final void m(View view) {
        super.m(view);
        EditText editText = (EditText) view.findViewById(R.id.edit);
        this.f2943o = editText;
        if (editText == null) {
            throw new IllegalStateException("Dialog view must contain an EditText with id @android:id/edit");
        }
        editText.requestFocus();
        this.f2943o.setText(this.f2944p);
        EditText editText2 = this.f2943o;
        editText2.setSelection(editText2.getText().length());
        ((EditTextPreference) l()).getClass();
    }

    @Override // androidx.preference.PreferenceDialogFragmentCompat
    public final void n(boolean z2) {
        if (z2) {
            String string = this.f2943o.getText().toString();
            EditTextPreference editTextPreference = (EditTextPreference) l();
            if (editTextPreference.a(string)) {
                editTextPreference.X(string);
            }
        }
    }

    @Override // androidx.preference.PreferenceDialogFragmentCompat, androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (bundle == null) {
            this.f2944p = ((EditTextPreference) l()).f2940j0;
        } else {
            this.f2944p = bundle.getCharSequence("EditTextPreferenceDialogFragment.text");
        }
    }

    @Override // androidx.preference.PreferenceDialogFragmentCompat, androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public final void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putCharSequence("EditTextPreferenceDialogFragment.text", this.f2944p);
    }

    public final void p() {
        long j10 = this.f2946r;
        if (j10 != -1 && j10 + 1000 > SystemClock.currentThreadTimeMillis()) {
            EditText editText = this.f2943o;
            if (editText == null || !editText.isFocused()) {
                this.f2946r = -1L;
                return;
            }
            if (((InputMethodManager) this.f2943o.getContext().getSystemService("input_method")).showSoftInput(this.f2943o, 0)) {
                this.f2946r = -1L;
                return;
            }
            EditText editText2 = this.f2943o;
            e eVar = this.f2945q;
            editText2.removeCallbacks(eVar);
            this.f2943o.postDelayed(eVar, 50L);
        }
    }
}
