package androidx.appcompat.widget;

import android.view.View;
import android.widget.AdapterView;
import androidx.preference.DropDownPreference;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;

/* JADX INFO: loaded from: classes.dex */
public final class s1 implements AdapterView.OnItemSelectedListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1282e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f1283h;

    public /* synthetic */ s1(int i6, Object obj) {
        this.f1282e = i6;
        this.f1283h = obj;
    }

    @Override // android.widget.AdapterView.OnItemSelectedListener
    public final void onItemSelected(AdapterView adapterView, View view, int i6, long j10) {
        l1 l1Var;
        int i10 = this.f1282e;
        Object obj = this.f1283h;
        switch (i10) {
            case 0:
                if (i6 != -1 && (l1Var = ((y1) obj).f1363i) != null) {
                    l1Var.setListSelectionHidden(false);
                    break;
                }
                break;
            case 1:
                ((SearchView) obj).p(i6);
                break;
            case 2:
                if (i6 >= 0) {
                    DropDownPreference dropDownPreference = (DropDownPreference) obj;
                    String string = dropDownPreference.f2948k0[i6].toString();
                    if (!string.equals(dropDownPreference.f2949l0) && dropDownPreference.a(string)) {
                        dropDownPreference.a0(string);
                        break;
                    }
                }
                break;
            default:
                AvailableListViewModel availableListViewModel = ((mj.d) ((nj.a) ((f.o) obj).f10082h)).f17908m;
                if (availableListViewModel != null) {
                    availableListViewModel.getClass();
                    LogTagBuildersKt.info(availableListViewModel, "updateAllAppsMode mode " + i6);
                    availableListViewModel.f7790j.put(ki.a.f16548i, Integer.valueOf(i6));
                    availableListViewModel.f7797q.setValue(Integer.valueOf(i6));
                    availableListViewModel.e();
                    availableListViewModel.f7799s.setValue("");
                }
                break;
        }
    }

    @Override // android.widget.AdapterView.OnItemSelectedListener
    public final void onNothingSelected(AdapterView adapterView) {
    }
}
