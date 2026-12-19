package of;

import android.graphics.Point;
import android.view.View;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragShadowInfo;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.widget.SpannableView;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class b2 implements DragShadowInfo {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Point f18952a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f18953b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List f18954c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final la.d f18955d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ View f18956e;

    public b2(Point point, View view, ArrayList arrayList) {
        IconStyle iconStyle;
        this.f18956e = view;
        this.f18952a = point;
        IconView iconView = view instanceof IconView ? (IconView) view : null;
        this.f18953b = (iconView == null || (iconStyle = iconView.getIconStyle()) == null) ? 0 : iconStyle.getIconSize();
        ArrayList<View> arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((DragItem) it.next()).getView());
        }
        ArrayList arrayList3 = new ArrayList(cn.n.u0(arrayList2, 10));
        for (View view2 : arrayList2) {
            arrayList3.add(view2 instanceof IconView ? ((IconView) view2).getIcon() : null);
        }
        this.f18954c = arrayList3.subList(0, Integer.min(5, arrayList.size()));
        this.f18955d = new la.d(view, 3);
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final um.e getBadgeUpdater() {
        return this.f18955d;
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final Point getDiffPoint() {
        return this.f18952a;
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final int getImageSize() {
        return this.f18953b;
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final List getImages() {
        return this.f18954c;
    }

    @Override // com.honeyspace.ui.common.drag.DragShadowInfo
    public final DragShadowInfo.Style getStyle() {
        View view = this.f18956e;
        if (view instanceof IconView) {
            return DragShadowInfo.Style.ICON_VIEW;
        }
        return view instanceof SpannableView ? DragShadowInfo.Style.SPANNABLE_VIEW : DragShadowInfo.Style.DEFAULT;
    }
}
