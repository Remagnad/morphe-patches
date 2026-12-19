package eb;

import android.util.Size;
import com.honeyspace.ui.common.iconview.IconView;

/* JADX INFO: loaded from: classes2.dex */
public enum x3 {
    /* JADX INFO: Fake field, exist only in values array */
    CENTER(m3.f9477s),
    /* JADX INFO: Fake field, exist only in values array */
    TOP(new tm.a() { // from class: eb.n3
        @Override // tm.a
        public final mm.f J(c4 c4Var) {
            mm.f fVar;
            int i6;
            int width;
            int width2;
            boolean z2 = c4Var.f9318i;
            int i10 = c4Var.f9315f;
            int[] iArr = c4Var.f9310a;
            IconView iconView = c4Var.f9314e;
            Size size = c4Var.f9312c;
            if (z2) {
                int width3 = c4Var.f9311b.getWidth();
                if (iconView.getHorizontalStyle()) {
                    width2 = iconView.getPaddingStart() + iArr[0];
                } else {
                    width2 = ((iconView.getWidth() - iconView.getIconStyle().getIconSize()) / 2) + iArr[0];
                }
                int i11 = (width3 - width2) + i10;
                fVar = new mm.f(Integer.valueOf(i11 >= 0 ? i11 : 0), Float.valueOf(size.getWidth()));
            } else {
                if (iconView.getHorizontalStyle()) {
                    i6 = iArr[0];
                    width = iconView.getPaddingStart();
                } else {
                    i6 = iArr[0];
                    width = (iconView.getWidth() - iconView.getIconStyle().getIconSize()) / 2;
                }
                int width4 = ((width + i6) - size.getWidth()) - i10;
                fVar = new mm.f(Integer.valueOf(width4 >= 0 ? width4 : 0), Float.valueOf(size.getWidth()));
            }
            return fVar;
        }

        @Override // tm.a
        public final boolean Y(c4 c4Var) {
            return c4Var.f9311b.getWidth() / 2 < (c4Var.f9314e.getWidth() / 2) + c4Var.f9310a[0];
        }
    }),
    /* JADX INFO: Fake field, exist only in values array */
    BOTTOM(new tm.a() { // from class: eb.o3
        @Override // tm.a
        public final mm.f J(c4 c4Var) {
            mm.f fVar;
            int iconSize;
            int width;
            int iconSize2;
            int width2;
            boolean z2 = c4Var.f9318i;
            Float fValueOf = Float.valueOf(0.0f);
            int i6 = c4Var.f9315f;
            int[] iArr = c4Var.f9310a;
            IconView iconView = c4Var.f9314e;
            if (z2) {
                int width3 = c4Var.f9311b.getWidth();
                if (iconView.getHorizontalStyle()) {
                    iconSize2 = iconView.getIconStyle().getIconSize() + iArr[0];
                    width2 = iconView.getPaddingStart();
                } else {
                    iconSize2 = iconView.getIconStyle().getIconSize() + iArr[0];
                    width2 = (iconView.getWidth() - iconView.getIconStyle().getIconSize()) / 2;
                }
                int width4 = ((width3 - (width2 + iconSize2)) - c4Var.f9312c.getWidth()) - i6;
                fVar = new mm.f(Integer.valueOf(width4 >= 0 ? width4 : 0), fValueOf);
            } else {
                if (iconView.getHorizontalStyle()) {
                    iconSize = iconView.getIconStyle().getIconSize() + iArr[0];
                    width = iconView.getPaddingStart();
                } else {
                    iconSize = iconView.getIconStyle().getIconSize() + iArr[0];
                    width = (iconView.getWidth() - iconView.getIconStyle().getIconSize()) / 2;
                }
                int i10 = width + iconSize + i6;
                fVar = new mm.f(Integer.valueOf(i10 >= 0 ? i10 : 0), fValueOf);
            }
            return fVar;
        }

        @Override // tm.a
        public final boolean Y(c4 c4Var) {
            return c4Var.f9311b.getWidth() / 2 > (c4Var.f9314e.getWidth() / 2) + c4Var.f9310a[0];
        }
    });


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final tm.a f9639e;

    x3(tm.a aVar) {
        this.f9639e = aVar;
    }
}
