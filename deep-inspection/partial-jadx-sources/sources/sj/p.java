package sj;

import android.os.AsyncTask;
import android.text.TextUtils;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.PanelSearchActivity;

/* JADX INFO: loaded from: classes2.dex */
public final class p implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ PanelSearchActivity f22601e;

    public p(PanelSearchActivity panelSearchActivity) {
        this.f22601e = panelSearchActivity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        PanelSearchActivity panelSearchActivity = this.f22601e;
        if (TextUtils.isEmpty(panelSearchActivity.F)) {
            panelSearchActivity.k();
            panelSearchActivity.f7967q.setVisibility(0);
            panelSearchActivity.f7970t.setVisibility(8);
            panelSearchActivity.f7957e = 1;
            return;
        }
        try {
            q qVar = panelSearchActivity.H;
            if (qVar != null) {
                qVar.cancel(true);
            }
            q qVar2 = panelSearchActivity.I;
            if (qVar2 != null) {
                qVar2.cancel(true);
            }
            panelSearchActivity.H = new q(0, panelSearchActivity, panelSearchActivity.F);
            panelSearchActivity.I = new q(1, panelSearchActivity, panelSearchActivity.F);
            panelSearchActivity.H.executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, new Void[0]);
            panelSearchActivity.I.executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, new Void[0]);
        } catch (Exception e3) {
            e3.printStackTrace();
        }
        panelSearchActivity.f7967q.setVisibility(8);
        panelSearchActivity.f7970t.setVisibility(0);
        panelSearchActivity.f7957e = 2;
    }
}
