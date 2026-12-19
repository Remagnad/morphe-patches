package fe;

import android.animation.Animator;
import android.app.Activity;
import android.content.Context;
import android.content.pm.LauncherApps;
import android.content.pm.PackageManager;
import android.content.pm.ShortcutInfo;
import android.location.Location;
import android.location.LocationManager;
import android.os.Handler;
import android.os.Process;
import android.text.TextUtils;
import android.util.Log;
import androidx.fragment.app.u1;
import androidx.fragment.app.x0;
import androidx.picker.features.composable.ComposableStrategy;
import c1.l;
import com.android.systemui.flags.FlagManager;
import com.android.systemui.plugins.WeatherData;
import com.honeyspace.common.log.SALogging;
import com.samsung.android.honeyboard.support.category.RepeatableCategoryImageButton;
import dagger.hilt.android.components.ActivityComponent;
import dagger.hilt.android.internal.builders.ActivityComponentBuilder;
import dagger.internal.Preconditions;
import e0.h;
import f.z0;
import f3.d0;
import fm.j;
import fm.m;
import fm.o;
import fm.r;
import g9.v1;
import g9.w1;
import gi.k;
import gl.i;
import gl.t;
import java.lang.ref.ReferenceQueue;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.security.InvalidParameterException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;
import org.json.JSONArray;
import org.json.JSONObject;
import w8.h0;

/* JADX INFO: loaded from: classes2.dex */
public class g implements l, u0.c, ActivityComponentBuilder, r {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static g f11183k;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11184e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f11185h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Object f11186i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Object f11187j;

    public g(ComposableStrategy composableStrategy) {
        this.f11184e = 7;
        k.m(composableStrategy, "composableStrategy");
        this.f11185h = composableStrategy;
        this.f11186i = new e2.c(composableStrategy);
        this.f11187j = new an.c(0, ((e2.c) this.f11186i).f9192f);
    }

    public final e2.g a(int i6) {
        an.c cVar = (an.c) this.f11187j;
        if (!(i6 <= cVar.f534h && cVar.f533e <= i6)) {
            throw new InvalidParameterException("viewType must be in Composable View Type range " + ((an.c) this.f11187j));
        }
        e2.c cVar2 = (e2.c) this.f11186i;
        LinkedHashMap linkedHashMap = cVar2.f9189c;
        e2.g gVar = (e2.g) linkedHashMap.get(Integer.valueOf(i6));
        if (gVar != null) {
            return gVar;
        }
        e2.f fVar = new e2.f(cVar2.a(0, i6), cVar2.a(1, i6), cVar2.a(2, i6), cVar2.a(3, i6));
        linkedHashMap.put(Integer.valueOf(i6), fVar);
        return fVar;
    }

    @Override // dagger.hilt.android.internal.builders.ActivityComponentBuilder
    public final ActivityComponentBuilder activity(Activity activity) {
        this.f11187j = (Activity) Preconditions.checkNotNull(activity);
        return this;
    }

    /* JADX WARN: Code duplicated, block: B:108:0x01f9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:72:0x01ed  */
    /* JADX WARN: Code duplicated, block: B:75:0x01f2 A[PHI: r23
      0x01f2: PHI (r23v1 java.lang.String) = (r23v3 java.lang.String), (r23v6 java.lang.String) binds: [B:74:0x01f0, B:56:0x01b7] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:77:0x01f6  */
    @Override // fm.r
    public final void b(JSONObject jSONObject) {
        JSONArray jSONArrayOptJSONArray;
        int i6;
        JSONArray jSONArray;
        ArrayList arrayList;
        List listSubList;
        ArrayList arrayList2;
        String str;
        boolean z2;
        boolean z3;
        v1 v1Var = (v1) this.f11185h;
        if (v1Var != null) {
            boolean z9 = jSONObject instanceof fm.l;
            if (z9 && ((fm.l) jSONObject).f11300a == 3) {
                m.a(((fm.b) this.f11186i).f11251d, new zh.a(7, this, jSONObject));
                return;
            }
            if (z9) {
                v1Var.a((fm.l) jSONObject);
                return;
            }
            if (jSONObject.has("search_query_string")) {
                jSONObject.optString("search_query_string");
            }
            ArrayList arrayList3 = new ArrayList();
            if (jSONObject.optBoolean("success") && (jSONArrayOptJSONArray = jSONObject.optJSONArray("results")) != null) {
                int i10 = 0;
                int i11 = 0;
                while (i11 < jSONArrayOptJSONArray.length()) {
                    JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i11);
                    if (jSONObjectOptJSONObject == null) {
                        jSONArray = jSONArrayOptJSONArray;
                        v1Var = v1Var;
                        i11 = i11;
                        arrayList2 = arrayList3;
                    } else {
                        String strJ0 = tm.a.j0(jSONObjectOptJSONObject, "app_name");
                        String strJ1 = tm.a.j0(jSONObjectOptJSONObject, "app_store_id");
                        String strJ2 = tm.a.j0(jSONObjectOptJSONObject, "app_icon_url");
                        String str2 = "score";
                        float fOptDouble = (float) jSONObjectOptJSONObject.optDouble("score", 0.0d);
                        String strJ3 = tm.a.j0(jSONObjectOptJSONObject, "ranking_hint");
                        String strJ4 = tm.a.j0(jSONObjectOptJSONObject, "deepview_extra_text");
                        try {
                            ((Context) h0.f24859e.f24863d).getPackageManager().getPackageInfo(strJ1, i10);
                            i6 = 1;
                        } catch (PackageManager.NameNotFoundException unused) {
                            i6 = i10;
                        }
                        JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject.optJSONArray("deep_links");
                        jSONArray = jSONArrayOptJSONArray;
                        ArrayList arrayList4 = new ArrayList();
                        if (jSONArrayOptJSONArray2 != null) {
                            int i12 = 0;
                            while (i12 < jSONArrayOptJSONArray2.length()) {
                                JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray2.optJSONObject(i12);
                                JSONArray jSONArray2 = jSONArrayOptJSONArray2;
                                j jVar = new j();
                                ArrayList arrayList5 = arrayList3;
                                jVar.f11280e = tm.a.j0(jSONObjectOptJSONObject2, "entity_id");
                                jVar.f11288o = tm.a.j0(jSONObjectOptJSONObject2, SALogging.Constants.Detail.KEY_TYPE);
                                String str3 = strJ3;
                                float f10 = fOptDouble;
                                jVar.f11289p = (float) jSONObjectOptJSONObject2.optDouble(str2);
                                jVar.f11281h = tm.a.j0(jSONObjectOptJSONObject2, FlagManager.EXTRA_NAME);
                                jVar.f11282i = tm.a.j0(jSONObjectOptJSONObject2, WeatherData.DESCRIPTION_KEY);
                                jVar.f11283j = tm.a.j0(jSONObjectOptJSONObject2, "image_url");
                                jVar.f11284k = strJ0;
                                jVar.f11285l = strJ2;
                                jVar.f11286m = tm.a.j0(jSONObjectOptJSONObject2, "ranking_hint");
                                JSONObject jSONObjectOptJSONObject3 = jSONObjectOptJSONObject2.optJSONObject("metadata");
                                jVar.f11287n = jSONObjectOptJSONObject3;
                                if (jSONObjectOptJSONObject3 == null) {
                                    jVar.f11287n = new JSONObject();
                                }
                                jVar.f11290q = tm.a.j0(jSONObjectOptJSONObject2, "routing_mode");
                                jVar.f11291r = tm.a.j0(jSONObjectOptJSONObject2, "uri_scheme");
                                jVar.f11292s = tm.a.j0(jSONObjectOptJSONObject2, "web_link");
                                jVar.f11293t = strJ1;
                                jVar.f11294u = tm.a.j0(jSONObjectOptJSONObject2, "click_tracking_link");
                                jVar.f11295v = tm.a.j0(jSONObjectOptJSONObject2, "android_shortcut_id");
                                jVar.w = jSONObjectOptJSONObject2.optString("icon_category", "other");
                                jVar.f11296x = jSONObjectOptJSONObject2.optString("deepview_extra_text", strJ4);
                                String str4 = TextUtils.isEmpty(jVar.f11295v) ? null : jVar.f11295v;
                                if (str4 != null) {
                                    h0 h0Var = h0.f24859e;
                                    Context context = (Context) h0Var.f24863d;
                                    ((fm.b) h0Var.f24861b).f11256i.getClass();
                                    LauncherApps launcherApps = (LauncherApps) context.getSystemService(LauncherApps.class);
                                    try {
                                        LauncherApps.ShortcutQuery shortcutQuery = new LauncherApps.ShortcutQuery();
                                        str = str2;
                                        try {
                                            shortcutQuery.setQueryFlags(11);
                                            shortcutQuery.setPackage(strJ1);
                                            List<ShortcutInfo> shortcuts = launcherApps.getShortcuts(shortcutQuery, Process.myUserHandle());
                                            if (shortcuts == null) {
                                                z3 = false;
                                                break;
                                            }
                                            Iterator<ShortcutInfo> it = shortcuts.iterator();
                                            while (true) {
                                                if (!it.hasNext()) {
                                                    z3 = false;
                                                    break;
                                                }
                                                ShortcutInfo next = it.next();
                                                if (next.isEnabled() && next.getId().equals(str4)) {
                                                    z3 = true;
                                                    break;
                                                }
                                            }
                                        } catch (Exception unused2) {
                                        }
                                    } catch (Exception unused3) {
                                        str = str2;
                                    }
                                    if (!z3) {
                                        jVar = null;
                                    }
                                    if (jVar != null) {
                                        arrayList4.add(jVar);
                                    }
                                    i12++;
                                    fOptDouble = f10;
                                    jSONArrayOptJSONArray2 = jSONArray2;
                                    arrayList3 = arrayList5;
                                    strJ3 = str3;
                                    str2 = str;
                                } else {
                                    str = str2;
                                }
                                if (i6 == 0) {
                                    boolean z10 = !TextUtils.isEmpty(jVar.f11292s);
                                    if ((TextUtils.isEmpty(jVar.f11291r) ? null : jVar.f11291r) == null) {
                                        z2 = false;
                                    } else {
                                        if ((TextUtils.isEmpty(jVar.f11291r) ? null : jVar.f11291r).startsWith("android-app://")) {
                                            z2 = true;
                                        } else {
                                            z2 = false;
                                        }
                                    }
                                    if (!z10 && !z2) {
                                        jVar = null;
                                    }
                                }
                                if (jVar != null) {
                                    arrayList4.add(jVar);
                                }
                                i12++;
                                fOptDouble = f10;
                                jSONArrayOptJSONArray2 = jSONArray2;
                                arrayList3 = arrayList5;
                                strJ3 = str3;
                                str2 = str;
                            }
                            arrayList = arrayList3;
                        } else {
                            arrayList = arrayList3;
                        }
                        String str5 = strJ3;
                        float f11 = fOptDouble;
                        if (i6 == 0) {
                            i10 = 0;
                            listSubList = arrayList4.subList(0, Math.min(jSONObjectOptJSONObject.optInt("not_installed_max_results", Integer.MAX_VALUE), arrayList4.size()));
                        } else {
                            i10 = 0;
                            listSubList = arrayList4;
                        }
                        List list = listSubList;
                        fm.a aVar = list.isEmpty() ? null : new fm.a(strJ1, strJ0, strJ2, str5, f11, list);
                        arrayList2 = arrayList;
                        if (aVar != null) {
                            arrayList2.add(aVar);
                        }
                    }
                    i11++;
                    arrayList3 = arrayList2;
                    v1Var = v1Var;
                    jSONArrayOptJSONArray = jSONArray;
                }
            }
            v1 v1Var2 = v1Var;
            o oVar = new o(arrayList3);
            v1Var2.getClass();
            w1 w1Var = v1Var2.f12018a;
            w1Var.getClass();
            Log.i("SearchEngineBranch", "BranchSearchResult is received");
            v1Var2.f12019b.f16619e = oVar;
            w1Var.f12030l.countDown();
        }
    }

    @Override // dagger.hilt.android.internal.builders.ActivityComponentBuilder
    public final ActivityComponent build() {
        Preconditions.checkBuilderRequirement((Activity) this.f11187j, Activity.class);
        return new i((t) this.f11185h, (gl.k) this.f11186i);
    }

    public final Location c(String str) {
        Object obj = this.f11186i;
        if (((LocationManager) obj) == null) {
            return null;
        }
        try {
            if (((LocationManager) obj).isProviderEnabled(str)) {
                return ((LocationManager) this.f11186i).getLastKnownLocation(str);
            }
        } catch (Exception e3) {
            Log.d("TwilightManager", "Failed to get last known location", e3);
        }
        return null;
    }

    public final Method d(Class cls) {
        Method method;
        Class cls2;
        String str = (String) this.f11186i;
        if (str == null) {
            return null;
        }
        try {
            method = cls.getMethod(str, (Class[]) this.f11187j);
            try {
                if ((method.getModifiers() & 1) == 0) {
                    method = null;
                }
            } catch (NoSuchMethodException unused) {
            }
        } catch (NoSuchMethodException unused2) {
        }
        if (method == null || (cls2 = (Class) this.f11185h) == null || cls2.isAssignableFrom(method.getReturnType())) {
            return method;
        }
        return null;
    }

    public Object e(n4.b bVar) {
        return this.f11187j;
    }

    public final Object f(float f10, float f11, Object obj, Object obj2, float f12, float f13, float f14) {
        n4.b bVar = (n4.b) this.f11185h;
        bVar.f18047a = f10;
        bVar.f18048b = f11;
        bVar.f18049c = obj;
        bVar.f18050d = obj2;
        bVar.f18051e = f12;
        bVar.f18052f = f13;
        bVar.f18053g = f14;
        return e(bVar);
    }

    public final void finalize() throws Throwable {
        switch (this.f11184e) {
            case 12:
                k();
                break;
            default:
                super.finalize();
                break;
        }
    }

    public final Object g(Object obj, Object... objArr) {
        Method methodD = d(obj.getClass());
        if (methodD == null) {
            throw new AssertionError("Method " + ((String) this.f11186i) + " not supported for object " + obj);
        }
        try {
            return methodD.invoke(obj, objArr);
        } catch (IllegalAccessException e3) {
            AssertionError assertionError = new AssertionError("Unexpectedly could not call: " + methodD);
            assertionError.initCause(e3);
            throw assertionError;
        }
    }

    public final void h(Object obj, Object... objArr) {
        try {
            Method methodD = d(obj.getClass());
            if (methodD == null) {
                return;
            }
            try {
                methodD.invoke(obj, objArr);
            } catch (IllegalAccessException unused) {
            }
        } catch (InvocationTargetException e3) {
            Throwable targetException = e3.getTargetException();
            if (targetException instanceof RuntimeException) {
                throw ((RuntimeException) targetException);
            }
            AssertionError assertionError = new AssertionError("Unexpected exception");
            assertionError.initCause(targetException);
            throw assertionError;
        }
    }

    public final boolean i(int i6, g0.e eVar, androidx.constraintlayout.widget.e eVar2) {
        h0.b bVar = (h0.b) this.f11186i;
        int[] iArr = eVar.f11392o0;
        bVar.f12578a = iArr[0];
        bVar.f12579b = iArr[1];
        bVar.f12580c = eVar.o();
        ((h0.b) this.f11186i).f12581d = eVar.i();
        h0.b bVar2 = (h0.b) this.f11186i;
        bVar2.f12586i = false;
        bVar2.f12587j = i6;
        boolean z2 = bVar2.f12578a == 3;
        boolean z3 = bVar2.f12579b == 3;
        boolean z9 = z2 && eVar.V > 0.0f;
        boolean z10 = z3 && eVar.V > 0.0f;
        int[] iArr2 = eVar.f11397t;
        if (z9 && iArr2[0] == 4) {
            bVar2.f12578a = 1;
        }
        if (z10 && iArr2[1] == 4) {
            bVar2.f12579b = 1;
        }
        eVar2.b(eVar, bVar2);
        eVar.K(((h0.b) this.f11186i).f12582e);
        eVar.H(((h0.b) this.f11186i).f12583f);
        Object obj = this.f11186i;
        h0.b bVar3 = (h0.b) obj;
        eVar.E = bVar3.f12585h;
        int i10 = bVar3.f12584g;
        eVar.Z = i10;
        eVar.E = i10 > 0;
        h0.b bVar4 = (h0.b) obj;
        bVar4.f12587j = 0;
        return bVar4.f12586i;
    }

    public final void j(g0.f fVar, int i6, int i10, int i11) {
        int i12 = fVar.f11365a0;
        int i13 = fVar.f11367b0;
        fVar.f11365a0 = 0;
        fVar.f11367b0 = 0;
        fVar.K(i10);
        fVar.H(i11);
        if (i12 < 0) {
            fVar.f11365a0 = 0;
        } else {
            fVar.f11365a0 = i12;
        }
        if (i13 < 0) {
            fVar.f11367b0 = 0;
        } else {
            fVar.f11367b0 = i13;
        }
        g0.f fVar2 = (g0.f) this.f11187j;
        fVar2.f11405s0 = i6;
        fVar2.N();
    }

    public final void k() {
        ((Handler) this.f11185h).removeCallbacks((Runnable) this.f11186i);
    }

    public final void l(g0.f fVar) {
        ((ArrayList) this.f11185h).clear();
        int size = fVar.f11421p0.size();
        for (int i6 = 0; i6 < size; i6++) {
            g0.e eVar = (g0.e) fVar.f11421p0.get(i6);
            int[] iArr = eVar.f11392o0;
            if (iArr[0] == 3 || iArr[1] == 3) {
                ((ArrayList) this.f11185h).add(eVar);
            }
        }
        fVar.f11404r0.f12590a = true;
    }

    @Override // u0.c
    public final void onCancel() {
        ((Animator) this.f11185h).end();
        if (x0.I(2)) {
            Log.v("FragmentManager", "Animator from operation " + ((u1) this.f11186i) + " has been canceled.");
        }
    }

    public final String toString() {
        switch (this.f11184e) {
            case 3:
                String string = "[ ";
                if (((e0.i) this.f11185h) != null) {
                    for (int i6 = 0; i6 < 9; i6++) {
                        StringBuilder sbO = com.honeyspace.ui.common.parser.a.o(string);
                        sbO.append(((e0.i) this.f11185h).f9176n[i6]);
                        sbO.append(" ");
                        string = sbO.toString();
                    }
                }
                StringBuilder sbQ = com.honeyspace.ui.common.parser.a.q(string, "] ");
                sbQ.append((e0.i) this.f11185h);
                return sbQ.toString();
            default:
                return super.toString();
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ g(t tVar, gl.k kVar, int i6) {
        this(tVar, kVar);
        this.f11184e = 13;
    }

    public /* synthetic */ g(Object obj, Animator animator, u1 u1Var) {
        this.f11184e = 6;
        this.f11187j = obj;
        this.f11185h = animator;
        this.f11186i = u1Var;
    }

    public /* synthetic */ g(Object obj, Object obj2, Object obj3, int i6) {
        this.f11184e = i6;
        this.f11185h = obj;
        this.f11186i = obj2;
        this.f11187j = obj3;
    }

    public g(List list) {
        this.f11184e = 9;
        this.f11187j = list;
        this.f11185h = new ArrayList(list.size());
        this.f11186i = new ArrayList(list.size());
        for (int i6 = 0; i6 < list.size(); i6++) {
            ((List) this.f11185h).add(new d4.o((List) ((h4.f) list.get(i6)).f12680b.f24615h));
            ((List) this.f11186i).add(((h4.f) list.get(i6)).f12681c.o());
        }
    }

    public g(int i6) {
        this.f11184e = i6;
        if (i6 != 11) {
            this.f11185h = new n4.b();
            this.f11187j = null;
        } else {
            this.f11185h = new Object();
            this.f11186i = new ConcurrentHashMap();
            this.f11187j = new ReferenceQueue();
        }
    }

    public g(d0 d0Var) {
        this.f11184e = 0;
        this.f11185h = d0Var;
        this.f11186i = new w8.e(this, d0Var, 3);
        this.f11187j = new e(this, d0Var, 0);
    }

    public g(a4.h0 h0Var) {
        this.f11184e = 10;
        this.f11185h = new n4.b();
        this.f11187j = h0Var;
    }

    public g(h hVar, h hVar2) {
        this.f11184e = 3;
        this.f11187j = hVar;
        this.f11186i = hVar2;
    }

    public g(RepeatableCategoryImageButton repeatableCategoryImageButton) {
        this.f11184e = 12;
        this.f11187j = repeatableCategoryImageButton;
        this.f11185h = new Handler();
        this.f11186i = new androidx.activity.e(25, this);
    }

    public g(Context context, LocationManager locationManager) {
        this.f11184e = 2;
        this.f11187j = new z0();
        this.f11185h = context;
        this.f11186i = locationManager;
    }

    public g(g0.f fVar) {
        this.f11184e = 4;
        this.f11185h = new ArrayList();
        this.f11186i = new h0.b();
        this.f11187j = fVar;
    }

    public g(t tVar, gl.k kVar) {
        this.f11184e = 13;
        this.f11185h = tVar;
        this.f11186i = kVar;
    }
}
