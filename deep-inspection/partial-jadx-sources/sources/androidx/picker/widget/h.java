package androidx.picker.widget;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class h implements View.OnLayoutChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2612e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SeslAppPickerSelectLayout f2613h;

    public /* synthetic */ h(SeslAppPickerSelectLayout seslAppPickerSelectLayout, int i6) {
        this.f2612e = i6;
        this.f2613h = seslAppPickerSelectLayout;
    }

    @Override // android.view.View.OnLayoutChangeListener
    public final void onLayoutChange(View view, int i6, int i10, int i11, int i12, int i13, int i14, int i15, int i16) {
        int i17 = this.f2612e;
        SeslAppPickerSelectLayout seslAppPickerSelectLayout = this.f2613h;
        switch (i17) {
            case 0:
                if (seslAppPickerSelectLayout.f2341t) {
                    seslAppPickerSelectLayout.f2343v = i12 - i10;
                    seslAppPickerSelectLayout.post(new e(seslAppPickerSelectLayout, 5));
                }
                break;
            case 1:
                if (seslAppPickerSelectLayout.f2341t) {
                    seslAppPickerSelectLayout.w = i12 - i10;
                    seslAppPickerSelectLayout.post(new e(seslAppPickerSelectLayout, 6));
                }
                break;
            default:
                if (seslAppPickerSelectLayout.f2341t) {
                    seslAppPickerSelectLayout.f2342u = i12 - i10;
                    seslAppPickerSelectLayout.post(new e(seslAppPickerSelectLayout, 7));
                }
                break;
        }
    }
}
