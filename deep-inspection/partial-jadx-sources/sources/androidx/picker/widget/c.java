package androidx.picker.widget;

import androidx.recyclerview.widget.GridLayoutManager;

/* JADX INFO: loaded from: classes.dex */
public final class c extends androidx.recyclerview.widget.i0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f2525c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ GridLayoutManager f2526d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ SeslAppPickerGridView f2527e;

    public /* synthetic */ c(SeslAppPickerGridView seslAppPickerGridView, GridLayoutManager gridLayoutManager, int i6) {
        this.f2525c = i6;
        this.f2527e = seslAppPickerGridView;
        this.f2526d = gridLayoutManager;
    }

    @Override // androidx.recyclerview.widget.i0
    public final int c(int i6) {
        int i10 = this.f2525c;
        GridLayoutManager gridLayoutManager = this.f2526d;
        SeslAppPickerGridView seslAppPickerGridView = this.f2527e;
        switch (i10) {
            case 0:
                t1.h hVar = seslAppPickerGridView.f2769e;
                if (hVar == null || i6 < 0 || i6 >= hVar.getItemCount()) {
                    return 1;
                }
                p2.h hVarC = seslAppPickerGridView.f2769e.c(i6);
                if (!(hVarC instanceof n2.g)) {
                    return gridLayoutManager.M;
                }
                int i11 = ((p2.c) ((n2.g) hVarC)).f19584d;
                if (i11 == -1) {
                    i11 = gridLayoutManager.M;
                }
                return i11;
            default:
                t1.h hVar2 = seslAppPickerGridView.f2769e;
                if (hVar2 == null || i6 < 0 || i6 >= hVar2.getItemCount()) {
                    return 1;
                }
                p2.h hVarC2 = seslAppPickerGridView.f2769e.c(i6);
                if (!(hVarC2 instanceof n2.g)) {
                    return gridLayoutManager.M;
                }
                int i12 = ((p2.c) ((n2.g) hVarC2)).f19584d;
                if (i12 == -1) {
                    i12 = gridLayoutManager.M;
                }
                return i12;
        }
    }
}
