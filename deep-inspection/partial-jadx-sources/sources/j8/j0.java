package j8;

import android.support.v4.media.MediaBrowserCompat$MediaItem;
import android.support.v4.media.MediaDescriptionCompat;
import android.view.View;
import com.google.api.services.youtube.model.SearchResult;
import com.honeyspace.sdk.source.entity.ComponentKey;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class j0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15029e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final j0 f15011h = new j0(0);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final j0 f15012i = new j0(1);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final j0 f15013j = new j0(2);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final j0 f15014k = new j0(3);

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final j0 f15015l = new j0(4);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final j0 f15016m = new j0(5);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final j0 f15017n = new j0(6);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final j0 f15018o = new j0(7);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final j0 f15019p = new j0(8);

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final j0 f15020q = new j0(9);

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final j0 f15021r = new j0(10);

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final j0 f15022s = new j0(11);

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final j0 f15023t = new j0(12);

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final j0 f15024u = new j0(13);

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final j0 f15025v = new j0(14);
    public static final j0 w = new j0(15);

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final j0 f15026x = new j0(16);

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final j0 f15027y = new j0(17);

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final j0 f15028z = new j0(18);
    public static final j0 A = new j0(19);
    public static final j0 B = new j0(20);
    public static final j0 C = new j0(21);
    public static final j0 D = new j0(22);
    public static final j0 E = new j0(23);
    public static final j0 F = new j0(24);
    public static final j0 G = new j0(25);
    public static final j0 H = new j0(26);
    public static final j0 I = new j0(27);
    public static final j0 J = new j0(28);
    public static final j0 K = new j0(29);

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ j0(int i6) {
        super(1);
        this.f15029e = i6;
    }

    public final InputStream a(FileInputStream fileInputStream) {
        switch (this.f15029e) {
            case 0:
                gi.k.m(fileInputStream, "fos");
                break;
            case 1:
            default:
                gi.k.m(fileInputStream, "fos");
                break;
            case 2:
                gi.k.m(fileInputStream, "fos");
                break;
        }
        return fileInputStream;
    }

    public final Boolean b(c9.w wVar) {
        switch (this.f15029e) {
            case 13:
                gi.k.m(wVar, "it");
                return Boolean.valueOf(wVar.f4267m.length() > 0);
            default:
                gi.k.m(wVar, "it");
                return Boolean.valueOf(wVar.f4267m.length() > 0);
        }
    }

    public final Comparable c(k9.b bVar) {
        switch (this.f15029e) {
            case 10:
                gi.k.m(bVar, "it");
                return Boolean.valueOf(!(gi.k.d("0", bVar.f16204b) || gi.k.d("1", bVar.f16204b)));
            default:
                gi.k.m(bVar, "it");
                return Long.valueOf(bVar.f16205c);
        }
    }

    public final String d(c9.w wVar) {
        switch (this.f15029e) {
            case 14:
                gi.k.m(wVar, "it");
                String str = wVar.f4267m;
                Locale locale = Locale.getDefault();
                gi.k.l(locale, "getDefault()");
                String upperCase = str.toUpperCase(locale);
                gi.k.l(upperCase, "this as java.lang.String).toUpperCase(locale)");
                return upperCase;
            default:
                gi.k.m(wVar, "it");
                String str2 = wVar.f4267m;
                Locale locale2 = Locale.getDefault();
                gi.k.l(locale2, "getDefault()");
                String upperCase2 = str2.toUpperCase(locale2);
                gi.k.l(upperCase2, "this as java.lang.String).toUpperCase(locale)");
                return upperCase2;
        }
    }

    public final String e(c9.i0 i0Var) {
        switch (this.f15029e) {
            case 6:
                gi.k.m(i0Var, "it");
                break;
            case 7:
                gi.k.m(i0Var, "it");
                break;
            case 8:
                gi.k.m(i0Var, "it");
                break;
            default:
                gi.k.m(i0Var, "it");
                break;
        }
        return i0Var.g();
    }

    public final String f(c9.w0 w0Var) {
        switch (this.f15029e) {
            case 20:
                gi.k.m(w0Var, "it");
                return w0Var.f4268a;
            case 25:
                gi.k.m(w0Var, "it");
                return w0Var.g();
            case 26:
                gi.k.m(w0Var, "it");
                return w0Var.f();
            case 27:
                gi.k.m(w0Var, "it");
                return w0Var.f();
            default:
                gi.k.m(w0Var, "it");
                return w0Var.f();
        }
    }

    public final String g(l9.a aVar) {
        switch (this.f15029e) {
            case 18:
                gi.k.m(aVar, "it");
                return aVar.f16767a.f11732e;
            case 19:
                gi.k.m(aVar, "it");
                return aVar.f16767a.f11732e;
            case 20:
            default:
                gi.k.m(aVar, "it");
                return aVar.f16767a.f11732e;
            case 21:
                gi.k.m(aVar, "it");
                return aVar.f16767a.f11732e + "=" + aVar.f16768b;
            case 22:
                gi.k.m(aVar, "it");
                return aVar.f16767a.f11732e;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f15029e) {
            case 0:
                return a((FileInputStream) obj);
            case 1:
                FileOutputStream fileOutputStream = (FileOutputStream) obj;
                gi.k.m(fileOutputStream, "fos");
                return fileOutputStream;
            case 2:
                return a((FileInputStream) obj);
            case 3:
                return a((FileInputStream) obj);
            case 4:
                Map.Entry entry = (Map.Entry) obj;
                gi.k.m(entry, "it");
                return Boolean.valueOf(dn.n.j0(((ComponentKey) entry.getKey()).toStringWithoutUserInfo(), "/.", false));
            case 5:
                kn.g gVar = (kn.g) obj;
                gi.k.m(gVar, "$this$Json");
                gVar.f16579b = true;
                return nVar;
            case 6:
                return e((c9.i0) obj);
            case 7:
                return e((c9.i0) obj);
            case 8:
                return e((c9.i0) obj);
            case 9:
                return e((c9.i0) obj);
            case 10:
                return c((k9.b) obj);
            case 11:
                return c((k9.b) obj);
            case 12:
                MediaBrowserCompat$MediaItem mediaBrowserCompat$MediaItem = (MediaBrowserCompat$MediaItem) obj;
                gi.k.m(mediaBrowserCompat$MediaItem, "it");
                MediaDescriptionCompat mediaDescriptionCompat = mediaBrowserCompat$MediaItem.f549h;
                return ((Object) mediaDescriptionCompat.f551h) + "_" + mediaDescriptionCompat.f555l;
            case 13:
                return b((c9.w) obj);
            case 14:
                return d((c9.w) obj);
            case 15:
                return b((c9.w) obj);
            case 16:
                return d((c9.w) obj);
            case 17:
                String videoId = ((SearchResult) obj).getId().getVideoId();
                gi.k.l(videoId, "it.id.videoId");
                return videoId;
            case 18:
                return g((l9.a) obj);
            case 19:
                return g((l9.a) obj);
            case 20:
                return f((c9.w0) obj);
            case 21:
                return g((l9.a) obj);
            case 22:
                return g((l9.a) obj);
            case 23:
                return g((l9.a) obj);
            case 24:
                gi.k.m((View) obj, "it");
                return nVar;
            case 25:
                return f((c9.w0) obj);
            case 26:
                return f((c9.w0) obj);
            case 27:
                return f((c9.w0) obj);
            case 28:
                return f((c9.w0) obj);
            default:
                t9.a aVar = (t9.a) obj;
                gi.k.m(aVar, "it");
                return aVar.f22877a;
        }
    }
}
