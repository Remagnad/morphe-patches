package s9;

import android.app.ActivityOptions;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Point;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.samsung.android.desktopmode.SemDesktopModeManager;
import com.samsung.android.desktopmode.SemDesktopModeState;
import com.sec.android.app.launcher.R;
import f9.k2;
import f9.p1;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes.dex */
public final class e implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final o9.n f22132e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyDataSource f22133h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneySystemController f22134i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final QuickOptionUtil f22135j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final o9.h f22136k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final o9.m f22137l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final y9.b f22138m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final o9.c f22139n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final k2 f22140o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final p1 f22141p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final f9.u0 f22142q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final f9.f0 f22143r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f22144s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public z0 f22145t;

    @Inject
    public e(o9.n nVar, HoneyDataSource honeyDataSource, HoneySystemController honeySystemController, QuickOptionUtil quickOptionUtil, o9.h hVar, o9.m mVar, y9.b bVar, o9.c cVar, k2 k2Var, p1 p1Var, f9.u0 u0Var, f9.f0 f0Var) {
        gi.k.m(nVar, "modelDataManagerImpl");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(honeySystemController, "honeySystemController");
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(hVar, "honeyPotManager");
        gi.k.m(mVar, "keywordSource");
        gi.k.m(bVar, "sipController");
        gi.k.m(cVar, "alertDialogManager");
        gi.k.m(k2Var, "tipCardDataManager");
        gi.k.m(p1Var, "searchableManager");
        gi.k.m(u0Var, "runestoneManager");
        gi.k.m(f0Var, "invalidateManager");
        this.f22132e = nVar;
        this.f22133h = honeyDataSource;
        this.f22134i = honeySystemController;
        this.f22135j = quickOptionUtil;
        this.f22136k = hVar;
        this.f22137l = mVar;
        this.f22138m = bVar;
        this.f22139n = cVar;
        this.f22140o = k2Var;
        this.f22141p = p1Var;
        this.f22142q = u0Var;
        this.f22143r = f0Var;
        this.f22144s = 2;
    }

    public final void a(String str) {
        gi.k.m(str, "searchKeyword");
        this.f22132e.a(str);
    }

    public final void b() {
        this.f22138m.a(true);
    }

    public final boolean c(Context context) {
        gi.k.m(context, "context");
        try {
            Object systemService = context.getSystemService("desktopmode");
            gi.k.k(systemService, "null cannot be cast to non-null type com.samsung.android.desktopmode.SemDesktopModeManager");
            SemDesktopModeState desktopModeState = ((SemDesktopModeManager) systemService).getDesktopModeState();
            return desktopModeState != null && desktopModeState.getDisplayType() == 102;
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "isDualMode : " + e3.getMessage());
        }
    }

    public final boolean d() {
        return this.f22144s == 3;
    }

    public final ActivityOptions e(Resources resources) {
        int integer = resources.getInteger(R.integer.pop_over_activity_width);
        int integer2 = resources.getInteger(R.integer.pop_over_activity_height);
        Point point = new Point(resources.getInteger(R.integer.pop_over_activity_margin_right), resources.getInteger(R.integer.pop_over_activity_margin_top));
        ActivityOptions activityOptionsSemSetPopOverOptions = ActivityOptions.makeBasic().semSetPopOverOptions(new int[]{integer, integer}, new int[]{integer2, integer2}, new Point[]{point, point}, new int[]{33, 33});
        gi.k.l(activityOptionsSemSetPopOverOptions, "makeBasic().semSetPopOve…height, margin, position)");
        return activityOptionsSemSetPopOverOptions;
    }

    public final void f(String str) {
        gi.k.m(str, "searchKeyword");
        o9.n nVar = this.f22132e;
        nVar.getClass();
        f9.y yVar = nVar.f18703h;
        yVar.getClass();
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new f9.x(yVar, str, null), 3, null);
        b();
    }

    public final void g(String str) {
        gi.k.m(str, "keyword");
        b();
        this.f22138m.b();
        this.f22137l.a(str);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "CardActionContext";
    }
}
