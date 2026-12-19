package g9;

import android.content.Context;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.util.DisplayMetrics;
import android.util.Log;
import com.samsung.android.rubin.sdk.module.odm.OdmProviderContract;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.Boxing;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class w1 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public String f12029k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final CountDownLatch f12030l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final long f12031m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f12032n;

    public w1(String str) {
        super("BRANCH", str);
        this.f12029k = str;
        this.f12030l = new CountDownLatch(1);
        this.f12031m = 10L;
        this.f12032n = 3;
    }

    @Override // g9.f0
    public final String b() {
        return this.f12029k;
    }

    /* JADX WARN: Code duplicated, block: B:142:0x02d3  */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        List listEmptyList;
        boolean z2;
        boolean z3;
        boolean z9;
        boolean z10;
        w8.h0 h0Var;
        w8.h0 h0Var2;
        if (w8.h0.f24859e == null) {
            Context context = vVar.f12006a;
            fm.b bVar = new fm.b();
            w8.h0 h0Var3 = new w8.h0(context, bVar, new fm.h());
            w8.h0.f24859e = h0Var3;
            ((fm.h) h0Var3.f24862c).a((Context) h0Var3.f24863d);
            w8.h0 h0Var4 = w8.h0.f24859e;
            ((fm.b) h0Var4.f24861b).a((Context) h0Var4.f24863d);
            String str = bVar.f11251d;
            if (!(str != null && str.startsWith("key_live"))) {
                Log.e("BranchSearch", "Invalid Branch Key.");
                w8.h0.f24859e = null;
            }
        }
        fm.n nVar = new fm.n(this.f12029k);
        kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
        if (w8.h0.f24859e != null) {
            v1 v1Var = new v1(this, zVar, vVar);
            w8.h0 h0Var5 = fm.m.f11302a;
            w8.h0 h0Var6 = w8.h0.f24859e;
            if (h0Var6 == null) {
                z10 = false;
            } else {
                fm.b bVar2 = (fm.b) h0Var6.f24861b;
                fm.h hVar = (fm.h) h0Var6.f24862c;
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.putOpt("utc_timestamp", Long.valueOf(System.currentTimeMillis()));
                    HashMap map = nVar.f11303a;
                    if (!map.keySet().isEmpty()) {
                        JSONObject jSONObject2 = new JSONObject();
                        for (String str2 : map.keySet()) {
                            jSONObject2.putOpt(str2, map.get(str2));
                        }
                        jSONObject.putOpt("extra_data", jSONObject2);
                    }
                } catch (JSONException unused) {
                }
                try {
                    jSONObject.putOpt("user_query", nVar.f11304b);
                    jSONObject.putOpt("query_source", nVar.f11305c);
                } catch (JSONException unused2) {
                }
                synchronized (hVar.f11277g) {
                    if (System.currentTimeMillis() > hVar.f11276f + 3600000 && (h0Var2 = w8.h0.f24859e) != null) {
                        hVar.a((Context) h0Var2.f24863d);
                    }
                }
                try {
                    jSONObject.put("brand", Build.MANUFACTURER);
                } catch (JSONException unused3) {
                }
                try {
                    jSONObject.put("carrier", hVar.f11271a);
                } catch (JSONException unused4) {
                }
                try {
                    jSONObject.put("locale", hVar.f11273c);
                } catch (JSONException unused5) {
                }
                try {
                    jSONObject.put(OdmProviderContract.PATH_ODM_MODEL, Build.MODEL);
                } catch (JSONException unused6) {
                }
                try {
                    jSONObject.put("os_version", Integer.valueOf(Build.VERSION.SDK_INT));
                } catch (JSONException unused7) {
                }
                try {
                    jSONObject.put("os", "ANDROID");
                } catch (JSONException unused8) {
                }
                try {
                    jSONObject.put("sdk", "discovery_android");
                } catch (JSONException unused9) {
                }
                try {
                    jSONObject.put("sdk_version", "1.5.12");
                } catch (JSONException unused10) {
                }
                DisplayMetrics displayMetrics = hVar.f11272b;
                if (displayMetrics != null) {
                    try {
                        jSONObject.put("screen_dpi", Integer.valueOf(displayMetrics.densityDpi));
                    } catch (JSONException unused11) {
                    }
                    try {
                        jSONObject.put("screen_width", Integer.valueOf(hVar.f11272b.widthPixels));
                    } catch (JSONException unused12) {
                    }
                    try {
                        jSONObject.put("screen_height", Integer.valueOf(hVar.f11272b.heightPixels));
                    } catch (JSONException unused13) {
                    }
                }
                try {
                    jSONObject.put("user_latitude", Double.valueOf(0.0d));
                } catch (JSONException unused14) {
                }
                try {
                    jSONObject.put("user_longitude", Double.valueOf(0.0d));
                } catch (JSONException unused15) {
                }
                String str3 = hVar.f11274d;
                String str4 = hVar.f11275e;
                if (str3 != null) {
                    try {
                        jSONObject.put("app_package", str3);
                    } catch (JSONException unused16) {
                    }
                }
                if (str4 != null) {
                    try {
                        jSONObject.put("app_version", str4);
                    } catch (JSONException unused17) {
                    }
                }
                synchronized (bVar2.f11249b) {
                    if (System.currentTimeMillis() > bVar2.f11248a + 3600000 && (h0Var = w8.h0.f24859e) != null) {
                        bVar2.a((Context) h0Var.f24863d);
                    }
                }
                try {
                    jSONObject.putOpt("branch_key", bVar2.f11251d);
                    jSONObject.putOpt("country", bVar2.f11254g);
                    jSONObject.putOpt("gaid", bVar2.f11252e);
                    jSONObject.putOpt("is_lat", Integer.valueOf(bVar2.f11253f ? 1 : 0));
                    if (!bVar2.f11255h.keySet().isEmpty()) {
                        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("extra_data");
                        if (jSONObjectOptJSONObject == null) {
                            jSONObjectOptJSONObject = new JSONObject();
                        }
                        for (String str5 : bVar2.f11255h.keySet()) {
                            Object obj = bVar2.f11255h.get(str5);
                            if (!jSONObjectOptJSONObject.has(str5)) {
                                jSONObjectOptJSONObject.putOpt(str5, obj);
                            }
                        }
                        jSONObject.putOpt("extra_data", jSONObjectOptJSONObject);
                    }
                } catch (JSONException unused18) {
                }
                w8.h0 h0Var7 = ((w8.h0[]) h0Var6.f24860a)[androidx.appcompat.widget.b3.g(1)];
                String str6 = bVar2.f11250c;
                fe.g gVar = new fe.g(v1Var, bVar2, nVar, 16);
                synchronized (h0Var7.f24861b) {
                    fm.s sVar = (fm.s) h0Var7.f24862c;
                    long j10 = fm.s.f11310m;
                    if (j10 >= 0) {
                        try {
                            jSONObject.putOpt("lr_rtt", Long.valueOf(j10));
                        } catch (JSONException unused19) {
                        }
                        fm.s.f11310m = -1L;
                    }
                    fm.s sVar2 = new fm.s(str6, jSONObject, gVar, true);
                    h0Var7.f24862c = sVar2;
                    sVar2.executeOnExecutor((fm.i) h0Var7.f24860a, new Void[0]);
                    h0Var7.g(sVar);
                }
                z10 = true;
            }
            Boxing.boxBoolean(z10);
        }
        try {
            Log.i("SearchEngineBranch", "branch lock await");
            this.f12030l.await(this.f12031m, TimeUnit.SECONDS);
        } catch (InterruptedException e3) {
            android.support.v4.media.e.y("InterruptedException: ", e3.getMessage(), "SearchEngineBranch");
        }
        fm.o oVar = (fm.o) zVar.f16619e;
        if (oVar != null) {
            Context context2 = vVar.f12006a;
            List list = oVar.f11306a;
            gi.k.l(list, "branchSearchResult.results");
            if (list.isEmpty()) {
                Log.i("SearchEngineBranch", "It has no result");
                listEmptyList = Collections.emptyList();
                gi.k.l(listEmptyList, "emptyList()");
            } else {
                ArrayList arrayList = new ArrayList();
                for (Object obj2 : list) {
                    fm.a aVar = (fm.a) obj2;
                    PackageManager packageManager = context2.getPackageManager();
                    gi.k.l(packageManager, "context.packageManager");
                    String str7 = aVar.f11242e;
                    gi.k.l(str7, "it.packageName");
                    try {
                        packageManager.getPackageInfo(str7, 0);
                        z2 = true;
                    } catch (PackageManager.NameNotFoundException unused20) {
                        z2 = false;
                    }
                    if (z2) {
                        PackageManager packageManager2 = context2.getPackageManager();
                        gi.k.l(packageManager2, "context.packageManager");
                        String str8 = aVar.f11242e;
                        gi.k.l(str8, "it.packageName");
                        try {
                            z9 = packageManager2.getApplicationEnabledSetting(str8) == 3;
                        } catch (IllegalArgumentException unused21) {
                        }
                        if (z9) {
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                    } else {
                        z3 = true;
                    }
                    if (!z3) {
                        arrayList.add(obj2);
                    }
                }
                ArrayList arrayList2 = new ArrayList();
                for (Object obj3 : arrayList) {
                    if (!((fm.a) obj3).f11247l.isEmpty()) {
                        arrayList2.add(obj3);
                    }
                }
                ArrayList<fm.a> arrayListX0 = nm.m.X0(nm.m.S0(arrayList2, this.f12032n));
                Collections.reverse(arrayListX0);
                ArrayList arrayList3 = new ArrayList(cn.n.u0(arrayListX0, 10));
                for (fm.a aVar2 : arrayListX0) {
                    c9.w0 w0Var = new c9.w0("BRANCH", this.f12029k);
                    String str9 = aVar2.f11242e;
                    gi.k.l(str9, "it.packageName");
                    w0Var.f4270c = str9;
                    String str10 = aVar2.f11242e;
                    gi.k.l(str10, "it.packageName");
                    w0Var.f4273f = str10;
                    w0Var.o(this.f12029k);
                    List<fm.j> list2 = aVar2.f11247l;
                    w0Var.f4271d = list2.size();
                    w0Var.f4280m = new i1.a(aVar2, context2, 6);
                    ArrayList arrayList4 = w0Var.f4272e;
                    ArrayList arrayList5 = new ArrayList();
                    for (fm.j jVar : list2) {
                        c9.e eVar = new c9.e();
                        eVar.f4210g = Uri.parse(jVar.f11283j);
                        String str11 = jVar.f11281h;
                        gi.k.l(str11, "linkResult.name");
                        eVar.f4204a = str11;
                        String str12 = jVar.f11282i;
                        gi.k.l(str12, "linkResult.description");
                        eVar.f4205b = str12;
                        eVar.f4184m = new i1.a(jVar, context2, 7);
                        arrayList5.add(eVar);
                    }
                    arrayList4.addAll(arrayList5);
                    Log.i("SearchEngineBranch", "add result : ".concat(str10));
                    arrayList3.add(w0Var);
                }
                listEmptyList = arrayList3;
            }
            if (!listEmptyList.isEmpty()) {
                return listEmptyList;
            }
        }
        return uh.a.O(new c9.v0("BRANCH", this.f12029k));
    }

    @Override // g9.f0
    public final void h(String str) {
        this.f12029k = str;
    }
}
