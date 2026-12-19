package g9;

import android.content.ComponentName;
import android.content.ContentResolver;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.SemSystemProperties;
import android.text.TextUtils;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.sec.android.app.launcher.R;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.Boxing;

/* JADX INFO: loaded from: classes.dex */
public final class k2 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ContentResolver f11818k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final f9.m0 f11819l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f11820m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f11821n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f11822o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f11823p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final String f11824q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f11825r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final String f11826s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final String f11827t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final String f11828u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final String f11829v;
    public final Uri w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final String f11830x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final String f11831y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final String f11832z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k2(String str, ContentResolver contentResolver, f9.m0 m0Var) {
        super("com.samsung.android.app.galaxyfinder/moreoptions", str);
        gi.k.m(m0Var, "packageDataSource");
        this.f11818k = contentResolver;
        this.f11819l = m0Var;
        this.f11820m = "com.google.android.googlequicksearchbox";
        this.f11821n = "com.google.android.googlequicksearchbox.SearchActivity";
        this.f11822o = "com.google.android.youtube";
        this.f11823p = "com.google.android.youtube.app.honeycomb.Shell$HomeActivity";
        this.f11824q = "utm_source";
        this.f11825r = "com.samsung.android.app.galaxyfinder";
        this.f11826s = "utm_medium";
        this.f11827t = OverlayAppsHelper.DATA_SEARCH;
        this.f11828u = "utm_campaign";
        this.f11829v = "sfinder";
        this.w = Uri.parse("content://com.google.settings/partner");
        this.f11830x = FlagManager.EXTRA_NAME;
        this.f11831y = "value";
        this.f11832z = "search_client_id";
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0092  */
    /* JADX WARN: Code duplicated, block: B:25:0x009e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:26:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:27:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:29:0x00aa  */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        c9.i iVar;
        String str;
        String strJ;
        String str2;
        c9.w0 w0Var = new c9.w0("com.samsung.android.app.galaxyfinder/moreoptions", this.f11733h);
        c9.i iVar2 = null;
        if (!e9.c.f9250a) {
            if (f9.o.a()) {
                iVar = null;
            } else {
                iVar = new c9.i();
                String string = vVar.c().getString(R.string.search_web_link_google);
                gi.k.l(string, "searchContext.resources.…link_google\n            )");
                iVar.f4204a = string;
                iVar.l(this.f11820m);
                iVar.k(this.f11821n);
                String str3 = this.f11733h;
                boolean zE = vVar.e();
                Uri.Builder builderBuildUpon = Uri.parse("https://www.google.com/search?").buildUpon();
                try {
                    ContentResolver contentResolver = this.f11818k;
                    if (contentResolver != null) {
                        Cursor cursorQuery = contentResolver.query(this.w, null, this.f11830x + " = ? ", new String[]{this.f11832z}, null);
                        if (cursorQuery != null) {
                            try {
                                if (cursorQuery.moveToFirst()) {
                                    strJ = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(this.f11831y));
                                    k9.c.l(cursorQuery, null);
                                } else {
                                    k9.c.l(cursorQuery, null);
                                    str = SemSystemProperties.get("ro.com.google.clientidbase.ms");
                                    if (TextUtils.isEmpty(str)) {
                                        strJ = null;
                                    } else {
                                        if (zE) {
                                            str2 = "tablet-";
                                        } else {
                                            str2 = "ms-";
                                        }
                                        strJ = com.honeyspace.ui.common.parser.a.j(str2, str);
                                    }
                                }
                            } catch (Throwable th2) {
                                try {
                                    throw th2;
                                } catch (Throwable th3) {
                                    k9.c.l(cursorQuery, th2);
                                    throw th3;
                                }
                            }
                        } else {
                            str = SemSystemProperties.get("ro.com.google.clientidbase.ms");
                            if (TextUtils.isEmpty(str)) {
                                if (zE) {
                                    str2 = "tablet-";
                                } else {
                                    str2 = "ms-";
                                }
                                strJ = com.honeyspace.ui.common.parser.a.j(str2, str);
                            } else {
                                strJ = null;
                            }
                        }
                    } else {
                        str = SemSystemProperties.get("ro.com.google.clientidbase.ms");
                        if (TextUtils.isEmpty(str)) {
                            if (zE) {
                                str2 = "tablet-";
                            } else {
                                str2 = "ms-";
                            }
                            strJ = com.honeyspace.ui.common.parser.a.j(str2, str);
                        } else {
                            strJ = null;
                        }
                    }
                } catch (Exception unused) {
                }
                if (strJ != null) {
                    builderBuildUpon.appendQueryParameter("client", strJ);
                }
                builderBuildUpon.appendQueryParameter("q", str3);
                Uri uriBuild = builderBuildUpon.build();
                gi.k.l(uriBuild, "parse(\"https://www.googl…eyword)\n        }.build()");
                Intent intent = new Intent("android.intent.action.VIEW");
                intent.setData(uriBuild);
                intent.addFlags(270598144);
                iVar.j(intent);
            }
            if (iVar != null) {
                Boxing.boxBoolean(w0Var.b().add(iVar));
            }
        }
        String str4 = this.f11822o;
        String str5 = this.f11823p;
        if (this.f11819l.a(new ComponentName(str4, str5))) {
            iVar2 = new c9.i();
            String string2 = vVar.c().getString(R.string.search_web_link_youtube);
            gi.k.l(string2, "searchContext.resources.….search_web_link_youtube)");
            iVar2.f4204a = string2;
            iVar2.l(str4);
            iVar2.k(str5);
            String str6 = this.f11733h;
            Uri.Builder builder = new Uri.Builder();
            builder.scheme("https");
            builder.authority("www.youtube.com");
            builder.appendPath("results");
            builder.appendQueryParameter("search_query", str6);
            builder.appendQueryParameter(this.f11824q, this.f11825r);
            builder.appendQueryParameter(this.f11826s, this.f11827t);
            builder.appendQueryParameter(this.f11828u, this.f11829v);
            Uri uriBuild2 = builder.build();
            gi.k.l(uriBuild2, "Builder().apply {\n      …MPAIGN)\n        }.build()");
            Intent intent2 = new Intent("android.intent.action.VIEW");
            intent2.setPackage(str4);
            intent2.setData(uriBuild2);
            intent2.addFlags(335609856);
            iVar2.f4212i = intent2;
        }
        if (iVar2 != null) {
            w0Var.b().add(iVar2);
        }
        return uh.a.O(w0Var);
    }
}
