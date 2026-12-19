package fd;

import android.content.Context;
import android.util.Log;
import androidx.lifecycle.Observer;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import java.util.Map;
import kotlinx.coroutines.flow.StateFlow;
import of.b5;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class d0 implements Observer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f11041a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f11042b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f11043c;

    public /* synthetic */ d0(int i6, Object obj, Object obj2) {
        this.f11041a = i6;
        this.f11042b = obj;
        this.f11043c = obj2;
    }

    @Override // androidx.lifecycle.Observer
    public final void onChanged(Object obj) {
        String str;
        int iIntValue;
        int i6 = this.f11041a;
        Object obj2 = this.f11043c;
        Object obj3 = this.f11042b;
        switch (i6) {
            case 0:
                h hVar = (h) obj3;
                v0 v0Var = (v0) obj2;
                gi.k.m(hVar, "$editAdapter");
                gi.k.m(v0Var, "this$0");
                hVar.d(v0Var.e().f7150x, v0Var.e().f7146s);
                break;
            case 1:
                b5 b5Var = (b5) obj3;
                kf.m mVar = (kf.m) obj2;
                Integer num = (Integer) obj;
                gi.k.m(b5Var, "this$0");
                gi.k.m(mVar, "$this_bindViews");
                LogTagBuildersKt.info(b5Var, "WorkspacePotViewBinding.bindViews() : pageLoadCount = " + num);
                int i10 = 0;
                boolean zUseCoverData$default = CoverSyncHelper.useCoverData$default(b5Var.f18974s, false, 1, null);
                PreferenceDataSource preferenceDataSource = b5Var.f18978x;
                if (zUseCoverData$default) {
                    StateFlow<Integer> defaultCoverHomePage = preferenceDataSource.getDefaultCoverHomePage();
                    iIntValue = defaultCoverHomePage != null ? defaultCoverHomePage.getValue().intValue() : 0;
                } else {
                    iIntValue = preferenceDataSource.getDefaultHomePage().getValue().intValue();
                }
                gi.k.l(num, "it");
                int iIntValue2 = num.intValue();
                while (true) {
                    WorkspaceFastRecyclerView workspaceFastRecyclerView = mVar.f16525j;
                    if (i10 >= iIntValue2) {
                        int i11 = b5Var.j().f7557j;
                        if (i11 != -1) {
                            iIntValue = i11;
                        }
                        workspaceFastRecyclerView.setUpPage(iIntValue);
                    } else {
                        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = workspaceFastRecyclerView.getAdapter();
                        if (adapter != null) {
                            adapter.notifyPageInserted(i10);
                        }
                        i10++;
                    }
                    break;
                }
                break;
            default:
                y1.a aVar = (y1.a) obj3;
                Context context = (Context) obj2;
                rh.a aVar2 = (rh.a) obj;
                aVar.getClass();
                if (aVar2 != null && (str = aVar2.f21767a) != null) {
                    vh.c cVar = (vh.c) ((Map) aVar.f25911b).get(str);
                    if (cVar != null) {
                        if (cVar.f24562a == null) {
                            cVar.f24562a = new wh.b(context);
                        }
                        wh.b bVar = cVar.f24562a;
                        if (aVar.c(aVar2)) {
                            bVar.setCommand(aVar2);
                        }
                        aVar.a(cVar.f24562a, aVar2, cVar.f24564c);
                    } else {
                        Log.w("CommandLiveHost", "empty client for ".concat(str));
                    }
                    break;
                }
                break;
        }
    }
}
