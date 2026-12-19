package androidx.picker.widget;

import androidx.picker.adapter.layoutmanager.AutoFitGridLayoutManager;
import androidx.recyclerview.widget.GridLayoutManager;

/* JADX INFO: loaded from: classes.dex */
public final class l extends androidx.recyclerview.widget.i0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ SeslAppPickerGridView f2663c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ GridLayoutManager f2664d;

    public l(SeslAppPickerGridView seslAppPickerGridView, AutoFitGridLayoutManager autoFitGridLayoutManager) {
        this.f2663c = seslAppPickerGridView;
        this.f2664d = autoFitGridLayoutManager;
    }

    @Override // androidx.recyclerview.widget.i0
    public final int c(int i6) {
        int i10;
        SeslAppPickerGridView seslAppPickerGridView = this.f2663c;
        t1.h hVar = seslAppPickerGridView.f2769e;
        if (hVar == null || i6 < 0 || i6 >= hVar.getItemCount()) {
            return 1;
        }
        p2.h hVarC = seslAppPickerGridView.f2769e.c(i6);
        boolean z2 = hVarC instanceof n2.g;
        GridLayoutManager gridLayoutManager = this.f2664d;
        return (!z2 || (i10 = ((p2.c) ((n2.g) hVarC)).f19584d) == -1) ? gridLayoutManager.M : i10;
    }
}
