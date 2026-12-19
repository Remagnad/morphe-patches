package sj;

import android.os.AsyncTask;
import android.os.Handler;
import android.text.TextUtils;
import androidx.appcompat.widget.v2;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.PanelSearchActivity;

/* JADX INFO: loaded from: classes2.dex */
public final class o implements h, v2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ PanelSearchActivity f22600e;

    public /* synthetic */ o(PanelSearchActivity panelSearchActivity) {
        this.f22600e = panelSearchActivity;
    }

    @Override // androidx.appcompat.widget.v2
    public boolean onQueryTextChange(String str) {
        PanelSearchActivity panelSearchActivity = this.f22600e;
        if (TextUtils.equals(panelSearchActivity.F, str)) {
            return false;
        }
        panelSearchActivity.F = str;
        Handler handler = panelSearchActivity.G;
        p pVar = panelSearchActivity.K;
        handler.removeCallbacks(pVar);
        handler.postDelayed(pVar, 100L);
        return false;
    }

    @Override // androidx.appcompat.widget.v2
    public boolean onQueryTextSubmit(String str) {
        PanelSearchActivity panelSearchActivity = this.f22600e;
        String str2 = panelSearchActivity.F;
        panelSearchActivity.j(new f(str));
        int i6 = 0;
        if (!TextUtils.equals(str2, str)) {
            panelSearchActivity.F = str;
            panelSearchActivity.getClass();
            try {
                q qVar = panelSearchActivity.H;
                int i10 = 1;
                if (qVar != null) {
                    qVar.cancel(true);
                }
                q qVar2 = panelSearchActivity.I;
                if (qVar2 != null) {
                    qVar2.cancel(true);
                }
                panelSearchActivity.H = new q(i6, panelSearchActivity, panelSearchActivity.F);
                panelSearchActivity.I = new q(i10, panelSearchActivity, panelSearchActivity.F);
                panelSearchActivity.H.executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, new Void[0]);
                panelSearchActivity.I.executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, new Void[0]);
            } catch (Exception e3) {
                e3.printStackTrace();
            }
            panelSearchActivity.f7959i.clearFocus();
            panelSearchActivity.f7967q.setVisibility(8);
            panelSearchActivity.f7970t.setVisibility(0);
            panelSearchActivity.f7957e = 2;
            panelSearchActivity.j(new f(str));
        }
        return false;
    }
}
