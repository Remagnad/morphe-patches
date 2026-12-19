package rj;

import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.util.Log;
import android.view.View;
import com.samsung.app.honeyspace.edge.cocktailsettings.OpenSourceLicenseList;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.AboutEdgeScreenFragment;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21779e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AboutEdgeScreenFragment f21780h;

    public /* synthetic */ a(AboutEdgeScreenFragment aboutEdgeScreenFragment, int i6) {
        this.f21779e = i6;
        this.f21780h = aboutEdgeScreenFragment;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f21779e;
        AboutEdgeScreenFragment aboutEdgeScreenFragment = this.f21780h;
        switch (i6) {
            case 0:
                if (aboutEdgeScreenFragment.f7932n == 2) {
                    aboutEdgeScreenFragment.n();
                    aboutEdgeScreenFragment.l();
                    aboutEdgeScreenFragment.f7933o = true;
                } else if (!xj.a.f25716b) {
                    k.O(aboutEdgeScreenFragment.f7925e, SALoggingId.AboutEdgeScreen.SCREEN_ID, SALoggingId.AboutEdgeScreen.UPDATE);
                    aboutEdgeScreenFragment.m();
                    aboutEdgeScreenFragment.f7931m.j(false);
                } else if (!aboutEdgeScreenFragment.f7931m.c()) {
                    aboutEdgeScreenFragment.n();
                    aboutEdgeScreenFragment.l();
                } else {
                    k.O(aboutEdgeScreenFragment.f7925e, SALoggingId.AboutEdgeScreen.SCREEN_ID, SALoggingId.AboutEdgeScreen.UPDATE);
                    aboutEdgeScreenFragment.m();
                    aboutEdgeScreenFragment.f7931m.j(false);
                }
                break;
            case 1:
                int i10 = aboutEdgeScreenFragment.f7936r + 1;
                aboutEdgeScreenFragment.f7936r = i10;
                if (i10 >= 10) {
                    aboutEdgeScreenFragment.f7936r = 0;
                    AlertDialog.Builder message = new AlertDialog.Builder(aboutEdgeScreenFragment.getContext()).setMessage(R.string.apps_edge_data_clear);
                    message.setPositiveButton(R.string.delete, new b(aboutEdgeScreenFragment, 2));
                    message.setNegativeButton(R.string.cancel, new o9.a(5));
                    message.create().show();
                }
                break;
            default:
                int i11 = AboutEdgeScreenFragment.f7924t;
                aboutEdgeScreenFragment.getClass();
                try {
                    Intent intent = new Intent(aboutEdgeScreenFragment.getContext(), (Class<?>) OpenSourceLicenseList.class);
                    intent.setFlags(603979776);
                    aboutEdgeScreenFragment.startActivity(intent);
                } catch (ActivityNotFoundException e3) {
                    Log.e("Edge.AboutEdgeScreenFragment", e3.getMessage(), e3);
                }
                k.O(aboutEdgeScreenFragment.f7925e, SALoggingId.AboutEdgeScreen.SCREEN_ID, SALoggingId.AboutEdgeScreen.OPEN_SOURCE_LICENSE);
                break;
        }
    }
}
