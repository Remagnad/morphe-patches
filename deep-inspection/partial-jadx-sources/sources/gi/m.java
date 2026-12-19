package gi;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.ui.common.taskbar.TaskbarConstants;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class m implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f12248e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f12249h;

    @Inject
    public m(@ApplicationContext Context context) {
        k.m(context, "context");
        this.f12248e = context;
        this.f12249h = "AppsEdge.CocktailBarUiControllerClient";
    }

    public final void a(String str) {
        Uri uri = Uri.parse(TaskbarConstants.EDGE_PROVIDER_URI);
        Bundle bundle = new Bundle();
        bundle.putString("provider", "com.samsung.app.honeyspace.edge.appsedge.ui.panel.AppsEdgePanelProvider");
        this.f12248e.getContentResolver().call(uri, str, (String) null, bundle);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f12249h;
    }
}
