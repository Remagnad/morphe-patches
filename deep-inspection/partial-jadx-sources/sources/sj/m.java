package sj;

import android.view.View;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.PanelSearchActivity;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class m implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22598e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PanelSearchActivity f22599h;

    public /* synthetic */ m(PanelSearchActivity panelSearchActivity, int i6) {
        this.f22598e = i6;
        this.f22599h = panelSearchActivity;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f22598e;
        PanelSearchActivity panelSearchActivity = this.f22599h;
        switch (i6) {
            case 0:
                boolean z2 = PanelSearchActivity.L;
                hi.a.x0(panelSearchActivity.getBaseContext());
                gi.k.O(panelSearchActivity.getBaseContext(), SALoggingId.EdgeSearch.SCREEN_ID, SALoggingId.EdgeSearch.SEARCH_GALAXY_APPS);
                break;
            case 1:
                boolean z3 = PanelSearchActivity.L;
                gi.k.O(panelSearchActivity.getBaseContext(), SALoggingId.EdgeSearch.SCREEN_ID, SALoggingId.Common.NAVIGATE_UP);
                panelSearchActivity.onBackPressed();
                break;
            case 2:
                PanelSearchActivity.h(panelSearchActivity, view);
                break;
            case 3:
                panelSearchActivity.f7960j.setText("");
                gi.k.O(panelSearchActivity.getBaseContext(), SALoggingId.EdgeSearch.SCREEN_ID, SALoggingId.EdgeSearch.SEARCH_CANCEL);
                break;
            default:
                boolean z9 = PanelSearchActivity.L;
                gi.k.O(panelSearchActivity.getBaseContext(), SALoggingId.EdgeSearch.SCREEN_ID, SALoggingId.EdgeSearch.SEARCH_TEXT);
                break;
        }
    }
}
