package androidx.picker.widget;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r implements x0.h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ u f2701e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ long f2702h;

    public /* synthetic */ r(SeslAppPickerGridView seslAppPickerGridView, long j10) {
        this.f2701e = seslAppPickerGridView;
        this.f2702h = j10;
    }

    @Override // x0.h
    public final Object get() {
        Object objFindViewHolderForItemId = this.f2701e.findViewHolderForItemId(this.f2702h);
        if (objFindViewHolderForItemId instanceof v1.l) {
            return ((v1.l) objFindViewHolderForItemId).i();
        }
        return null;
    }
}
