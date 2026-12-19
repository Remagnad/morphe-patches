package ie;

import android.graphics.Rect;
import android.view.ViewGroup;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import java.lang.ref.WeakReference;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class g0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WeakReference f14363e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g0(WeakReference weakReference) {
        super(1);
        this.f14363e = weakReference;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        RecentStyler.RecentStyleData recentStyleData = (RecentStyler.RecentStyleData) obj;
        gi.k.m(recentStyleData, "it");
        j0 j0Var = (j0) this.f14363e.get();
        if (j0Var != null) {
            int iWidth = (int) recentStyleData.getTaskViewCoordinate().width();
            j0Var.setOutSideMargin(iWidth);
            int i6 = -iWidth;
            ViewGroup.LayoutParams layoutParams = j0Var.getLayoutParams();
            ViewGroup.MarginLayoutParams marginLayoutParams = layoutParams instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams : null;
            if (marginLayoutParams != null) {
                marginLayoutParams.setMarginStart(i6);
                marginLayoutParams.setMarginEnd(i6);
                j0Var.setLayoutParams(marginLayoutParams);
            }
            WindowBounds windowBounds = recentStyleData.getWindowBounds();
            Rect rect = TaskSceneExtensionKt.toRect(recentStyleData.getTaskViewCoordinate());
            int pageSpacing = recentStyleData.getPageSpacing();
            j0Var.getStyler();
            int i10 = rect.left + iWidth;
            j0Var.setPadding(i10, rect.top, i10 - pageSpacing, windowBounds.getHeight() - rect.bottom);
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(j0Var), null, null, new h0(j0Var, null), 3, null);
        }
        return mm.n.f17980a;
    }
}
