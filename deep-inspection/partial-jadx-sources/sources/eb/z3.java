package eb;

import android.graphics.Rect;
import android.util.Size;
import com.honeyspace.ui.common.iconview.IconView;

/* JADX INFO: loaded from: classes2.dex */
public enum z3 {
    /* JADX INFO: Fake field, exist only in values array */
    CENTER(new tm.a() { // from class: eb.s3
        @Override // tm.a
        public final mm.f J(c4 c4Var) {
            int width = (c4Var.f9314e.getWidth() / 2) + c4Var.f9310a[0];
            Size size = c4Var.f9312c;
            return new mm.f(Integer.valueOf(width - (size.getWidth() / 2)), Float.valueOf(size.getWidth() / 2));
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
    }),
    /* JADX INFO: Fake field, exist only in values array */
    LEFT(new tm.a() { // from class: eb.t3
        @Override // tm.a
        public final mm.f J(c4 c4Var) {
            mm.f fVar;
            int iconSize;
            int width;
            int iconSize2;
            int width2;
            boolean z2 = c4Var.f9318i;
            int[] iArr = c4Var.f9310a;
            IconView iconView = c4Var.f9314e;
            Size size = c4Var.f9312c;
            if (z2) {
                Size size2 = c4Var.f9311b;
                int width3 = size2.getWidth();
                if (iconView.getHorizontalStyle()) {
                    iconSize2 = iconView.getIconStyle().getIconSize() + iArr[0];
                    width2 = iconView.getPaddingStart();
                } else {
                    iconSize2 = iconView.getIconStyle().getIconSize() + iArr[0];
                    width2 = (iconView.getWidth() - iconView.getIconStyle().getIconSize()) / 2;
                }
                int i6 = (width3 - (width2 + iconSize2)) + c4Var.f9313d.right;
                int i10 = i6 >= 0 ? i6 : 0;
                int width4 = size2.getWidth() - size.getWidth();
                if (i10 > width4) {
                    i10 = width4;
                }
                fVar = new mm.f(Integer.valueOf(i10), Float.valueOf(size.getWidth()));
            } else {
                if (iconView.getHorizontalStyle()) {
                    iconSize = iconView.getIconStyle().getIconSize() + iArr[0];
                    width = iconView.getPaddingStart();
                } else {
                    iconSize = iconView.getIconStyle().getIconSize() + iArr[0];
                    width = (iconView.getWidth() - iconView.getIconStyle().getIconSize()) / 2;
                }
                int width5 = (width + iconSize) - size.getWidth();
                fVar = new mm.f(Integer.valueOf(width5 >= 0 ? width5 : 0), Float.valueOf(size.getWidth()));
            }
            return fVar;
        }

        @Override // tm.a
        public final boolean Y(c4 c4Var) {
            return c4Var.f9311b.getWidth() / 2 < (c4Var.f9314e.getWidth() / 2) + c4Var.f9310a[0];
        }
    }),
    /* JADX INFO: Fake field, exist only in values array */
    RIGHT(new tm.a() { // from class: eb.u3
        @Override // tm.a
        public final mm.f J(c4 c4Var) {
            mm.f fVar;
            int i6;
            int width;
            int i10;
            int width2;
            boolean z2 = c4Var.f9318i;
            Float fValueOf = Float.valueOf(0.0f);
            int[] iArr = c4Var.f9310a;
            IconView iconView = c4Var.f9314e;
            Size size = c4Var.f9312c;
            Size size2 = c4Var.f9311b;
            if (z2) {
                int width3 = size2.getWidth();
                if (iconView.getHorizontalStyle()) {
                    i10 = iArr[0];
                    width2 = iconView.getPaddingStart();
                } else {
                    i10 = iArr[0];
                    width2 = (iconView.getWidth() - iconView.getIconStyle().getIconSize()) / 2;
                }
                Rect rect = c4Var.f9313d;
                int width4 = ((width3 - (width2 + i10)) + rect.right) - size.getWidth();
                int i11 = rect.right;
                if (width4 < i11) {
                    width4 = i11;
                }
                fVar = new mm.f(Integer.valueOf(width4), fValueOf);
            } else {
                int width5 = size2.getWidth() - size.getWidth();
                if (iconView.getHorizontalStyle()) {
                    i6 = iArr[0];
                    width = iconView.getPaddingStart();
                } else {
                    i6 = iArr[0];
                    width = (iconView.getWidth() - iconView.getIconStyle().getIconSize()) / 2;
                }
                int i12 = width + i6;
                if (width5 > i12) {
                    width5 = i12;
                }
                fVar = new mm.f(Integer.valueOf(width5), fValueOf);
            }
            return fVar;
        }

        @Override // tm.a
        public final boolean Y(c4 c4Var) {
            return c4Var.f9311b.getWidth() / 2 > (c4Var.f9314e.getWidth() / 2) + c4Var.f9310a[0];
        }
    });


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final tm.a f9664e;

    z3(tm.a aVar) {
        this.f9664e = aVar;
    }
}
