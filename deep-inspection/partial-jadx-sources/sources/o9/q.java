package o9;

import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.searchrecommend.RunestoneSearchRecommendApi;
import com.samsung.android.rubin.sdk.module.inferenceengine.searchrecommend.model.SFinderCategory;
import f9.u0;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final u0 f18720a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f18721b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f18722c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Map f18723d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Map f18724e;

    @Inject
    public q(u0 u0Var) {
        gi.k.m(u0Var, "runeStoneManager");
        this.f18720a = u0Var;
        this.f18721b = 100;
        this.f18722c = 11;
        Map mapU0 = nm.u.u0(new mm.f("SUGGESTED_TIPCARD", 1), new mm.f("SUGGESTED_APPS", 2), new mm.f("HOT_WORDS", 3), new mm.f("SUGGESTED_TAG", 4), new mm.f("SUGGESTED_DIRECTORY", 5), new mm.f("HISTORY_KEYWORD", 6), new mm.f("AppTask", 11), new mm.f("PREDICT_CONTENTS", 12), new mm.f("PREDICT_KEYWORD", 13), new mm.f("com.android.settings.intelligence", 14), new mm.f("com.android.systemui", 20), new mm.f("PREDICT_APP_OPTIONS", 21), new mm.f("com.samsung.android.app.contacts", 22), new mm.f("com.samsung.android.app.routines", 101), new mm.f("com.samsung.android.bixby.agent", 102), new mm.f("BRANCH", 103), new mm.f("com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity", 104), new mm.f("com.android.vending/", 105), new mm.f("WEB_SEARCH_SUGGESTION", 199), new mm.f("com.samsung.android.app.galaxyfinder/moreoptions", 200), new mm.f("WEB_SEARCH", Integer.valueOf(HttpStatusCodes.STATUS_CODE_CREATED)), new mm.f("SEARCH_MORE", Integer.valueOf(HttpStatusCodes.STATUS_CODE_ACCEPTED)), new mm.f("SEARCH_PROGRESS", 203));
        this.f18723d = mapU0;
        this.f18724e = mapU0;
    }

    public final int a(String str) {
        gi.k.m(str, "informantKey");
        Integer num = (Integer) this.f18724e.get(str);
        return num != null ? num.intValue() : this.f18721b;
    }

    /* JADX WARN: Code duplicated, block: B:37:0x00e8  */
    public final void b(String str) {
        List<String> categories;
        List listP;
        gi.k.m(str, "query");
        u0 u0Var = this.f18720a;
        u0Var.getClass();
        if (u0Var.A == u0Var.f10725h) {
            u0Var.c();
        }
        int i6 = 0;
        boolean z2 = u0Var.A == u0Var.f10727j;
        nm.o oVar = nm.o.f18313e;
        if (z2) {
            long jA = en.d.a();
            LogTagBuildersKt.info(u0Var, "getRecommendation:");
            ApiResult<SFinderCategory, CommonCode> recommendedSFinderCategories = new RunestoneSearchRecommendApi(u0Var.f10724e).getRecommendedSFinderCategories(str);
            if (recommendedSFinderCategories instanceof ApiResult.SUCCESS) {
                categories = recommendedSFinderCategories.toSuccess().getData().getCategories();
                LogTagBuildersKt.info(u0Var, "getRecommendation: finished " + en.a.c(en.e.a(jA)) + "ms");
            } else {
                LogTagBuildersKt.info(u0Var, "getRecommendation: failed " + recommendedSFinderCategories.getCode());
                categories = oVar;
            }
        } else {
            categories = oVar;
        }
        List<String> listR0 = nm.m.R0(uh.a.P("AppTask", "com.android.settings.intelligence", "com.samsung.android.app.contacts"), new e0.g(7, categories));
        ArrayList arrayList = new ArrayList(cn.n.u0(listR0, 10));
        for (String str2 : listR0) {
            int iHashCode = str2.hashCode();
            if (iHashCode != -465620802) {
                if (iHashCode != -64064160) {
                    if (iHashCode == 870695718 && str2.equals("AppTask")) {
                        listP = uh.a.P("AppTask", "PREDICT_CONTENTS");
                    } else {
                        listP = oVar;
                    }
                } else if (str2.equals("com.samsung.android.app.contacts")) {
                    listP = uh.a.O("com.samsung.android.app.contacts");
                } else {
                    listP = oVar;
                }
            } else if (str2.equals("com.android.settings.intelligence")) {
                listP = uh.a.P("PREDICT_KEYWORD", "com.android.settings.intelligence");
            } else {
                listP = oVar;
            }
            arrayList.add(listP);
        }
        ArrayList arrayListV0 = cn.n.v0(arrayList);
        LinkedHashMap linkedHashMapB0 = nm.u.B0(this.f18723d);
        ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayListV0, 10));
        for (Object obj : arrayListV0) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            linkedHashMapB0.put((String) obj, Integer.valueOf(this.f18722c + i6));
            arrayList2.add(mm.n.f17980a);
            i6 = i10;
        }
        this.f18724e = linkedHashMapB0;
    }
}
