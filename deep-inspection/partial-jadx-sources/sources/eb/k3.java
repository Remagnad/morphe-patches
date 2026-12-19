package eb;

import android.graphics.Insets;
import android.util.Size;

/* JADX INFO: loaded from: classes2.dex */
public final class k3 extends tm.a {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final k3 f9434s = new k3();

    @Override // tm.a
    public final mm.f J(c4 c4Var) {
        boolean z2 = c4Var.f9318i;
        Size size = c4Var.f9311b;
        Insets insets = c4Var.f9319j;
        int width = z2 ? (size.getWidth() - uh.a.B(c4Var)) - insets.right : uh.a.B(c4Var);
        int width2 = c4Var.f9312c.getWidth() / 2;
        int width3 = z2 ? (width - width2) + insets.right : width - width2;
        int i6 = width + width2;
        int i10 = z2 ? insets.right : insets.left;
        int width4 = size.getWidth();
        int i11 = c4Var.f9317h;
        if (i6 > width4) {
            width3 -= (i6 - size.getWidth()) + i11;
        } else if (width3 <= i10) {
            width3 = i10 < i11 ? i11 : i10;
        }
        return new mm.f(Integer.valueOf(width3), Float.valueOf(0.0f));
    }

    @Override // tm.a
    public final boolean Y(c4 c4Var) {
        return true;
    }
}
