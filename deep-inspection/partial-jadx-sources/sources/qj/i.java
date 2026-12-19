package qj;

import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.util.Log;
import android.view.View;
import com.samsung.app.honeyspace.edge.cocktailsettings.OpenSourceLicense;
import com.samsung.app.honeyspace.edge.cocktailsettings.OpenSourceLicenseList;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.HistoryView;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.samsung.app.honeyspace.edge.fromrecent.viewmodel.FromRecentViewModel;
import sj.o;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class i implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20950e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f20951h;

    public /* synthetic */ i(int i6, Object obj) {
        this.f20950e = i6;
        this.f20951h = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f20950e;
        Object obj = this.f20951h;
        switch (i6) {
            case 0:
                j jVar = (j) obj;
                jVar.getClass();
                h hVar = (h) view.getTag();
                OpenSourceLicenseList openSourceLicenseList = jVar.f20954i;
                Intent intent = new Intent(openSourceLicenseList, (Class<?>) OpenSourceLicense.class);
                intent.putExtra("license_app_label", hVar.f20948a.getText());
                intent.putExtra("license_name", hVar.f20949b);
                try {
                    openSourceLicenseList.startActivity(intent);
                } catch (ActivityNotFoundException e3) {
                    Log.e("Edge.OpenSourceLicenseList", e3.toString());
                    return;
                }
                break;
            case 1:
                HistoryView historyView = (HistoryView) obj;
                sj.h hVar2 = historyView.f7953e;
                if (hVar2 != null) {
                    o oVar = (o) hVar2;
                    oVar.f22600e.G.post(new com.honeyspace.ui.common.widget.a(27, oVar));
                    gi.k.O(historyView.getContext(), SALoggingId.EdgeSearch.SCREEN_ID, SALoggingId.EdgeSearch.HISTORY_TEXT_CLEAR);
                }
                break;
            default:
                qk.c cVar = (qk.c) obj;
                bn.o[] oVarArr = qk.c.f20978u;
                gi.k.m(cVar, "this$0");
                FromRecentViewModel fromRecentViewModel = cVar.f20980h;
                fromRecentViewModel.f8037x.setValue("");
                fromRecentViewModel.f8036v.setValue(Boolean.FALSE);
                break;
        }
    }
}
