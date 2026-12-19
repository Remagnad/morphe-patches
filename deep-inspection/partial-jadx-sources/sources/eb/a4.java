package eb;

import com.honeyspace.ui.common.iconview.IconView;

/* JADX INFO: loaded from: classes2.dex */
public enum a4 {
    /* JADX INFO: Fake field, exist only in values array */
    TOP(v3.f9601s),
    /* JADX INFO: Fake field, exist only in values array */
    BOTTOM(new tm.a() { // from class: eb.r3
        @Override // tm.a
        public final mm.f J(c4 c4Var) {
            int iconSize;
            IconView iconView = c4Var.f9314e;
            boolean horizontalStyle = iconView.getHorizontalStyle();
            int[] iArr = c4Var.f9310a;
            if (horizontalStyle) {
                iconSize = ((iconView.getHeight() - iconView.getIconStyle().getIconSize()) / 2) + iconView.getIconStyle().getIconSize() + iArr[1];
            } else {
                iconSize = iconView.getIconStyle().getIconSize() + iconView.getPaddingTop() + iArr[1];
            }
            return new mm.f(Integer.valueOf(iconSize + c4Var.f9316g), Float.valueOf(0.0f));
        }

        @Override // tm.a
        public final boolean Y(c4 c4Var) {
            return (c4Var.f9320k / 2) + (c4Var.f9311b.getHeight() / 2) > (c4Var.f9314e.getHeight() / 2) + c4Var.f9310a[1];
        }
    });


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final tm.a f9279e;

    a4(tm.a aVar) {
        this.f9279e = aVar;
    }
}
