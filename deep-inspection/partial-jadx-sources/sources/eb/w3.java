package eb;

import android.util.Size;

/* JADX INFO: loaded from: classes2.dex */
public final class w3 extends tm.a {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final w3 f9621s = new w3();

    @Override // tm.a
    public final mm.f J(c4 c4Var) {
        int iZ = uh.a.z(c4Var);
        Size size = c4Var.f9312c;
        int height = (size.getHeight() / 2) + iZ;
        int iZ2 = uh.a.z(c4Var) - (size.getHeight() / 2);
        Size size2 = c4Var.f9311b;
        if (height > size2.getHeight()) {
            iZ2 -= height - size2.getHeight();
        } else {
            int i6 = c4Var.f9319j.top + c4Var.f9320k;
            if (iZ2 <= i6) {
                iZ2 = i6;
            } else {
                int i10 = c4Var.f9317h;
                if (iZ2 <= i10) {
                    iZ2 += i10;
                }
            }
        }
        return new mm.f(Integer.valueOf(iZ2), Float.valueOf(0.0f));
    }

    @Override // tm.a
    public final boolean Y(c4 c4Var) {
        return true;
    }
}
