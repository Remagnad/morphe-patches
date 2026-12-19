package androidx.appcompat.widget;

import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class r1 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1255e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f1256h;

    public /* synthetic */ r1(y1 y1Var, int i6) {
        this.f1255e = i6;
        this.f1256h = y1Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f1255e;
        y1 y1Var = this.f1256h;
        switch (i6) {
            case 1:
                l1 l1Var = y1Var.f1363i;
                if (l1Var != null) {
                    l1Var.setListSelectionHidden(true);
                    l1Var.requestLayout();
                }
                break;
            default:
                l1 l1Var2 = y1Var.f1363i;
                if (l1Var2 != null) {
                    WeakHashMap weakHashMap = y0.y0.f25901a;
                    if (y0.n0.b(l1Var2) && y1Var.f1363i.getCount() > y1Var.f1363i.getChildCount() && y1Var.f1363i.getChildCount() <= y1Var.f1371q) {
                        y1Var.D.setInputMethodMode(2);
                        y1Var.q();
                        break;
                    }
                }
                break;
        }
    }
}
