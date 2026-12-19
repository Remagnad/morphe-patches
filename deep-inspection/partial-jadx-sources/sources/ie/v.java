package ie;

import android.graphics.RectF;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ x f14506e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(x xVar) {
        super(1);
        this.f14506e = xVar;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        RecentStyler.RecentStyleData recentStyleData = (RecentStyler.RecentStyleData) obj;
        gi.k.m(recentStyleData, "it");
        WindowBounds windowBounds = recentStyleData.getWindowBounds();
        RectF taskViewCoordinate = recentStyleData.getTaskViewCoordinate();
        float gridExtraGap = recentStyleData.getGridExtraGap();
        x xVar = this.f14506e;
        xVar.getStyler();
        xVar.setPadding(0, (int) taskViewCoordinate.top, 0, (int) (windowBounds.getHeight() - (taskViewCoordinate.height() + (taskViewCoordinate.bottom + (((int) xVar.getContext().getResources().getFraction(R.fraction.grid_task_view_row_gap, windowBounds.getHeight(), 1)) + gridExtraGap)))));
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(xVar), null, null, new w(xVar, null), 3, null);
        return mm.n.f17980a;
    }
}
