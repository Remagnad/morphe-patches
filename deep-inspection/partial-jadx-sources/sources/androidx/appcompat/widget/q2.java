package androidx.appcompat.widget;

import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.View;
import android.view.inputmethod.InputMethodManager;

/* JADX INFO: loaded from: classes.dex */
public final class q2 implements View.OnKeyListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ SearchView f1249e;

    public q2(SearchView searchView) {
        this.f1249e = searchView;
    }

    @Override // android.view.View.OnKeyListener
    public final boolean onKey(View view, int i6, KeyEvent keyEvent) {
        InputMethodManager inputMethodManager;
        SearchView searchView = this.f1249e;
        if (searchView.f834n0.getPackageManager().hasSystemFeature("com.sec.feature.folder_type") && (inputMethodManager = (InputMethodManager) searchView.getContext().getSystemService("input_method")) != null && i6 == 23) {
            inputMethodManager.viewClicked(view);
            inputMethodManager.showSoftInput(view, 1);
        }
        if (searchView.f831k0 == null) {
            return false;
        }
        SearchView.SearchAutoComplete searchAutoComplete = searchView.f838v;
        if (!searchAutoComplete.isPopupShowing() || searchAutoComplete.getListSelection() == -1) {
            if ((TextUtils.getTrimmedLength(searchAutoComplete.getText()) == 0) || !keyEvent.hasNoModifiers() || keyEvent.getAction() != 1 || (i6 != 66 && i6 != 160)) {
                return false;
            }
            view.cancelLongPress();
            searchView.getContext().startActivity(searchView.l("android.intent.action.SEARCH", null, null, searchAutoComplete.getText().toString()));
            return true;
        }
        if (searchView.f831k0 != null && searchView.V != null && keyEvent.getAction() == 0 && keyEvent.hasNoModifiers()) {
            if (i6 == 66 || i6 == 84 || i6 == 61 || i6 == 160) {
                searchView.o(searchAutoComplete.getListSelection());
                return true;
            }
            if (i6 == 21 || i6 == 22) {
                searchAutoComplete.setSelection(i6 == 21 ? 0 : searchAutoComplete.length());
                searchAutoComplete.setListSelection(0);
                searchAutoComplete.clearListSelection();
                searchAutoComplete.a();
                return true;
            }
            if (i6 == 19) {
                searchAutoComplete.getListSelection();
            }
        }
        return false;
    }
}
