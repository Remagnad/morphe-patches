package ob;

import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.drawable.Drawable;
import android.view.View;
import com.honeyspace.ui.common.iconview.IconView;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends View.DragShadowBuilder {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f18856a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ View f18857b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(View view, int i6) {
        super(view);
        this.f18856a = i6;
        this.f18857b = view;
    }

    @Override // android.view.View.DragShadowBuilder
    public final void onDrawShadow(Canvas canvas) {
        Drawable icon;
        int i6 = this.f18856a;
        View view = this.f18857b;
        switch (i6) {
            case 0:
                k.m(canvas, "canvas");
                k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                Drawable icon2 = ((IconView) view).getIcon();
                if (icon2 != null) {
                    icon2.draw(canvas);
                }
                break;
            case 1:
                k.m(canvas, "canvas");
                k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                Drawable icon3 = ((IconView) view).getIcon();
                if (icon3 != null) {
                    icon3.draw(canvas);
                }
                break;
            case 2:
                k.m(canvas, "canvas");
                view.draw(canvas);
                break;
            case 3:
                k.m(canvas, "canvas");
                if ((view instanceof IconView) && (icon = ((IconView) view).getIcon()) != null) {
                    icon.draw(canvas);
                    break;
                }
                break;
            default:
                k.m(canvas, "canvas");
                view.draw(canvas);
                break;
        }
    }

    @Override // android.view.View.DragShadowBuilder
    public final void onProvideShadowMetrics(Point point, Point point2) {
        int i6 = this.f18856a;
        View view = this.f18857b;
        switch (i6) {
            case 2:
                k.m(point, "shadowSize");
                k.m(point2, "shadowTouchPoint");
                point.set(view.getWidth(), view.getHeight());
                point2.set(view.getWidth() / 2, view.getHeight() / 2);
                break;
            case 3:
                k.m(point, "shadowSize");
                k.m(point2, "shadowTouchPoint");
                if (view instanceof IconView) {
                    IconView iconView = (IconView) view;
                    point.set(iconView.getIconStyle().getIconSize(), iconView.getIconStyle().getIconSize());
                    point2.set(iconView.getIconStyle().getIconSize() / 2, iconView.getIconStyle().getIconSize() / 2);
                }
                break;
            case 4:
                k.m(point, "shadowSize");
                k.m(point2, "shadowTouchPoint");
                point.set(view.getWidth(), view.getHeight());
                point2.set(view.getWidth() / 2, view.getHeight() / 2);
                break;
            default:
                super.onProvideShadowMetrics(point, point2);
                break;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(IconView iconView, View view) {
        super(iconView);
        this.f18856a = 3;
        this.f18857b = view;
    }
}
