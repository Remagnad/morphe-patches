package el;

import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Intent;
import android.view.View;
import com.samsung.app.honeyspace.edge.ui.panel.RoundedPanelView;
import com.samsung.app.honeyspace.edge.ui.view.SecurityPanelBrReceiver;
import com.samsung.app.honeyspace.edge.ui.view.SecurityPanelView;
import com.samsung.app.honeyspace.edge.ui.view.TimeoutPanelView;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9902e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RoundedPanelView f9903h;

    public /* synthetic */ e(RoundedPanelView roundedPanelView, int i6) {
        this.f9902e = i6;
        this.f9903h = roundedPanelView;
    }

    private void a() {
        SecurityPanelView securityPanelView = (SecurityPanelView) this.f9903h;
        if (securityPanelView.f8099i == null) {
            return;
        }
        Intent intent = new Intent();
        intent.setComponent(new ComponentName(securityPanelView.getContext(), SecurityPanelBrReceiver.class.getName()));
        intent.setAction("com.samsung.app.honeyspace.edge.intent.action.SecurityPanel");
        intent.putExtra("panel_pkg_name", securityPanelView.f8099i.getProvider().getPackageName());
        hi.a.u0(PendingIntent.getBroadcast(securityPanelView.getContext(), 0, intent, 201326592), securityPanelView.getContext());
    }

    private void b() {
        Intent launchIntentForPackage;
        TimeoutPanelView timeoutPanelView = (TimeoutPanelView) this.f9903h;
        if (timeoutPanelView.f8101i == null || timeoutPanelView.f8101i.getProvider() == null || (launchIntentForPackage = timeoutPanelView.getContext().getPackageManager().getLaunchIntentForPackage(timeoutPanelView.f8101i.getProvider().getPackageName())) == null) {
            return;
        }
        timeoutPanelView.getContext().startActivity(launchIntentForPackage);
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.f9902e) {
            case 0:
                a();
                break;
            default:
                b();
                break;
        }
    }
}
