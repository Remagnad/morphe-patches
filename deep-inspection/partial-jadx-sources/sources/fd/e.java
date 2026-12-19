package fd;

import android.appwidget.AppWidgetHostView;
import android.content.ClipData;
import android.content.Context;
import android.graphics.Point;
import android.graphics.PointF;
import android.view.View;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.util.VibratorUtil;
import of.n2;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class e implements View.OnLongClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11044e = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f11045h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ LogTag f11046i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f11047j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Object f11048k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Object f11049l;

    public /* synthetic */ e(h hVar, AppWidgetHostView appWidgetHostView, cd.e eVar, int i6, PointF pointF) {
        this.f11046i = hVar;
        this.f11047j = appWidgetHostView;
        this.f11048k = eVar;
        this.f11045h = i6;
        this.f11049l = pointF;
    }

    @Override // android.view.View.OnLongClickListener
    public final boolean onLongClick(View view) {
        int i6 = this.f11044e;
        Object obj = this.f11049l;
        Object obj2 = this.f11048k;
        Object obj3 = this.f11047j;
        LogTag logTag = this.f11046i;
        switch (i6) {
            case 0:
                h hVar = (h) logTag;
                AppWidgetHostView appWidgetHostView = (AppWidgetHostView) obj3;
                cd.e eVar = (cd.e) obj2;
                PointF pointF = (PointF) obj;
                gi.k.m(hVar, "this$0");
                gi.k.m(appWidgetHostView, "$view");
                gi.k.m(eVar, "$child");
                gi.k.m(pointF, "$pointF");
                gi.k.l(view, "it");
                VibratorUtil.performHapticFeedback$default(hVar.f11062l, view, 0, 2, null);
                c cVar = hVar.f11067q;
                if (cVar == null) {
                    return true;
                }
                float fQ = hVar.f11061k.q();
                y yVar = (y) cVar;
                cd.f fVar = eVar.f4532a;
                gi.k.m(fVar, ParserConstants.TAG_ITEM);
                ClipData clipData = new ClipData("", new String[]{""}, new ClipData.Item(""));
                int[] iArr = new int[2];
                appWidgetHostView.getLocationOnScreen(iArr);
                Point point = new Point((int) (pointF.x - iArr[0]), (int) (pointF.y - iArr[1]));
                appWidgetHostView.startDragAndDrop(clipData, new x(appWidgetHostView, point, fQ), new DragInfo(uh.a.O(new DragItem(appWidgetHostView, fVar, point, null, 0, 24, null)), new DragType(HomeScreen.StackedWidgetEdit.INSTANCE, HoneyType.STACKEDWIDGET, null, yVar.f11165m.f7145r, null, 20, null), new v(0, yVar), new w(yVar)), 768);
                appWidgetHostView.setVisibility(4);
                int i10 = this.f11045h;
                yVar.f11175x = i10;
                LogTagBuildersKt.info(yVar, "startDrag at " + i10 + " ");
                return true;
            default:
                n2 n2Var = (n2) logTag;
                Context context = (Context) obj3;
                int i11 = this.f11045h;
                Point point2 = (Point) obj2;
                lf.h0 h0Var = (lf.h0) obj;
                if (gi.k.d(n2Var.f19187e.N(), HomeScreen.Drag.INSTANCE)) {
                    LogTagBuildersKt.info(n2Var, "skip long click widget in drag state");
                    return true;
                }
                gi.k.l(context, "context");
                gi.k.l(view, "it");
                return n2.a(n2Var, context, i11, point2, h0Var, view);
        }
    }

    public /* synthetic */ e(n2 n2Var, Context context, int i6, Point point, lf.h0 h0Var) {
        this.f11046i = n2Var;
        this.f11047j = context;
        this.f11045h = i6;
        this.f11048k = point;
        this.f11049l = h0Var;
    }
}
