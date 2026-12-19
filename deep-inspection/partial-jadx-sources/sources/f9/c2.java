package f9;

import android.content.Context;
import android.util.Base64;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.nio.charset.Charset;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class c2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10479a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10480b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10481c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f10482d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f10483e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f10484f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f10485g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f10486h;

    @Inject
    public c2(@ApplicationContext Context context) {
        gi.k.m(context, "context");
        this.f10479a = context;
        this.f10480b = "SpotifySearchManager";
        this.f10481c = 9000;
        this.f10482d = "dbd4d94b306a4cefa88c8615bd3da20b";
        this.f10483e = "https://accounts.spotify.com/api/token";
        this.f10484f = "https://api.spotify.com/v1";
        this.f10485g = "com.spotify.music";
        this.f10486h = "com.samsung.android.app.galaxyfinder";
    }

    public final String a(String str) {
        String str2 = this.f10482d + PairAppsItem.DELIMITER_USER_ID + str;
        Charset charsetForName = Charset.forName("UTF-8");
        gi.k.l(charsetForName, "forName(charsetName)");
        byte[] bytes = str2.getBytes(charsetForName);
        gi.k.l(bytes, "this as java.lang.String).getBytes(charset)");
        return android.support.v4.media.e.q("Basic ", Base64.encodeToString(bytes, 2));
    }
}
