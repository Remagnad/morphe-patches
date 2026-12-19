package ka;

import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class y0 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16407e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f16408h;

    public /* synthetic */ y0(View view, int i6) {
        this.f16407e = i6;
        this.f16408h = view;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f16407e;
        View view = this.f16408h;
        switch (i6) {
            case 0:
                view.performClick();
                break;
            case 1:
                view.performClick();
                break;
            case 2:
                view.performClick();
                break;
            case 3:
                view.performClick();
                break;
            default:
                view.performClick();
                break;
        }
    }
}
