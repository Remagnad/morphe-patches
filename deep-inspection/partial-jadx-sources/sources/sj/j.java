package sj;

import android.content.ComponentName;
import android.os.Message;
import android.view.View;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.PanelSearchActivity;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class j implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ l f22587e;

    public j(l lVar) {
        this.f22587e = lVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        l lVar = this.f22587e;
        if (lVar.f22595l != null) {
            int iIntValue = ((Integer) view.getTag()).intValue();
            n0.f fVar = lVar.f22595l;
            int id2 = view.getId();
            yj.b bVar = ((k) lVar.f22591h.get(iIntValue)).f22588a;
            PanelSearchActivity panelSearchActivity = (PanelSearchActivity) fVar.f17989h;
            boolean z2 = PanelSearchActivity.L;
            panelSearchActivity.getClass();
            if (id2 == R.id.panel_edit) {
                if (bVar != null) {
                    gi.k.Q(panelSearchActivity.getBaseContext(), SALoggingId.EdgeSearch.SCREEN_ID, SALoggingId.EdgeSearch.SEARCH_EDIT, bVar.f26156n);
                    ComponentName componentName = bVar.f26157o;
                    if (componentName != null) {
                        panelSearchActivity.f7973x.removeMessages(-3);
                        f.l lVar2 = panelSearchActivity.f7973x;
                        lVar2.sendMessageDelayed(lVar2.obtainMessage(-3, bVar.f26151i, 0, componentName), 300L);
                        return;
                    }
                    return;
                }
                return;
            }
            if (id2 == R.id.check_button || id2 == R.id.edge_settings_layout || id2 == R.id.panel_preview) {
                Message messageObtainMessage = panelSearchActivity.f7973x.obtainMessage(iIntValue);
                messageObtainMessage.obj = bVar;
                if (panelSearchActivity.f7973x.hasMessages(iIntValue)) {
                    panelSearchActivity.f7973x.removeMessages(iIntValue);
                    panelSearchActivity.f7973x.sendMessageDelayed(messageObtainMessage, 300L);
                } else {
                    panelSearchActivity.f7973x.sendMessage(messageObtainMessage);
                }
                gi.k.Q(panelSearchActivity.getBaseContext(), SALoggingId.EdgeSearch.SCREEN_ID, SALoggingId.EdgeSearch.SEARCH_INSTALLED, bVar.f26156n);
            }
        }
    }
}
