package g9;

import android.content.Intent;
import android.net.Uri;
import android.util.Base64;
import android.util.Log;
import com.google.api.client.http.javanet.NetHttpTransport;
import com.google.api.client.json.jackson2.JacksonFactory;
import com.google.api.services.youtube.YouTube;
import com.google.api.services.youtube.model.SearchListResponse;
import com.google.api.services.youtube.model.SearchResult;
import com.google.api.services.youtube.model.Thumbnail;
import com.google.api.services.youtube.model.ThumbnailDetails;
import com.google.api.services.youtube.model.Video;
import com.google.api.services.youtube.model.VideoContentDetails;
import com.google.api.services.youtube.model.VideoSnippet;
import com.google.api.services.youtube.model.VideoStatistics;
import java.io.IOException;
import java.math.BigInteger;
import java.time.DateTimeException;
import java.time.Duration;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.Boxing;

/* JADX INFO: loaded from: classes.dex */
public final class k3 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f11833k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f11834l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final long f11835m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f11836n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f11837o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f11838p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final String f11839q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f11840r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final String f11841s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final String f11842t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final String f11843u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final String f11844v;
    public final String w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final String f11845x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final String f11846y;

    public k3(String str) {
        String str2;
        super("com.google.android.youtube/", str);
        this.f11833k = "SearchEngineYoutube";
        this.f11834l = 9000;
        this.f11835m = 20L;
        this.f11836n = "com.google.android.youtube";
        this.f11837o = "id,snippet";
        this.f11838p = "video";
        this.f11839q = "snippet,id,statistics,contentDetails";
        try {
            byte[] bArrDecode = Base64.decode("QUl6YVN5Q3YxX29kTlhPUzFLVkt3WDlTQ0tZeUxDM3R2MV8xa3JR", 2);
            gi.k.l(bArrDecode, "decode(\n                …NO_WRAP\n                )");
            str2 = new String(bArrDecode, dn.a.f9100a);
        } catch (UnsatisfiedLinkError unused) {
            str2 = null;
        }
        this.f11840r = str2;
        this.f11841s = "utm_medium";
        this.f11842t = "utm_source";
        this.f11843u = "thumbnail";
        this.f11844v = "link_search_in_app";
        this.w = "com.samsung.android.app.galaxyfinder";
        this.f11845x = "utm_campaign";
        this.f11846y = "sfinder";
    }

    /* JADX WARN: Type inference failed for: r10v11, types: [com.google.api.services.youtube.YouTube$Search$List] */
    /* JADX WARN: Type inference failed for: r4v9, types: [com.google.api.services.youtube.YouTube$Videos$List] */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        ArrayList arrayList;
        Iterator it;
        long seconds;
        BigInteger viewCount;
        ThumbnailDetails thumbnails;
        Thumbnail medium;
        List<SearchResult> items;
        if (!vVar.d()) {
            return uh.a.O(new c9.v0("com.google.android.youtube/", this.f11733h));
        }
        c9.w0 w0Var = new c9.w0("com.google.android.youtube/", this.f11733h);
        String str = this.f11836n;
        w0Var.n(str);
        String str2 = this.f11733h;
        String str3 = this.f11840r;
        List<Video> list = nm.o.f18313e;
        try {
            YouTube youTubeBuild = new YouTube.Builder(new NetHttpTransport(), JacksonFactory.getDefaultInstance(), new n0.f(3, this)).build();
            YouTube.Search.List type = youTubeBuild.search().list(this.f11837o).setKey2(str3).setMaxResults(Long.valueOf(this.f11835m)).setQ(str2).setType(this.f11838p);
            String country = Locale.getDefault().getCountry();
            gi.k.l(country, "getDefault().country");
            String upperCase = country.toUpperCase(Locale.ROOT);
            gi.k.l(upperCase, "this as java.lang.String).toUpperCase(Locale.ROOT)");
            SearchListResponse searchListResponseExecute = type.setRegionCode(upperCase).execute();
            String strM0 = (searchListResponseExecute == null || (items = searchListResponseExecute.getItems()) == null) ? null : nm.m.M0(items, ",", null, null, j8.j0.f15027y, 30);
            if (!(strM0 == null || strM0.length() == 0)) {
                List<Video> items2 = youTubeBuild.videos().list(this.f11839q).setKey2(str3).setId(strM0).execute().getItems();
                gi.k.l(items2, "{\n                youtub…ute().items\n            }");
                list = items2;
            }
            while (true) {
                boolean zHasNext = it.hasNext();
                String str4 = this.f11846y;
                String str5 = this.f11845x;
                String str6 = this.f11841s;
                String str7 = this.w;
                String str8 = this.f11842t;
                if (!zHasNext) {
                    c9.w0 w0Var2 = w0Var;
                    List listW0 = nm.m.W0(arrayList);
                    w0Var2.f4272e.addAll(listW0);
                    w0Var2.f4271d = listW0.size();
                    Intent intent = new Intent("android.intent.action.VIEW");
                    w0Var2.f4273f = str;
                    String str9 = this.f11733h;
                    Uri.Builder builder = new Uri.Builder();
                    builder.scheme("https");
                    builder.authority("www.youtube.com");
                    builder.appendPath("results");
                    builder.appendQueryParameter("search_query", str9);
                    builder.appendQueryParameter(str8, str7);
                    builder.appendQueryParameter(str6, this.f11844v);
                    builder.appendQueryParameter(str5, str4);
                    intent.setData(builder.build());
                    intent.setFlags(67108864);
                    w0Var2.f4278k = intent;
                    return uh.a.O(w0Var2);
                }
                j3 j3Var = (j3) it.next();
                c9.h0 h0Var = new c9.h0();
                VideoSnippet snippet = j3Var.f11804a.getSnippet();
                String url = (snippet == null || (thumbnails = snippet.getThumbnails()) == null || (medium = thumbnails.getMedium()) == null) ? null : medium.getUrl();
                if (url == null) {
                    url = "";
                }
                h0Var.f4198m = url;
                Video video = j3Var.f11804a;
                VideoSnippet snippet2 = video.getSnippet();
                String title = snippet2 != null ? snippet2.getTitle() : null;
                if (title == null) {
                    title = "";
                }
                h0Var.f4204a = title;
                VideoSnippet snippet3 = video.getSnippet();
                String channelTitle = snippet3 != null ? snippet3.getChannelTitle() : null;
                if (channelTitle == null) {
                    channelTitle = "";
                }
                h0Var.f4199n = channelTitle;
                long jLongValue = 0;
                try {
                    VideoContentDetails contentDetails = video.getContentDetails();
                    String duration = contentDetails != null ? contentDetails.getDuration() : null;
                    if (duration == null) {
                        duration = "0";
                    }
                    seconds = Duration.parse(duration).getSeconds();
                } catch (DateTimeException unused) {
                    Log.i(this.f11833k, "duration convert fail");
                    seconds = 0;
                }
                h0Var.f4200o = seconds;
                Locale locale = Locale.getDefault();
                c9.w0 w0Var3 = w0Var;
                Object[] objArr = new Object[1];
                VideoStatistics statistics = video.getStatistics();
                if (statistics != null && (viewCount = statistics.getViewCount()) != null) {
                    jLongValue = viewCount.longValue();
                }
                objArr[0] = Boxing.boxLong(jLongValue);
                String str10 = String.format(locale, "%,d", Arrays.copyOf(objArr, 1));
                gi.k.l(str10, "format(locale, format, *args)");
                h0Var.f4201p = str10;
                String id2 = video.getId();
                if (id2 == null) {
                    id2 = "";
                }
                Intent intent2 = new Intent("android.intent.action.VIEW");
                intent2.addFlags(32);
                intent2.addFlags(268468224);
                intent2.setPackage(str);
                Uri.Builder builder2 = new Uri.Builder();
                builder2.scheme("https");
                builder2.authority("www.youtube.com");
                builder2.appendPath("watch");
                builder2.appendQueryParameter("v", id2);
                builder2.appendQueryParameter(str8, str7);
                builder2.appendQueryParameter(str6, this.f11843u);
                builder2.appendQueryParameter(str5, str4);
                Uri uriBuild = builder2.build();
                gi.k.l(uriBuild, "Builder().apply {\n      …MPAIGN)\n        }.build()");
                intent2.setData(uriBuild);
                h0Var.f4212i = intent2;
                arrayList.add(h0Var);
                it = it;
                w0Var = w0Var3;
            }
        } catch (IOException unused2) {
        }
        ArrayList arrayList2 = new ArrayList(cn.n.u0(list, 10));
        Iterator it2 = list.iterator();
        while (it2.hasNext()) {
            arrayList2.add(new j3((Video) it2.next()));
        }
        arrayList = new ArrayList(cn.n.u0(arrayList2, 10));
        it = arrayList2.iterator();
    }
}
