package la;

import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.drawable.Drawable;
import android.view.View;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.iconview.IconView;
import com.samsung.app.honeyspace.edge.appsedge.common.ui.IconViewContainer;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import ha.q;
import hj.c0;
import ic.x;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends View.DragShadowBuilder {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f16815a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ View f16816b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f16817c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ k(View view, Object obj, int i6) {
        super(view);
        this.f16815a = i6;
        this.f16816b = view;
        this.f16817c = obj;
    }

    @Override // android.view.View.DragShadowBuilder
    public final void onDrawShadow(Canvas canvas) {
        IconView iconView;
        Drawable icon;
        int i6 = this.f16815a;
        View view = this.f16816b;
        switch (i6) {
            case 0:
                gi.k.m(canvas, "canvas");
                gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                Drawable icon2 = ((IconView) view).getIcon();
                if (icon2 != null) {
                    icon2.draw(canvas);
                }
                break;
            case 1:
                gi.k.m(canvas, "canvas");
                gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                Drawable icon3 = ((IconView) view).getIcon();
                if (icon3 != null) {
                    icon3.draw(canvas);
                }
                break;
            case 2:
                gi.k.m(canvas, "canvas");
                gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                Drawable icon4 = ((IconView) view).getIcon();
                if (icon4 != null) {
                    icon4.draw(canvas);
                }
                break;
            default:
                gi.k.m(canvas, "canvas");
                c0 c0Var = (c0) this.f16817c;
                canvas.scale(c0Var.f13699i.j(), c0Var.f13699i.j());
                IconViewContainer iconViewContainer = c0Var.f13711u;
                if (iconViewContainer != null && (iconView = iconViewContainer.getIconView()) != null && (icon = iconView.getIcon()) != null) {
                    icon.draw(canvas);
                    break;
                }
                break;
        }
    }

    @Override // android.view.View.DragShadowBuilder
    public final void onProvideShadowMetrics(Point point, Point point2) {
        IconStyle iconStyle;
        int i6 = this.f16815a;
        Object obj = this.f16817c;
        switch (i6) {
            case 0:
                gi.k.m(point, "shadowSize");
                gi.k.m(point2, "shadowTouchPoint");
                q qVar = (q) ((l) obj).f16819h.J().getValue();
                if (qVar != null && (iconStyle = qVar.f12999r) != null) {
                    int iconSize = iconStyle.getIconSize();
                    point.set(iconSize, iconSize);
                    int i10 = iconSize / 2;
                    point2.set(i10, i10);
                    break;
                }
                break;
            case 1:
                gi.k.m(point, "shadowSize");
                gi.k.m(point2, "shadowTouchPoint");
                IconStyle iconStyle2 = ((fb.b) obj).f10945h.I;
                if (iconStyle2 != null) {
                    int iconSize2 = iconStyle2.getIconSize();
                    point.set(iconSize2, iconSize2);
                    int i11 = iconSize2 / 2;
                    point2.set(i11, i11);
                }
                break;
            case 2:
                gi.k.m(point, "shadowSize");
                gi.k.m(point2, "shadowTouchPoint");
                x xVar = (x) obj;
                int i12 = xVar.f14297e.J;
                point.set(i12, i12);
                int i13 = xVar.f14297e.J / 2;
                point2.set(i13, i13);
                break;
            default:
                gi.k.m(point, "shadowSize");
                gi.k.m(point2, "shadowTouchPoint");
                IconViewContainer iconViewContainer = (IconViewContainer) this.f16816b;
                IconView iconView = iconViewContainer.getIconView();
                if (iconView != null) {
                    c0 c0Var = (c0) obj;
                    Point lastTouchPoint = iconViewContainer.getLastTouchPoint();
                    int iconSize3 = iconView.getIconStyle().getIconSize();
                    int iJ = (int) (c0Var.f13699i.j() * iconSize3);
                    point.set(iJ, iJ);
                    Point iconCenterPosition = IconView.Companion.getIconCenterPosition(c0Var.f13697e, iconViewContainer.getWidth(), iconViewContainer.getHeight(), iconView.getIconStyle());
                    int i14 = iconSize3 / 2;
                    int i15 = lastTouchPoint.x - (iconCenterPosition.x - i14);
                    int i16 = lastTouchPoint.y - (iconCenterPosition.y - i14);
                    if (i15 >= 0 && i16 >= 0) {
                        float f10 = i15;
                        AppsEdgeViewModel appsEdgeViewModel = c0Var.f13699i;
                        point2.set((int) (appsEdgeViewModel.j() * f10), (int) (appsEdgeViewModel.j() * i16));
                    } else {
                        int i17 = iJ / 2;
                        point2.set(i17, i17);
                    }
                }
                break;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(IconViewContainer iconViewContainer, c0 c0Var) {
        super(iconViewContainer);
        this.f16815a = 3;
        this.f16816b = iconViewContainer;
        this.f16817c = c0Var;
    }
}
