package f;

import android.view.View;
import android.view.ViewGroup;
import android.widget.PopupWindow;
import java.util.WeakHashMap;
import y0.l1;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends l1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f9919a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f9920b;

    public /* synthetic */ a0(int i6, Object obj) {
        this.f9919a = i6;
        this.f9920b = obj;
    }

    @Override // y0.l1, y0.k1
    public final void b() {
        int i6 = this.f9919a;
        Object obj = this.f9920b;
        switch (i6) {
            case 0:
                ((x) obj).f10122h.B.setVisibility(0);
                break;
            case 1:
                l0 l0Var = (l0) obj;
                l0Var.B.setVisibility(0);
                if (l0Var.B.getParent() instanceof View) {
                    View view = (View) l0Var.B.getParent();
                    WeakHashMap weakHashMap = y0.y0.f25901a;
                    y0.o0.c(view);
                }
                break;
        }
    }

    @Override // y0.k1
    public final void c() {
        int i6 = this.f9919a;
        Object obj = this.f9920b;
        switch (i6) {
            case 0:
                x xVar = (x) obj;
                xVar.f10122h.B.setAlpha(1.0f);
                l0 l0Var = xVar.f10122h;
                l0Var.E.d(null);
                l0Var.E = null;
                break;
            case 1:
                l0 l0Var2 = (l0) obj;
                l0Var2.B.setAlpha(1.0f);
                l0Var2.E.d(null);
                l0Var2.E = null;
                break;
            default:
                b0 b0Var = (b0) obj;
                b0Var.f9924b.B.setVisibility(8);
                l0 l0Var3 = b0Var.f9924b;
                PopupWindow popupWindow = l0Var3.C;
                if (popupWindow != null) {
                    popupWindow.dismiss();
                } else if (l0Var3.B.getParent() instanceof View) {
                    View view = (View) l0Var3.B.getParent();
                    WeakHashMap weakHashMap = y0.y0.f25901a;
                    y0.o0.c(view);
                }
                l0Var3.B.h();
                l0Var3.E.d(null);
                l0Var3.E = null;
                ViewGroup viewGroup = l0Var3.G;
                WeakHashMap weakHashMap2 = y0.y0.f25901a;
                y0.o0.c(viewGroup);
                break;
        }
    }
}
