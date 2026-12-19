package f9;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.support.v4.media.MediaBrowserCompat$MediaItem;
import android.support.v4.media.MediaDescriptionCompat;
import android.text.TextUtils;
import android.util.Log;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.channels.ChannelResult;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class b2 extends android.support.v4.media.d {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Context f10441c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f10442d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Collection f10443e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f10444f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public android.support.v4.media.r f10445g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AtomicBoolean f10446h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ProducerScope f10447i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f10448j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f10449k;

    @Inject
    public b2(@ApplicationContext Context context) {
        gi.k.m(context, "context");
        this.f10441c = context;
        this.f10442d = "SpotifyRecommendManager";
        this.f10443e = Collections.synchronizedCollection(new ArrayList());
        this.f10444f = 10;
        this.f10446h = new AtomicBoolean(false);
        this.f10448j = "com.spotify.music";
        this.f10449k = "com.samsung.android.app.galaxyfinder";
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain()), null, null, new x1(this, null), 3, null);
    }

    public static final void a(b2 b2Var, String str, List list) {
        b2Var.getClass();
        String strL = android.support.v4.media.e.l("saveItems: ", list.size());
        String str2 = b2Var.f10442d;
        Log.i(str2, strL);
        android.support.v4.media.r rVar = b2Var.f10445g;
        if (rVar != null) {
            if (TextUtils.isEmpty(str)) {
                throw new IllegalArgumentException("parentId is empty");
            }
            rVar.f594a.c(str);
        }
        Collection collection = b2Var.f10443e;
        collection.clear();
        if (!list.isEmpty()) {
            Log.i(str2, "buildItem: ".concat(nm.m.M0(list, null, null, null, j8.j0.f15023t, 31)));
            ArrayList arrayList = new ArrayList();
            Iterator it = list.iterator();
            while (it.hasNext()) {
                MediaBrowserCompat$MediaItem mediaBrowserCompat$MediaItem = (MediaBrowserCompat$MediaItem) it.next();
                CharSequence charSequence = mediaBrowserCompat$MediaItem.f549h.f551h;
                c9.d dVar = null;
                String string = charSequence != null ? charSequence.toString() : null;
                MediaDescriptionCompat mediaDescriptionCompat = mediaBrowserCompat$MediaItem.f549h;
                Uri uri = mediaDescriptionCompat.f555l;
                if (!(string == null || string.length() == 0) && uri != null) {
                    dVar = new c9.d();
                    dVar.i(string);
                    dVar.f4210g = uri;
                    Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(String.valueOf(mediaDescriptionCompat.f557n)));
                    intent.addFlags(32);
                    intent.setPackage(b2Var.f10448j);
                    intent.putExtra("android.intent.extra.REFERRER", Uri.parse("android-app://" + b2Var.f10449k));
                    dVar.f4212i = intent;
                }
                if (dVar != null) {
                    arrayList.add(dVar);
                }
            }
            collection.addAll(nm.m.S0(arrayList, b2Var.f10444f));
        }
        if (!collection.isEmpty()) {
            b2Var.f10446h.set(true);
        }
        ProducerScope producerScope = b2Var.f10447i;
        if (producerScope != null) {
            ChannelResult.m209boximpl(producerScope.mo204trySendJP2dKIU(nm.m.W0(collection)));
        }
    }
}
