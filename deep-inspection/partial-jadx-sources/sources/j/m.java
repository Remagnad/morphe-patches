package j;

import android.view.View;
import android.view.animation.Interpolator;
import java.util.ArrayList;
import java.util.Iterator;
import y0.j1;
import y0.k1;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Interpolator f14700c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public k1 f14701d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f14702e;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f14699b = -1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final l f14703f = new l(this);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f14698a = new ArrayList();

    public final void a() {
        if (this.f14702e) {
            Iterator it = this.f14698a.iterator();
            while (it.hasNext()) {
                ((j1) it.next()).b();
            }
            this.f14702e = false;
        }
    }

    public final void b() {
        View view;
        if (this.f14702e) {
            return;
        }
        for (j1 j1Var : this.f14698a) {
            long j10 = this.f14699b;
            if (j10 >= 0) {
                j1Var.c(j10);
            }
            Interpolator interpolator = this.f14700c;
            if (interpolator != null && (view = (View) j1Var.f25867a.get()) != null) {
                view.animate().setInterpolator(interpolator);
            }
            if (this.f14701d != null) {
                j1Var.d(this.f14703f);
            }
            View view2 = (View) j1Var.f25867a.get();
            if (view2 != null) {
                view2.animate().start();
            }
        }
        this.f14702e = true;
    }
}
