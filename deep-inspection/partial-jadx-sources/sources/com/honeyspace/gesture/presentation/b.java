package com.honeyspace.gesture.presentation;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6224e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ GestureTaskListView f6225h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f6226i;

    public /* synthetic */ b(GestureTaskListView gestureTaskListView, int i6, int i10) {
        this.f6224e = i10;
        this.f6225h = gestureTaskListView;
        this.f6226i = i6;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f6224e;
        int i10 = this.f6226i;
        GestureTaskListView gestureTaskListView = this.f6225h;
        switch (i6) {
            case 0:
                GestureTaskListView.onStartQuickSwitchWithThreeFinger$lambda$25$lambda$24(gestureTaskListView, i10);
                break;
            default:
                GestureTaskListView.onStartQuickSwitchWithThreeFinger$lambda$25(gestureTaskListView, i10);
                break;
        }
    }
}
