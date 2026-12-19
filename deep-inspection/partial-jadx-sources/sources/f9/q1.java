package f9;

import android.content.ContentProviderClient;
import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.ui.common.data.SharedDataConstants;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class q1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10680a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10681b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f10682c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f10683d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f10684e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f10685f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f10686g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f10687h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f10688i;

    @Inject
    public q1(@ApplicationContext Context context) {
        gi.k.m(context, "context");
        this.f10680a = context;
        this.f10681b = "SearchableUpdater";
        this.f10682c = "getInAppSearchIntent";
        this.f10683d = "inAppSearchIntent";
        this.f10684e = "getInfo";
        this.f10685f = SharedDataConstants.STACKED_WIDGET_LABEL_KEY;
        this.f10686g = ParserConstants.ATTR_ICON;
        this.f10687h = "launchIntent";
        this.f10688i = "inAppSearchActivity";
    }

    public final Bundle a(String str, String str2) {
        try {
            ContentProviderClient contentProviderClientAcquireUnstableContentProviderClient = this.f10680a.getContentResolver().acquireUnstableContentProviderClient(new Uri.Builder().scheme("content").authority(str).build());
            if (contentProviderClientAcquireUnstableContentProviderClient != null) {
                return contentProviderClientAcquireUnstableContentProviderClient.call(str, str2, null, null);
            }
            return null;
        } catch (Exception unused) {
            Log.e(this.f10681b, "callGetInfo: failed " + str);
            return null;
        }
    }
}
