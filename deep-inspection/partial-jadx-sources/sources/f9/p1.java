package f9;

import android.app.SearchManager;
import android.app.SearchableInfo;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.util.Log;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public class p1 {
    private final String PREF_SEARCH_LOCATIONS;
    private final String STORE_AUTHORITY_INDIA;
    private final String TAG;
    private Map<String, ? extends c1> candidateSearchableList;
    private final h9.b configurationSource;
    private final Context context;
    private Map<String, Boolean> enabledSearchable;
    private final HoneySystemSource honeySystemSource;
    private final q1 searchableUpdater;
    private final b1 validChecker;

    @Inject
    public p1(@ApplicationContext Context context, HoneySystemSource honeySystemSource, q1 q1Var, h9.b bVar) {
        gi.k.m(context, "context");
        this.context = context;
        this.honeySystemSource = honeySystemSource;
        this.searchableUpdater = q1Var;
        this.configurationSource = bVar;
        this.TAG = "SearchableManager";
        this.candidateSearchableList = nm.p.f18314e;
        this.PREF_SEARCH_LOCATIONS = "pref_search_locations";
        this.STORE_AUTHORITY_INDIA = "com.samsung.android.lib.galaxyfinder.devicesearchindex.finderprovider";
        Log.i("SearchableManager", "init is called");
        CoroutineScope CoroutineScope = CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault());
        initCandidateSearchableList(CoroutineScope);
        BuildersKt__Builders_commonKt.launch$default(CoroutineScope, null, null, new f1(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(CoroutineScope, null, null, new g1(this, null), 3, null);
        Map all = context.getSharedPreferences("pref_search_locations", 0).getAll();
        gi.k.k(all, "null cannot be cast to non-null type kotlin.collections.MutableMap<kotlin.String, kotlin.Boolean>");
        uh.a.e(all);
        this.enabledSearchable = all;
        this.validChecker = new o1(this);
    }

    public static final void access$addDynamicSearchable(p1 p1Var, String str) {
        Object systemService = p1Var.context.getSystemService(OverlayAppsHelper.DATA_SEARCH);
        gi.k.k(systemService, "null cannot be cast to non-null type android.app.SearchManager");
        List listSemGetSearchablesInInsightSearch = ((SearchManager) systemService).semGetSearchablesInInsightSearch(true);
        gi.k.l(listSemGetSearchablesInInsightSearch, "sm.semGetSearchablesInInsightSearch(true)");
        ArrayList<SearchableInfo> arrayList = new ArrayList();
        for (Object obj : listSemGetSearchablesInInsightSearch) {
            SearchableInfo searchableInfo = (SearchableInfo) obj;
            boolean z2 = false;
            if (gi.k.d(searchableInfo.getSearchActivity().getPackageName(), str)) {
                String suggestAuthority = searchableInfo.getSuggestAuthority();
                if (!(suggestAuthority == null || suggestAuthority.length() == 0)) {
                    String suggestPackage = searchableInfo.getSuggestPackage();
                    if (!(suggestPackage == null || suggestPackage.length() == 0) && !b(searchableInfo.getSearchActivity().getPackageName())) {
                        z2 = true;
                    }
                }
            }
            if (z2) {
                arrayList.add(obj);
            }
        }
        for (SearchableInfo searchableInfo2 : arrayList) {
            if (p1Var.candidateSearchableList.keySet().contains(str)) {
                p1Var.a(str);
            } else {
                String packageName = searchableInfo2.getSearchActivity().getPackageName();
                gi.k.l(packageName, "it.searchActivity.packageName");
                w0 w0Var = new w0(packageName, 2);
                String className = searchableInfo2.getSearchActivity().getClassName();
                gi.k.l(className, "it.searchActivity.className");
                w0Var.k(className);
                w0Var.s(searchableInfo2);
                w0Var.n(y0.f10785t);
                p1Var.candidateSearchableList = nm.u.w0(p1Var.candidateSearchableList, new mm.f(str, w0Var));
                Log.i(p1Var.TAG, "addDynamicSearchable: " + str + ", " + searchableInfo2.getSuggestAuthority());
            }
        }
    }

    public static final /* synthetic */ boolean access$isBlockedPackage(p1 p1Var, String str) {
        p1Var.getClass();
        return b(str);
    }

    public static final String access$packageNameToInformantKey(p1 p1Var, String str) {
        p1Var.getClass();
        switch (str.hashCode()) {
            case -2075712516:
                return !str.equals("com.google.android.youtube") ? str : "com.google.android.youtube/";
            case -1225090538:
                return !str.equals("com.sec.android.app.samsungapps") ? str : "com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity";
            case -1046965711:
                return !str.equals("com.android.vending") ? str : "com.android.vending/";
            case 346148845:
                return !str.equals("com.iloen.melon") ? str : "com.iloen.melon/";
            case 500802662:
                return !str.equals("com.netflix.mediaclient") ? str : "com.netflix.mediaclient";
            case 613209156:
                return !str.equals("com.spotify.music") ? str : "com.spotify.music/";
            default:
                return str;
        }
    }

    public static final void access$removeDynamicSearchable(p1 p1Var, String str) {
        c1 c1Var = p1Var.candidateSearchableList.get(str);
        if (gi.k.d(c1Var != null ? c1Var.f10476m : null, y0.f10785t)) {
            Map<String, ? extends c1> map = p1Var.candidateSearchableList;
            gi.k.m(map, "<this>");
            Map<String, ? extends c1> mapB0 = nm.u.B0(map);
            mapB0.remove(str);
            int size = mapB0.size();
            if (size == 0) {
                mapB0 = nm.p.f18314e;
            } else if (size == 1) {
                mapB0 = zn.a.p0(mapB0);
            }
            p1Var.candidateSearchableList = mapB0;
            android.support.v4.media.e.y("removeDynamicSearchable: ", str, p1Var.TAG);
        }
    }

    public static boolean b(String str) {
        ArrayList arrayListQ = uh.a.Q(xn.s.F("Y29tLmdvb2dsZS5hbmRyb2lkLmFwcHMuYm9va3M="), xn.s.F("Y29tLmFuZHJvaWQuY2hyb21l"), xn.s.F("Y29tLmdvb2dsZS5hbmRyb2lkLmFwcHMuZG9jcw=="), xn.s.F("Y29tLmdvb2dsZS5hbmRyb2lkLnZpZGVvcw=="), xn.s.F("LmFtYXpvbi4="), xn.s.F("Y29tLmltZGIubW9iaWxl"), xn.s.F("LmViYXku"), xn.s.F("Y29tLnR3aXR0ZXIuYW5kcm9pZA=="), xn.s.F("Y29tLnBheXBhbC5hbmRyb2lkLnAycG1vYmlsZQ=="), xn.s.F("Y29tLnRyaXBhZHZpc29yLnRyaXBhZHZpc29y"), xn.s.F("Y29tLmJhaWR1LnNlYXJjaGJveF9zYW1zdW5n"), xn.s.F("Y29tLmJhaWR1LnNlYXJjaGJveA=="), xn.s.F("Y29tLmJhaWR1Lm5ldGRpc2tfc3M="), xn.s.F("Y29tLmFuZHJvaWQuY29udGFjdHM"));
        if (arrayListQ.isEmpty()) {
            return false;
        }
        Iterator it = arrayListQ.iterator();
        while (it.hasNext()) {
            if (gi.k.d((String) it.next(), str)) {
                return true;
            }
        }
        return false;
    }

    public final void a(String str) {
        android.support.v4.media.e.y("invalidate: ", str, this.TAG);
        c1 c1Var = this.candidateSearchableList.get(str);
        if (c1Var != null) {
            c1Var.f10475l = c1Var.f10465b;
        }
    }

    public c1 getActiveSearchableFor(String str) {
        gi.k.m(str, "informantKey");
        c1 c1Var = this.candidateSearchableList.get(str);
        if (c1Var == null || !c1Var.i(this.validChecker)) {
            return null;
        }
        Boolean bool = this.enabledSearchable.get(c1Var.f10464a);
        if (bool != null ? bool.booleanValue() : c1Var.f10473j) {
            return c1Var;
        }
        return null;
    }

    public final Flow<List<c1>> getActiveSearchableList() {
        return FlowKt.flow(new m1(this, null));
    }

    /* JADX WARN: Code duplicated, block: B:53:0x03a7  */
    public Map getCandidateSearchable() {
        boolean z2;
        kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
        long jP = zl.b.P();
        w0 w0Var = new w0("com.samsung.android.app.tips");
        w0Var.j("Tips");
        a1 a1Var = a1.f10433t;
        w0Var.n(a1Var);
        Intent intent = new Intent();
        intent.setComponent(ComponentName.unflattenFromString("com.samsung.android.app.tips/.search.TipsSearchActivity"));
        w0Var.r(intent);
        w0Var.o(new ComponentName("com.samsung.android.app.tips", "com.samsung.android.app.tips.TipsMainActivity"));
        w0 w0Var2 = new w0(WidgetSearchProvider.LAUNCHER_PACKAGE);
        w0Var2.j(WidgetSearchProvider.WIDGET_SEARCH_PROVIDER_AUTHORITIES);
        w0Var2.n(a1Var);
        Intent intent2 = new Intent();
        intent2.setComponent(ComponentName.unflattenFromString("com.sec.android.app.launcher/com.android.launcher3.uioverrides.QuickstepLauncher"));
        w0Var2.r(intent2);
        w0 w0Var3 = new w0("com.samsung.android.app.routines");
        w0Var3.j("com.samsung.android.app.routines.RoutineSearchProvider");
        w0Var3.n(a1Var);
        Intent intent3 = new Intent("com.samsung.android.app.routines.NAVI_LAUNCH_FOR_SEARCH");
        intent3.setComponent(ComponentName.unflattenFromString("com.samsung.android.app.routines/.ui.main.search.RoutineMainSearchActivity"));
        w0Var3.r(intent3);
        w0Var3.o(new ComponentName("com.samsung.android.app.routines", "com.samsung.android.app.routines.ui.main.RoutineLaunchActivityDummy"));
        w0 w0Var4 = new w0("com.android.systemui");
        w0Var4.k("com.android.systemui.indexsearch.DetailPanelLaunchActivity");
        w0Var4.j("com.android.systemui.indexsearch.provider");
        w0Var4.n(a1Var);
        Intent intent4 = new Intent("com.android.systemui.indexsearch.OPEN_DETAIL");
        intent4.setComponent(ComponentName.unflattenFromString("com.android.systemui/.indexsearch.DetailPanelLaunchActivity"));
        w0Var4.p(intent4);
        w0 w0Var5 = new w0("com.sec.android.app.samsungapps");
        w0Var5.j(this.STORE_AUTHORITY_INDIA);
        w0Var5.n(a1Var);
        w0Var5.o(new ComponentName("com.sec.android.app.samsungapps", "com.sec.android.app.samsungapps.SamsungAppsMainActivity"));
        w0 w0Var6 = new w0("com.samsung.android.voc");
        w0Var6.j("com.samsung.android.voc.sfinder.indexing.provider");
        z0 z0Var = z0.f10808t;
        w0Var6.n(z0Var);
        Intent intent5 = new Intent("com.samsung.android.intent.action.DEVICE_SEARCH");
        intent5.setComponent(ComponentName.unflattenFromString("com.samsung.android.voc/.LauncherActivity"));
        w0Var6.r(intent5);
        w0Var6.o(new ComponentName("com.samsung.android.voc", "com.samsung.android.voc.LauncherActivity"));
        w0 w0Var7 = new w0("com.sec.android.app.myfiles");
        w0Var7.j("com.sec.android.app.myfiles.deviceSearch.DeviceSearchIndexProvider");
        w0Var7.n(z0Var);
        Intent intent6 = new Intent("com.sec.android.app.myfiles.FINDER_SEARCH_IN_APP");
        intent6.setComponent(ComponentName.unflattenFromString("com.sec.android.app.myfiles/.ui.MainActivity"));
        w0Var7.r(intent6);
        w0Var7.o(new ComponentName("com.sec.android.app.myfiles", "com.sec.android.app.myfiles.ui.MainActivity"));
        w0 w0Var8 = new w0("com.samsung.android.email.provider");
        w0Var8.j("com.samsung.android.email.provider.devicesearch.DeviceSearchIndexProvider");
        w0Var8.n(z0Var);
        Intent intent7 = new Intent("android.intent.action.SEARCH");
        intent7.setComponent(ComponentName.unflattenFromString("com.samsung.android.email.provider/com.samsung.android.email.ui.activity.SearchActivity"));
        w0Var8.r(intent7);
        w0Var8.o(new ComponentName("com.samsung.android.email.provider", "com.samsung.android.email.ui.activity.SearchActivity"));
        w0 w0Var9 = new w0("com.samsung.android.messaging");
        w0Var9.j("com.samsung.android.messaging.ui.DeviceSearchProvider");
        w0Var9.n(z0Var);
        Intent intent8 = new Intent();
        intent8.setComponent(ComponentName.unflattenFromString("com.samsung.android.messaging/.ui.view.search.SearchActivity"));
        w0Var9.r(intent8);
        w0Var9.o(new ComponentName("com.samsung.android.messaging", "com.android.mms.ui.ConversationComposer"));
        w0 w0Var10 = new w0("com.samsung.android.app.contacts");
        w0Var10.j("com.samsung.android.devicesearch.contacts");
        w0Var10.n(z0Var);
        Intent intent9 = new Intent("android.intent.action.SEARCH");
        intent9.setComponent(ComponentName.unflattenFromString("com.samsung.android.app.contacts/com.samsung.android.contacts.search.activity.ContactSearchActivity"));
        w0Var10.r(intent9);
        w0Var10.o(new ComponentName("com.samsung.android.app.contacts", "com.samsung.android.contacts.contactslist.PeopleActivity"));
        w0 w0Var11 = new w0("com.android.settings.intelligence");
        w0Var11.j("com.samsung.android.settings.intelligence.search.devicesearch.DeviceSearchIndexProvider");
        w0Var11.n(z0Var);
        Intent intent10 = new Intent("com.samsung.android.action.DEVICE_SEARCH_TRAMPOLINE");
        intent10.setComponent(ComponentName.unflattenFromString("com.android.settings/com.samsung.android.settings.search.devicesearch.DeviceSearchTrampoline"));
        w0Var11.r(intent10);
        w0Var11.o(new ComponentName("com.android.settings", "com.android.settings.Settings"));
        ArrayList arrayListQ = uh.a.Q(w0Var, w0Var2, w0Var3, w0Var4, w0Var5, w0Var6, w0Var7, w0Var8, w0Var9, w0Var10, w0Var11);
        if (o.a()) {
            boolean z3 = e9.c.f9250a;
            if (oc.a.v()) {
                w0 w0Var12 = new w0("WEB_SEARCH", 0);
                w0Var12.m(oc.a.w(this.context));
                arrayListQ.add(w0Var12);
            }
            w0 w0Var13 = new w0("com.samsung.android.app.searchwidget");
            w0Var13.j("com.samsung.android.app.searchwidget.devicesearchindex.finderprovider");
            w0Var13.n(a1Var);
            ComponentName.unflattenFromString("com.samsung.android.app.searchwidget/.uimodule.searchable.DeviceSearchProvider");
            arrayListQ.add(w0Var13);
        } else {
            w0 w0Var14 = new w0("com.android.vending/", 1);
            w0Var14.q(xn.s.C());
            w0Var14.o(new ComponentName("com.android.vending", "com.android.vending.AssetBrowserActivity"));
            arrayListQ.add(w0Var14);
        }
        if (new k2(this.context).a()) {
            w0 w0Var15 = new w0("BRANCH", 0);
            w0Var15.m(false);
            arrayListQ.add(w0Var15);
        }
        w0 w0Var16 = new w0("com.netflix.mediaclient", 1);
        w0Var16.q(xn.s.E());
        w0Var16.o(new ComponentName("com.netflix.mediaclient", "com.netflix.mediaclient.ui.launch.UIWebViewActivity"));
        arrayListQ.add(w0Var16);
        w0 w0Var17 = new w0("com.spotify.music/", 1);
        w0Var17.q(xn.s.J());
        w0Var17.o(new ComponentName("com.spotify.music", "com.spotify.music.MainActivity"));
        arrayListQ.add(w0Var17);
        w0 w0Var18 = new w0("com.iloen.melon/", 1);
        w0Var18.q(xn.s.D());
        w0Var18.o(new ComponentName("com.iloen.melon", "com.iloen.melon.MusicBrowserActivity"));
        arrayListQ.add(w0Var18);
        w0 w0Var19 = new w0("com.google.android.youtube/", 1);
        w0Var19.q(xn.s.L());
        w0Var19.o(new ComponentName("com.google.android.youtube", "com.google.android.youtube.app.honeycomb.Shell$HomeActivity"));
        arrayListQ.add(w0Var19);
        w0 w0Var20 = new w0("com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity", 1);
        w0Var20.q(xn.s.B());
        w0Var20.o(new ComponentName("com.sec.android.app.samsungapps", "com.sec.android.app.samsungapps.SamsungAppsMainActivity"));
        arrayListQ.add(w0Var20);
        Object systemService = this.context.getSystemService(OverlayAppsHelper.DATA_SEARCH);
        gi.k.k(systemService, "null cannot be cast to non-null type android.app.SearchManager");
        SearchManager searchManager = (SearchManager) systemService;
        LinkedHashMap linkedHashMap = new LinkedHashMap(k9.c.m(zn.a.Q(cn.n.u0(arrayListQ, 10))));
        for (Object obj : arrayListQ) {
            linkedHashMap.put(((c1) obj).e(), obj);
        }
        Set setKeySet = linkedHashMap.keySet();
        List listSemGetSearchablesInInsightSearch = searchManager.semGetSearchablesInInsightSearch(true);
        if (listSemGetSearchablesInInsightSearch != null) {
            ArrayList<SearchableInfo> arrayList = new ArrayList();
            for (Object obj2 : listSemGetSearchablesInInsightSearch) {
                SearchableInfo searchableInfo = (SearchableInfo) obj2;
                ComponentName searchActivity = searchableInfo.getSearchActivity();
                String packageName = searchActivity != null ? searchActivity.getPackageName() : null;
                if (packageName == null || packageName.length() == 0) {
                    z2 = false;
                } else {
                    String suggestAuthority = searchableInfo.getSuggestAuthority();
                    if (suggestAuthority == null || suggestAuthority.length() == 0) {
                        z2 = false;
                    } else {
                        String suggestPackage = searchableInfo.getSuggestPackage();
                        if ((suggestPackage == null || suggestPackage.length() == 0) || b(searchableInfo.getSearchActivity().getPackageName()) || setKeySet.contains(searchableInfo.getSearchActivity().getPackageName())) {
                            z2 = false;
                        } else {
                            z2 = true;
                        }
                    }
                }
                if (z2) {
                    arrayList.add(obj2);
                }
            }
            for (SearchableInfo searchableInfo2 : arrayList) {
                String packageName2 = searchableInfo2.getSearchActivity().getPackageName();
                gi.k.l(packageName2, "it.searchActivity.packageName");
                w0 w0Var21 = new w0(packageName2, 2);
                String className = searchableInfo2.getSearchActivity().getClassName();
                gi.k.l(className, "it.searchActivity.className");
                w0Var21.k(className);
                w0Var21.s(searchableInfo2);
                w0Var21.n(y0.f10785t);
                arrayListQ.add(w0Var21);
            }
        }
        zVar.f16619e = arrayListQ;
        Log.i(this.TAG, "getCandidateSearchable: takes ".concat(en.a.f(new en.f(en.e.a(jP)).a())));
        Iterable iterable = (Iterable) zVar.f16619e;
        LinkedHashMap linkedHashMap2 = new LinkedHashMap(k9.c.m(zn.a.Q(cn.n.u0(iterable, 10))));
        for (Object obj3 : iterable) {
            linkedHashMap2.put(((c1) obj3).e(), obj3);
        }
        return linkedHashMap2;
    }

    public final Set<String> getCandidateSearchableKeys() {
        return this.candidateSearchableList.keySet();
    }

    public final Map<String, c1> getCandidateSearchableList() {
        return this.candidateSearchableList;
    }

    public final String getTAG() {
        return this.TAG;
    }

    public final b1 getValidChecker() {
        return this.validChecker;
    }

    public void initCandidateSearchableList(CoroutineScope coroutineScope) {
        if (coroutineScope != null) {
            BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new n1(this, null), 3, null);
        }
    }

    public final void initSearchableState() {
        this.context.getSharedPreferences(this.PREF_SEARCH_LOCATIONS, 0).edit().clear().apply();
        this.enabledSearchable.clear();
        boolean z2 = e9.c.f9250a;
        if (e9.c.f9253d) {
            setSearchableEnable("WEB_SEARCH", false);
        }
    }

    public final boolean isAllItemsEnabled() {
        Map<String, Boolean> map = this.enabledSearchable;
        if (map.isEmpty()) {
            return true;
        }
        for (Map.Entry<String, Boolean> entry : map.entrySet()) {
            if (!(gi.k.d(entry.getKey(), "BRANCH") || entry.getValue().booleanValue())) {
                return false;
            }
        }
        return true;
    }

    public final boolean isBranchEnable() {
        Boolean bool = this.enabledSearchable.get("BRANCH");
        if (bool != null) {
            return bool.booleanValue();
        }
        return false;
    }

    public final boolean isEnabled(String str) {
        gi.k.m(str, "informantKey");
        return getActiveSearchableFor(str) != null;
    }

    public final void refreshEnabledSearchable() {
        this.enabledSearchable.clear();
        Map all = this.context.getSharedPreferences(this.PREF_SEARCH_LOCATIONS, 0).getAll();
        gi.k.k(all, "null cannot be cast to non-null type kotlin.collections.MutableMap<kotlin.String, kotlin.Boolean>");
        uh.a.e(all);
        this.enabledSearchable = all;
    }

    public final void setCandidateSearchableList(Map<String, ? extends c1> map) {
        gi.k.m(map, "<set-?>");
        this.candidateSearchableList = map;
    }

    public final void setSearchableEnable(String str, boolean z2) {
        gi.k.m(str, "informantKey");
        this.enabledSearchable.put(str, Boolean.valueOf(z2));
    }
}
