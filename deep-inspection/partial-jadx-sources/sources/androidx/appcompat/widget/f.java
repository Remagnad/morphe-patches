package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1025e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ActionBarOverlayLayout f1026h;

    public /* synthetic */ f(ActionBarOverlayLayout actionBarOverlayLayout, int i6) {
        this.f1025e = i6;
        this.f1026h = actionBarOverlayLayout;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f1025e;
        ActionBarOverlayLayout actionBarOverlayLayout = this.f1026h;
        switch (i6) {
            case 0:
                actionBarOverlayLayout.h();
                actionBarOverlayLayout.C = actionBarOverlayLayout.f758j.animate().translationY(0.0f).setListener(actionBarOverlayLayout.D);
                break;
            default:
                actionBarOverlayLayout.h();
                actionBarOverlayLayout.C = actionBarOverlayLayout.f758j.animate().translationY(-actionBarOverlayLayout.f758j.getHeight()).setListener(actionBarOverlayLayout.D);
                break;
        }
    }
}
