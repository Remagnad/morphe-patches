package ic;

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
public final class i implements DragShadowInfo {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final DragShadowInfo.Style f14241a = DragShadowInfo.Style.ICON_VIEW;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f14242b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List f14243c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final la.d f14244d;

    public i(View view, ArrayList arrayList) {
        IconStyle iconStyle;
        IconView iconView = view instanceof IconView ? (IconView) view : null;
        this.f14242b = (iconView == null || (iconStyle = iconView.getIconStyle()) == null) ? 0 : iconStyle.getIconSize();
        ArrayList<View> arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((DragItem) it.next()).getView());
        }
        ArrayList arrayList3 = new ArrayList(cn.n.u0(arrayList2, 10));
        for (View view2 : arrayList2) {
            arrayList3.add(view2 instanceof IconView ? ((IconView) view2).getIcon() : null);
        }
        this.f14243c = arrayList3.subList(0, Integer.min(5, arrayList.size()));
        this.f14244d = new la.d(view, 2);
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final um.e getBadgeUpdater() {
        return this.f14244d;
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final Point getDiffPoint() {
        return DragShadowInfo.DefaultImpls.getDiffPoint(this);
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final int getImageSize() {
        return this.f14242b;
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final List getImages() {
        return this.f14243c;
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final DragShadowInfo.Style getStyle() {
        return this.f14241a;
    }
}
