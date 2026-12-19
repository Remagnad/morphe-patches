package androidx.appcompat.widget;

import android.view.inputmethod.InputMethodManager;

/* JADX INFO: loaded from: classes.dex */
public final class a3 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ SearchView.SearchAutoComplete f951e;

    public a3(SearchView.SearchAutoComplete searchAutoComplete) {
        this.f951e = searchAutoComplete;
    }

    @Override // java.lang.Runnable
    public final void run() {
        SearchView.SearchAutoComplete searchAutoComplete = this.f951e;
        if (searchAutoComplete.f846n || !searchAutoComplete.f844l) {
            return;
        }
        ((InputMethodManager) searchAutoComplete.getContext().getSystemService("input_method")).showSoftInput(searchAutoComplete, 0);
        searchAutoComplete.f844l = false;
    }
}
