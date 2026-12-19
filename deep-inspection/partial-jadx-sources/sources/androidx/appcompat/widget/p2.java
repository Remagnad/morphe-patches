package androidx.appcompat.widget;

import android.app.SearchableInfo;
import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.util.Log;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class p2 implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ SearchView f1217e;

    public p2(SearchView searchView) {
        this.f1217e = searchView;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        SearchView searchView = this.f1217e;
        if (view == searchView.f841z) {
            searchView.r();
            return;
        }
        if (view == searchView.B) {
            searchView.n();
            return;
        }
        if (view == searchView.A) {
            searchView.s();
            return;
        }
        if (view != searchView.C) {
            SearchView.SearchAutoComplete searchAutoComplete = searchView.f838v;
            if (view == searchAutoComplete) {
                t2.a(searchAutoComplete);
                return;
            }
            return;
        }
        SearchableInfo searchableInfo = searchView.f831k0;
        if (searchableInfo == null) {
            return;
        }
        try {
            boolean voiceSearchLaunchWebSearch = searchableInfo.getVoiceSearchLaunchWebSearch();
            Context context = searchView.f834n0;
            if (!voiceSearchLaunchWebSearch) {
                if (searchableInfo.getVoiceSearchLaunchRecognizer()) {
                    context.startActivity(searchView.m(searchView.O, searchableInfo));
                }
            } else {
                Intent intent = new Intent(searchView.N);
                ComponentName searchActivity = searchableInfo.getSearchActivity();
                intent.putExtra("calling_package", searchActivity == null ? null : searchActivity.flattenToShortString());
                context.startActivity(intent);
            }
        } catch (ActivityNotFoundException unused) {
            Log.w("SearchView", "Could not find voice search activity");
        }
    }
}
