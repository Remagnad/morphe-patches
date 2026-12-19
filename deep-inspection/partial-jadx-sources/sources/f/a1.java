package f;

import android.view.View;
import androidx.appcompat.widget.ActionBarOverlayLayout;
import java.util.WeakHashMap;
import y0.l1;

/* JADX INFO: loaded from: classes.dex */
public final class a1 extends l1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f9921a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ c1 f9922b;

    public /* synthetic */ a1(c1 c1Var, int i6) {
        this.f9921a = i6;
        this.f9922b = c1Var;
    }

    @Override // y0.k1
    public final void c() {
        View view;
        int i6 = this.f9921a;
        c1 c1Var = this.f9922b;
        switch (i6) {
            case 0:
                if (c1Var.f9946o && (view = c1Var.f9938g) != null) {
                    view.setTranslationY(0.0f);
                    c1Var.f9935d.setTranslationY(0.0f);
                }
                c1Var.f9935d.setVisibility(8);
                c1Var.f9935d.setTransitioning(false);
                c1Var.f9950s = null;
                j.b bVar = c1Var.f9942k;
                if (bVar != null) {
                    bVar.a(c1Var.f9941j);
                    c1Var.f9941j = null;
                    c1Var.f9942k = null;
                }
                ActionBarOverlayLayout actionBarOverlayLayout = c1Var.f9934c;
                if (actionBarOverlayLayout != null) {
                    WeakHashMap weakHashMap = y0.y0.f25901a;
                    y0.o0.c(actionBarOverlayLayout);
                }
                break;
            default:
                c1Var.f9950s = null;
                c1Var.f9935d.requestLayout();
                break;
        }
    }
}
