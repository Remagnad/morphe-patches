package g9;

import android.content.ContentResolver;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Log;
import com.android.systemui.shared.system.PeopleProviderUtils;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.Boxing;

/* JADX INFO: loaded from: classes.dex */
public final class z2 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f9.c1 f12073k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ContentResolver f12074l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final PackageManager f12075m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f12076n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Uri f12077o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f12078p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f12079q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f12080r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int f12081s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f12082t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final int f12083u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f12084v;
    public final int w;

    public z2(f9.c1 c1Var, String str, ContentResolver contentResolver, PackageManager packageManager) {
        super(c1Var.f10464a, str);
        this.f12073k = c1Var;
        this.f12074l = contentResolver;
        this.f12075m = packageManager;
        this.f12076n = "SearchEngineSearchableV2";
        Uri uri = Uri.parse(PeopleProviderUtils.PEOPLE_PROVIDER_SCHEME + c1Var.f10474k);
        gi.k.l(uri, "parse(\"content://${searchable.authority}\")");
        this.f12077o = uri;
        this.f12078p = 1;
        this.f12079q = 2;
        this.f12080r = 4;
        this.f12081s = 1;
        this.f12082t = 2;
        this.f12083u = 3;
        this.f12084v = 4;
        this.w = 5;
    }

    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        Intent intent;
        c9.w0 w0Var = new c9.w0(this.f11732e, this.f11733h);
        f9.c1 c1Var = this.f12073k;
        w0Var.n(c1Var.f10467d);
        w0Var.h(c1Var.f10468e);
        w0Var.f4277j = c1Var.f10469f;
        w0Var.f4275h = c1Var.f10470g;
        w0Var.f4276i = c1Var.f10471h;
        w0Var.f4279l = c1Var.f10478o;
        Intent intent2 = c1Var.f10477n;
        if (intent2 != null) {
            HashMap map = l3.f11869a;
            String str = w0Var.f4273f;
            ContentResolver contentResolver = this.f12074l;
            gi.k.m(contentResolver, "resolver");
            PackageManager packageManager = this.f12075m;
            gi.k.m(packageManager, "packageManager");
            gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
            HashMap map2 = l3.f11869a;
            if (map2.containsKey(str)) {
                intent = (Intent) map2.get(str);
            } else {
                Intent intent3 = new Intent("com.samsung.android.search.intent.ACTION_CONTENT_SEARCH");
                intent3.setPackage(str);
                List<ResolveInfo> listQueryIntentContentProviders = packageManager.queryIntentContentProviders(intent3, 0);
                gi.k.l(listQueryIntentContentProviders, "packageManager.queryInte…          0\n            )");
                Iterator<T> it = listQueryIntentContentProviders.iterator();
                Intent intent4 = null;
                while (it.hasNext()) {
                    Uri uri = Uri.parse(PeopleProviderUtils.PEOPLE_PROVIDER_SCHEME + ((ResolveInfo) it.next()).providerInfo.authority);
                    gi.k.l(uri, "parse(\n                \"…authority}\"\n            )");
                    Bundle bundleCall = contentResolver.call(uri, "getInfo", (String) null, (Bundle) null);
                    if (bundleCall != null) {
                        intent4 = (Intent) ((Parcelable) bundleCall.getParcelable("inAppSearchActivity", Intent.class));
                    }
                }
                map2.put(str, intent4);
                intent = intent4;
            }
            if (intent != null) {
                intent.putExtra("query", w0Var.f4269b);
                intent2 = intent;
            }
        } else {
            intent2 = null;
        }
        w0Var.f4278k = intent2;
        Uri uri2 = this.f12077o;
        Uri uriBuild = uri2.buildUpon().appendQueryParameter("query", this.f11733h).appendQueryParameter("requestId", "-1").appendQueryParameter("limit", "20").build();
        gi.k.l(uriBuild, "buildTargetUri()");
        StringBuilder sb2 = new StringBuilder("Call: ");
        String str2 = c1Var.f10464a;
        sb2.append(str2);
        String string = sb2.toString();
        String str3 = this.f12076n;
        Log.i(str3, string);
        Cursor cursorQuery = this.f12074l.query(uriBuild, null, null, null, null, vVar.f12007b);
        if (cursorQuery != null) {
            try {
                cursorQuery.moveToFirst();
                String string2 = cursorQuery.getString(0);
                String string3 = cursorQuery.getString(this.f12078p);
                String string4 = cursorQuery.getString(this.f12079q);
                String string5 = cursorQuery.getString(this.f12080r);
                Log.d(str3, "response: " + uri2 + ", " + string2 + ", ql=" + string3.length() + ", " + string4 + ", " + string5 + ", " + cursorQuery.getCount());
                gi.k.l(string5, "totalCount");
                w0Var.f4271d = Integer.parseInt(string5);
                c9.d0 d0Var = new c9.d0();
                while (cursorQuery.moveToNext()) {
                    mm.f fVarJ = j(cursorQuery, string4);
                    Object obj = fVarJ.f17966e;
                    c9.i0 i0Var = (c9.i0) fVarJ.f17967h;
                    boolean zD = gi.k.d(d0Var.f4204a, obj);
                    ArrayList arrayList = w0Var.f4272e;
                    if (!zD) {
                        d0Var = new c9.d0();
                        String str4 = (String) obj;
                        gi.k.m(str4, "<set-?>");
                        d0Var.f4209f = str4;
                        d0Var.i((String) obj);
                        if (!d0Var.f()) {
                            arrayList.add(d0Var);
                        }
                    }
                    arrayList.add(i0Var);
                }
                k9.c.l(cursorQuery, null);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    k9.c.l(cursorQuery, th2);
                    throw th3;
                }
            }
        } else {
            Boxing.boxInt(Log.i(str3, "query: empty for " + str2));
        }
        return uh.a.O(w0Var);
    }

    public final mm.f j(Cursor cursor, String str) {
        c9.i0 dVar;
        String string = cursor.getString(this.f12081s);
        String string2 = cursor.getString(this.f12082t);
        String string3 = cursor.getString(this.f12083u);
        String string4 = cursor.getString(this.f12084v);
        if (string4 == null) {
            string4 = "";
        }
        String string5 = cursor.getString(this.w);
        if (gi.k.d(str, UniversalSwitchEvent.TYPE_WIDGET)) {
            c9.g0 g0Var = new c9.g0();
            g0Var.f4192m = cursor.getInt(cursor.getColumnIndexOrThrow("widgetCnt"));
            dVar = g0Var;
        } else {
            dVar = new c9.d();
        }
        if (string2 == null) {
            string2 = "";
        }
        dVar.i(string2);
        if (string3 == null) {
            string3 = "";
        }
        dVar.f4205b = string3;
        Intent intentE = null;
        dVar.f4210g = string == null || string.length() == 0 ? null : Uri.parse(string);
        if (!(string5 == null || string5.length() == 0)) {
            Intent intent = new Intent();
            gi.k.l(string5, "intentStr");
            intentE = uh.a.E(intent, dn.n.y0(string5, "intent://", ""));
            if (gi.k.d(this.f11732e, "com.samsung.android.app.tips")) {
                intentE.addFlags(268468224);
            }
        }
        dVar.f4212i = intentE;
        return new mm.f(string4, dVar);
    }
}
