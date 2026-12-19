package gi;

import android.content.ContentResolver;
import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import com.android.systemui.flags.FlagManager;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f12247a;

    @Inject
    public l(@ApplicationContext Context context) {
        k.m(context, "context");
        this.f12247a = context;
    }

    public final void a(String str, String str2) {
        k.m(str, "tag");
        k.m(str2, "content");
        try {
            Log.i("AE:".concat(str), str2);
            Uri uri = Uri.parse("content://com.samsung.app.honeyspace.edge.history.cocktailprovider/panel_history");
            ContentResolver contentResolver = this.f12247a.getContentResolver();
            Bundle bundle = new Bundle();
            bundle.putString(FlagManager.EXTRA_NAME, "AE:" + str + " " + str2);
            contentResolver.call(uri, "updatePanelHistory", (String) null, bundle);
        } catch (Exception e3) {
            e3.printStackTrace();
        }
    }
}
