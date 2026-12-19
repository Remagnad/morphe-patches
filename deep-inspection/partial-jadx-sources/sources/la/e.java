package la;

import android.graphics.Point;
import android.view.View;
import cn.n;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragShadowInfo;
import com.honeyspace.ui.common.iconview.IconView;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements DragShadowInfo {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f16795a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final DragShadowInfo.Style f16796b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List f16797c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final d f16798d;

    public e(View view, ArrayList arrayList) {
        IconStyle iconStyle;
        IconView iconView = view instanceof IconView ? (IconView) view : null;
        this.f16795a = (iconView == null || (iconStyle = iconView.getIconStyle()) == null) ? 0 : iconStyle.getIconSize();
        this.f16796b = DragShadowInfo.Style.ICON_VIEW;
        ArrayList<View> arrayList2 = new ArrayList(n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((DragItem) it.next()).getView());
        }
        ArrayList arrayList3 = new ArrayList(n.u0(arrayList2, 10));
        for (View view2 : arrayList2) {
            arrayList3.add(view2 instanceof IconView ? ((IconView) view2).getIcon() : null);
        }
        this.f16797c = arrayList3.subList(0, Integer.min(5, arrayList.size()));
        this.f16798d = new d(view, 0);
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final um.e getBadgeUpdater() {
        return this.f16798d;
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final Point getDiffPoint() {
        return DragShadowInfo.DefaultImpls.getDiffPoint(this);
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final int getImageSize() {
        return this.f16795a;
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final List getImages() {
        return this.f16797c;
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final DragShadowInfo.Style getStyle() {
        return this.f16796b;
    }
}
