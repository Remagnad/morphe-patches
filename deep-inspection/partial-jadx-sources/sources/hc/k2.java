package hc;

import android.graphics.Rect;
import android.view.View;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class k2 implements View.OnLayoutChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13368e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m2 f13369h;

    public /* synthetic */ k2(m2 m2Var, int i6) {
        this.f13368e = i6;
        this.f13369h = m2Var;
    }

    @Override // android.view.View.OnLayoutChangeListener
    public final void onLayoutChange(View view, int i6, int i10, int i11, int i12, int i13, int i14, int i15, int i16) {
        switch (this.f13368e) {
            case 0:
                gi.k.m(view, "view");
                view.removeOnLayoutChangeListener(this);
                m2.a(this.f13369h);
                return;
            default:
                gi.k.m(view, "view");
                m2 m2Var = this.f13369h;
                ec.i iVar = m2Var.f13408o;
                if (iVar == null) {
                    gi.k.Z("binding");
                    throw null;
                }
                View root = iVar.getRoot();
                gi.k.l(root, "binding.root");
                synchronized (m2Var.f13409p) {
                    int[] iArr = new int[2];
                    root.getLocationOnScreen(iArr);
                    int i17 = iArr[0];
                    m2Var.f13407n = new Rect(i17, iArr[1], root.getWidth() + i17, iArr[1] + root.getHeight() + m2Var.getContext().getResources().getDimensionPixelSize(R.dimen.preview_window_pos_adjust));
                }
                ec.i iVar2 = this.f13369h.f13408o;
                if (iVar2 != null) {
                    iVar2.getRoot().removeOnLayoutChangeListener(this);
                    return;
                } else {
                    gi.k.Z("binding");
                    throw null;
                }
        }
    }
}
