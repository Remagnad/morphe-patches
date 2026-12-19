package eb;

import android.util.Size;

/* JADX INFO: loaded from: classes2.dex */
public final class m3 extends tm.a {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final m3 f9477s = new m3();

    @Override // tm.a
    public final mm.f J(c4 c4Var) {
        int iB = uh.a.B(c4Var);
        Size size = c4Var.f9312c;
        int width = iB - (size.getWidth() / 2);
        int i6 = c4Var.f9317h;
        if (width <= 0) {
            width = i6;
        } else {
            int width2 = size.getWidth() + width;
            Size size2 = c4Var.f9311b;
            if (width2 >= size2.getWidth()) {
                width -= (size.getWidth() + width) - size2.getWidth();
                if (c4Var.f9313d.right == 0) {
                    width -= i6;
                }
            }
        }
        return new mm.f(Integer.valueOf(width), Float.valueOf(size.getWidth() / 2));
    }

    @Override // tm.a
    public final boolean Y(c4 c4Var) {
        Size size = c4Var.f9311b;
        int width = size.getWidth() / 2;
        int[] iArr = c4Var.f9310a;
        if (width > iArr[0]) {
            return size.getWidth() / 2 < c4Var.f9314e.getWidth() + iArr[0];
        }
        return false;
    }
}
