package cl;

import android.util.Log;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.app.honeyspace.edge.ui.view.RefreshLayout;
import com.sec.android.app.launcher.bnr.SCloudBnrMain;
import com.sec.android.app.launcher.search.SearchActivity;
import com.sec.android.app.launcher.search.dex.SearchService;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class j implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f4669e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f4670h;

    public /* synthetic */ j(int i6, Object obj) {
        this.f4669e = i6;
        this.f4670h = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f4669e;
        Object obj = this.f4670h;
        switch (i6) {
            case 0:
                m mVar = (m) obj;
                Log.i("m", "Refresh expired: " + mVar.f4680o);
                RefreshLayout refreshLayout = mVar.f4680o;
                if (refreshLayout != null) {
                    refreshLayout.setRefreshing(false);
                    mVar.f4680o.setEnabled(false);
                    mVar.f4682q = null;
                }
                break;
            case 1:
                SCloudBnrMain sCloudBnrMain = (SCloudBnrMain) obj;
                gi.k.m(sCloudBnrMain, "this$0");
                il.b.Companion.getClass();
                LogTagBuildersKt.info(sCloudBnrMain, "restoreCoverWithMain - " + il.b.restoreCoverWithMain);
                if (!il.b.restoreCoverWithMain) {
                    il.b.restoreCoverWithMain = false;
                } else {
                    BuildersKt__Builders_commonKt.launch$default(sCloudBnrMain.getScope(), null, null, new il.h(sCloudBnrMain, null), 3, null);
                }
                break;
            case 2:
                int i10 = SearchActivity.f8179t;
                ((SearchActivity) obj).d();
                break;
            default:
                SearchService searchService = (SearchService) obj;
                int i11 = SearchService.f8190u;
                gi.k.m(searchService, "this$0");
                Log.i(searchService.f8191k, "closeService");
                searchService.stopUiSupportService();
                break;
        }
    }
}
