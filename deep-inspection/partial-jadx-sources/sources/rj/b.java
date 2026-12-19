package rj;

import android.content.Context;
import android.content.DialogInterface;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.AboutEdgeScreenFragment;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class b implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21781e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AboutEdgeScreenFragment f21782h;

    public /* synthetic */ b(AboutEdgeScreenFragment aboutEdgeScreenFragment, int i6) {
        this.f21781e = i6;
        this.f21782h = aboutEdgeScreenFragment;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i6) {
        int i10 = this.f21781e;
        AboutEdgeScreenFragment aboutEdgeScreenFragment = this.f21782h;
        switch (i10) {
            case 0:
                int i11 = AboutEdgeScreenFragment.f7924t;
                aboutEdgeScreenFragment.n();
                aboutEdgeScreenFragment.l();
                break;
            case 1:
                Context context = aboutEdgeScreenFragment.f7925e;
                hi.a.v0(context, hi.a.M(context, aboutEdgeScreenFragment.f7926h.getPackageName()));
                break;
            default:
                int i12 = AboutEdgeScreenFragment.f7924t;
                aboutEdgeScreenFragment.getClass();
                try {
                    aboutEdgeScreenFragment.f7925e.getContentResolver().call(Uri.parse("content://com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeDataProvider"), "clearAppsEdge", (String) null, (Bundle) null);
                } catch (Exception e3) {
                    Log.e("Edge.AboutEdgeScreenFragment", "deleteAppsEdgeData " + e3);
                    return;
                }
                break;
        }
    }
}
