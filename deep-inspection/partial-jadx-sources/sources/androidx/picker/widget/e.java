package androidx.picker.widget;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2542e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SeslAppPickerSelectLayout f2543h;

    public /* synthetic */ e(SeslAppPickerSelectLayout seslAppPickerSelectLayout, int i6) {
        this.f2542e = i6;
        this.f2543h = seslAppPickerSelectLayout;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f2542e;
        SeslAppPickerSelectLayout seslAppPickerSelectLayout = this.f2543h;
        switch (i6) {
            case 0:
                int i10 = SeslAppPickerSelectLayout.C;
                seslAppPickerSelectLayout.p();
                break;
            case 1:
                int i11 = SeslAppPickerSelectLayout.C;
                seslAppPickerSelectLayout.i(false);
                break;
            case 2:
                int i12 = SeslAppPickerSelectLayout.C;
                seslAppPickerSelectLayout.q();
                break;
            case 3:
                m mVar = seslAppPickerSelectLayout.f2333l;
                int size = mVar.f2667h.size() + mVar.f2666e.size();
                if (size > 0) {
                    seslAppPickerSelectLayout.f2330i.smoothScrollToPosition(size - 1);
                }
                break;
            case 4:
                int i13 = SeslAppPickerSelectLayout.C;
                seslAppPickerSelectLayout.i(false);
                break;
            case 5:
                int i14 = SeslAppPickerSelectLayout.C;
                seslAppPickerSelectLayout.p();
                break;
            case 6:
                int i15 = SeslAppPickerSelectLayout.C;
                seslAppPickerSelectLayout.p();
                break;
            default:
                int i16 = SeslAppPickerSelectLayout.C;
                seslAppPickerSelectLayout.p();
                break;
        }
    }
}
