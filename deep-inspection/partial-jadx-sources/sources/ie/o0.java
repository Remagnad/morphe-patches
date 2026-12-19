package ie;

import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: loaded from: classes2.dex */
public final class o0 implements oe.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f14424a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ f.o f14425b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ qe.m f14426c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f14427d;

    public o0(f.o oVar, qe.m mVar, RecyclerView recyclerView) {
        this.f14425b = oVar;
        this.f14426c = mVar;
        this.f14427d = recyclerView;
    }

    @Override // oe.a
    public final int a(View view, View view2) {
        int left;
        int left2;
        switch (this.f14424a) {
            case 0:
                left = view2.getLeft();
                left2 = view.getLeft();
                break;
            default:
                left = view2.getLeft();
                left2 = view.getLeft();
                break;
        }
        return left - left2;
    }

    @Override // oe.a
    public final float b(View view, View view2) {
        switch (this.f14424a) {
            case 0:
                return 0.0f;
            default:
                return view2.getElevation() - view.getElevation();
        }
    }

    @Override // oe.a
    public final boolean c() {
        return true;
    }

    @Override // oe.a
    public final boolean d(int i6, int i10) {
        switch (this.f14424a) {
            case 0:
                return false;
            default:
                return i6 == 0 && i10 == 1;
        }
    }

    @Override // oe.a
    public final void e(View view, float f10) {
        int i6 = this.f14424a;
        RecyclerView recyclerView = this.f14427d;
        f.o oVar = this.f14425b;
        qe.m mVar = this.f14426c;
        switch (i6) {
            case 0:
                view.setAlpha(1 - je.b.f15504g.getInterpolation(Math.min(Math.abs(((qe.p) mVar).f20919m.y / view.getHeight()), 1.0f)));
                view.setTranslationZ(Float.MAX_VALUE);
                ((qe.k) ((oe.b) oVar.f10082h)).e(recyclerView, view, f10);
                break;
            default:
                oVar.getClass();
                f.o.e(view, mVar);
                ((qe.k) ((oe.b) oVar.f10082h)).e(recyclerView, view, f10);
                break;
        }
    }

    @Override // oe.a
    public final boolean f() {
        switch (this.f14424a) {
            case 0:
                return false;
            default:
                return true;
        }
    }

    public o0(qe.m mVar, f.o oVar, RecyclerView recyclerView) {
        this.f14426c = mVar;
        this.f14425b = oVar;
        this.f14427d = recyclerView;
    }
}
