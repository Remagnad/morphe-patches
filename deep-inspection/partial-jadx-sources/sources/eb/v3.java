package eb;

import android.util.Size;
import com.honeyspace.ui.common.iconview.IconView;

/* JADX INFO: loaded from: classes2.dex */
public final class v3 extends tm.a {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final v3 f9601s = new v3();

    @Override // tm.a
    public final mm.f J(c4 c4Var) {
        int paddingTop;
        IconView iconView = c4Var.f9314e;
        boolean horizontalStyle = iconView.getHorizontalStyle();
        int[] iArr = c4Var.f9310a;
        if (horizontalStyle) {
            paddingTop = ((iconView.getHeight() - iconView.getIconStyle().getIconSize()) / 2) + iArr[1];
        } else {
            paddingTop = iconView.getPaddingTop() + iArr[1];
        }
        Size size = c4Var.f9312c;
        int height = (paddingTop - size.getHeight()) - c4Var.f9316g;
        int i6 = (c4Var.f9319j.top * 2) + c4Var.f9320k;
        if (height < i6) {
            height = i6;
        }
        return new mm.f(Integer.valueOf(height), Float.valueOf(size.getHeight()));
    }

    @Override // tm.a
    public final boolean Y(c4 c4Var) {
        return (c4Var.f9320k / 2) + (c4Var.f9311b.getHeight() / 2) < (c4Var.f9314e.getHeight() / 2) + c4Var.f9310a[1];
    }
}
