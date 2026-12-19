package androidx.appcompat.widget;

import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.ViewGroup;
import com.google.android.material.textfield.TextInputLayout;

/* JADX INFO: loaded from: classes.dex */
public final class l2 implements TextWatcher {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1145e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ViewGroup f1146h;

    public /* synthetic */ l2(ViewGroup viewGroup, int i6) {
        this.f1145e = i6;
        this.f1146h = viewGroup;
    }

    @Override // android.text.TextWatcher
    public final void afterTextChanged(Editable editable) {
        switch (this.f1145e) {
            case 0:
                break;
            default:
                TextInputLayout textInputLayout = (TextInputLayout) this.f1146h;
                textInputLayout.s(!textInputLayout.D0, false);
                if (textInputLayout.f5307q) {
                    textInputLayout.m(editable);
                }
                if (textInputLayout.f5322y) {
                    textInputLayout.t(editable);
                }
                break;
        }
    }

    @Override // android.text.TextWatcher
    public final void beforeTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
    }

    @Override // android.text.TextWatcher
    public final void onTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        switch (this.f1145e) {
            case 0:
                SearchView searchView = (SearchView) this.f1146h;
                Editable text = searchView.f838v.getText();
                searchView.f827g0 = text;
                boolean z2 = !TextUtils.isEmpty(text);
                searchView.z(z2);
                boolean z3 = !z2;
                int i12 = 8;
                if (searchView.f826e0 && !searchView.U && z3) {
                    searchView.A.setVisibility(8);
                    i12 = 0;
                }
                searchView.C.setVisibility(i12);
                searchView.v();
                searchView.y();
                if (!TextUtils.equals(charSequence, searchView.f0)) {
                    searchView.f0 = charSequence.toString();
                    v2 v2Var = searchView.Q;
                    if (v2Var != null) {
                        v2Var.onQueryTextChange(charSequence.toString());
                    }
                }
                break;
        }
    }
}
