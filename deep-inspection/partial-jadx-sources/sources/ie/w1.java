package ie;

import android.graphics.Rect;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class w1 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ y1 f14512e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w1(y1 y1Var) {
        super(1);
        this.f14512e = y1Var;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        RecentStyler.RecentStyleData recentStyleData = (RecentStyler.RecentStyleData) obj;
        gi.k.m(recentStyleData, "it");
        int iHeight = (int) recentStyleData.getTaskViewCoordinate().height();
        y1 y1Var = this.f14512e;
        y1Var.setOutSideMargin(iHeight);
        int i6 = -iHeight;
        y1Var.G(i6, i6);
        WindowBounds windowBounds = recentStyleData.getWindowBounds();
        Rect rect = TaskSceneExtensionKt.toRect(recentStyleData.getTaskViewCoordinate());
        int dimensionPixelSize = y1Var.getContext().getResources().getDimensionPixelSize(R.dimen.vertical_list_page_spacing);
        int height = windowBounds.getHeight() - (y1Var.getStyler().getRecent().getValue().getTopTaskCount() * (rect.height() + dimensionPixelSize));
        int bottomTaskCount = y1Var.getStyler().getRecent().getValue().getBottomTaskCount() * (rect.height() + dimensionPixelSize);
        RecentStyler styler = y1Var.getStyler();
        int i10 = rect.left;
        y1Var.setPadding(i10, height + iHeight, i10, iHeight + bottomTaskCount);
        StringBuilder sbS = android.support.v4.media.e.s("setPadding left : ", rect.left, ", topPadding : ", height, ", bottomPadding : ");
        sbS.append(bottomTaskCount);
        LogTagBuildersKt.info(styler, sbS.toString());
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(y1Var), null, null, new x1(y1Var, null), 3, null);
        return mm.n.f17980a;
    }
}
