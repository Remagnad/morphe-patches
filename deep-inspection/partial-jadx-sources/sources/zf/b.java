package zf;

import android.content.ContentProviderClient;
import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f26386a = "";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f26387b;

    public b(Context context) {
        this.f26387b = context.getApplicationContext();
    }

    public final Bundle a(Uri uri, String str, Bundle bundle) {
        String str2 = this.f26386a;
        Context context = this.f26387b;
        k.m(uri, "uri");
        try {
            ContentProviderClient contentProviderClientAcquireUnstableContentProviderClient = context.getContentResolver().acquireUnstableContentProviderClient(uri);
            if (contentProviderClientAcquireUnstableContentProviderClient == null) {
                return null;
            }
            Log.d("Requester", "[" + str2 + "] packageName = " + ((Object) context.getPackageName()));
            return contentProviderClientAcquireUnstableContentProviderClient.call(str, context.getPackageName(), bundle);
        } catch (Exception e3) {
            Log.e("Requester", "[" + str2 + "] sendCommand = " + e3);
            return null;
        }
    }

    public final Bundle b(Bundle bundle, String str) {
        Uri uri = Uri.parse("content://com.samsung.android.app.deepsky.DeepSkyQuery.provider");
        k.l(uri, "parse(URI)");
        return a(uri, str, bundle);
    }
}
