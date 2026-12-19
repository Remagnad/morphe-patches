package eb;

import android.graphics.Point;
import android.view.View;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragShadowInfo;
import com.honeyspace.ui.common.iconview.IconView;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class h2 implements DragShadowInfo {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f9387a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final DragShadowInfo.Style f9388b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List f9389c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final la.d f9390d;

    public h2(View view, ArrayList arrayList) {
        IconStyle iconStyle;
        IconView iconView = view instanceof IconView ? (IconView) view : null;
        this.f9387a = (iconView == null || (iconStyle = iconView.getIconStyle()) == null) ? 0 : iconStyle.getIconSize();
        this.f9388b = DragShadowInfo.Style.ICON_VIEW;
        ArrayList<View> arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((DragItem) it.next()).getView());
        }
        ArrayList arrayList3 = new ArrayList(cn.n.u0(arrayList2, 10));
        for (View view2 : arrayList2) {
            arrayList3.add(view2 instanceof IconView ? ((IconView) view2).getIcon() : null);
        }
        this.f9389c = arrayList3.subList(0, Integer.min(5, arrayList.size()));
        this.f9390d = new la.d(view, 1);
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final um.e getBadgeUpdater() {
        return this.f9390d;
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final Point getDiffPoint() {
        return DragShadowInfo.DefaultImpls.getDiffPoint(this);
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final int getImageSize() {
        return this.f9387a;
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final List getImages() {
        return this.f9389c;
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final DragShadowInfo.Style getStyle() {
        return this.f9388b;
    }
}
