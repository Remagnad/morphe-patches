package fd;

import android.appwidget.AppWidgetHostView;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.Point;
import android.view.View;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends View.DragShadowBuilder {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ AppWidgetHostView f11156a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Point f11157b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ float f11158c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(AppWidgetHostView appWidgetHostView, Point point, float f10) {
        super(appWidgetHostView);
        this.f11156a = appWidgetHostView;
        this.f11157b = point;
        this.f11158c = f10;
    }

    @Override // android.view.View.DragShadowBuilder
    public final void onDrawShadow(Canvas canvas) {
        Path outlinePath;
        gi.k.m(canvas, "canvas");
        float f10 = this.f11158c;
        canvas.scale(f10, f10);
        AppWidgetHostView appWidgetHostView = this.f11156a;
        if ((appWidgetHostView instanceof HoneyAppWidgetHostView) && (outlinePath = ((HoneyAppWidgetHostView) appWidgetHostView).getOutlinePath()) != null) {
            canvas.clipPath(outlinePath);
        }
        appWidgetHostView.draw(canvas);
    }

    @Override // android.view.View.DragShadowBuilder
    public final void onProvideShadowMetrics(Point point, Point point2) {
        gi.k.m(point, "shadowSize");
        gi.k.m(point2, "shadowTouchPoint");
        AppWidgetHostView appWidgetHostView = this.f11156a;
        point.set(appWidgetHostView.getWidth(), appWidgetHostView.getHeight());
        Point point3 = this.f11157b;
        point2.set(point3.x, point3.y);
    }
}
