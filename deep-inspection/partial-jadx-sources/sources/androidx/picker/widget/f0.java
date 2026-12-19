package androidx.picker.widget;

import android.view.ViewGroup;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class f0 implements t {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ViewGroup f2600e;

    @Override // androidx.picker.widget.t
    public final void a(int i6) {
        SeslAppPickerSelectLayout seslAppPickerSelectLayout = (SeslAppPickerSelectLayout) this.f2600e;
        t tVar = seslAppPickerSelectLayout.f2345y;
        if (tVar != null) {
            tVar.a(i6);
        }
        if (!seslAppPickerSelectLayout.f2336o) {
            seslAppPickerSelectLayout.f2334m.setText(seslAppPickerSelectLayout.getContext().getResources().getText(seslAppPickerSelectLayout.f2328e.getAppDataList().size() > i6 ? R.string.title_apps : R.string.title_all_apps));
        }
        seslAppPickerSelectLayout.f2339r.setVisibility(i6 == 0 ? 0 : 4);
    }
}
