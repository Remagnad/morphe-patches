package androidx.appcompat.widget;

import android.os.Handler;
import android.widget.AbsListView;

/* JADX INFO: loaded from: classes.dex */
public final class w1 implements AbsListView.OnScrollListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ y1 f1346a;

    public w1(y1 y1Var) {
        this.f1346a = y1Var;
    }

    @Override // android.widget.AbsListView.OnScrollListener
    public final void onScroll(AbsListView absListView, int i6, int i10, int i11) {
    }

    @Override // android.widget.AbsListView.OnScrollListener
    public final void onScrollStateChanged(AbsListView absListView, int i6) {
        if (i6 == 1) {
            y1 y1Var = this.f1346a;
            if ((y1Var.D.getInputMethodMode() == 2) || y1Var.D.getContentView() == null) {
                return;
            }
            Handler handler = y1Var.f1379z;
            r1 r1Var = y1Var.f1376v;
            handler.removeCallbacks(r1Var);
            r1Var.run();
        }
    }
}
