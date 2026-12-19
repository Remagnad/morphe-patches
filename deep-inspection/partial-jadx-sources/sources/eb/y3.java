package eb;

import android.graphics.Insets;
import android.util.Size;

/* JADX INFO: loaded from: classes2.dex */
public enum y3 {
    /* JADX INFO: Fake field, exist only in values array */
    CENTER(new tm.a() { // from class: eb.q3
        @Override // tm.a
        public final mm.f J(c4 c4Var) {
            int iZ = uh.a.z(c4Var);
            Size size = c4Var.f9312c;
            return new mm.f(Integer.valueOf(iZ - (size.getHeight() / 2)), Float.valueOf(size.getHeight() / 2));
        }

        @Override // tm.a
        public final boolean Y(c4 c4Var) {
            Size size = c4Var.f9311b;
            int height = size.getHeight() / 2;
            int[] iArr = c4Var.f9310a;
            if (height > iArr[1]) {
                if (size.getHeight() / 2 < c4Var.f9314e.getHeight() + iArr[1]) {
                    return true;
                }
            }
            return false;
        }
    }),
    /* JADX INFO: Fake field, exist only in values array */
    LEFT(new tm.a() { // from class: eb.p3
        @Override // tm.a
        public final mm.f J(c4 c4Var) {
            mm.f fVar;
            boolean zL = uh.a.L(c4Var);
            int i6 = c4Var.f9320k;
            Insets insets = c4Var.f9319j;
            Size size = c4Var.f9312c;
            if (zL) {
                int iA = (uh.a.A(c4Var) - size.getHeight()) - c4Var.f9316g;
                int i10 = insets.top + i6;
                if (iA < i10) {
                    iA = i10;
                }
                fVar = new mm.f(Integer.valueOf(iA), Float.valueOf(size.getHeight()));
            } else {
                int iY = uh.a.y(c4Var) - size.getHeight();
                int i11 = insets.top + i6;
                if (iY < i11) {
                    iY = i11;
                }
                fVar = new mm.f(Integer.valueOf(iY), Float.valueOf(size.getHeight()));
            }
            return fVar;
        }

        @Override // tm.a
        public final boolean Y(c4 c4Var) {
            return (c4Var.f9320k / 2) + (c4Var.f9311b.getHeight() / 2) < (c4Var.f9314e.getHeight() / 2) + c4Var.f9310a[1];
        }
    }),
    /* JADX INFO: Fake field, exist only in values array */
    RIGHT(new tm.a() { // from class: eb.l3
        @Override // tm.a
        public final mm.f J(c4 c4Var) {
            boolean zL = uh.a.L(c4Var);
            Float fValueOf = Float.valueOf(0.0f);
            return zL ? new mm.f(Integer.valueOf(uh.a.y(c4Var) + c4Var.f9316g), fValueOf) : new mm.f(Integer.valueOf(uh.a.A(c4Var)), fValueOf);
        }

        @Override // tm.a
        public final boolean Y(c4 c4Var) {
            return (c4Var.f9320k / 2) + (c4Var.f9311b.getHeight() / 2) > (c4Var.f9314e.getHeight() / 2) + c4Var.f9310a[1];
        }
    });


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final tm.a f9650e;

    y3(tm.a aVar) {
        this.f9650e = aVar;
    }
}
