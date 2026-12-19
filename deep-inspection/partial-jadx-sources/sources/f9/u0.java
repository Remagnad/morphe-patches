package f9;

import android.content.Context;
import android.content.pm.PackageManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.generalcollection.RunestoneCollectionApi;
import com.samsung.android.rubin.sdk.module.state.RunestoneStateApi;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneEnableCondition;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneState;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class u0 implements LogTag {
    public int A;
    public String B;
    public String C;
    public String D;
    public final RunestoneCollectionApi E;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f10724e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f10725h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f10726i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f10727j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f10728k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f10729l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f10730m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f10731n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f10732o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f10733p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final String f10734q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f10735r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final String f10736s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final String f10737t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final String f10738u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final String f10739v;
    public final String w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int f10740x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final String f10741y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final String f10742z;

    @Inject
    public u0(@ApplicationContext Context context) {
        gi.k.m(context, "context");
        this.f10724e = context;
        this.f10725h = -1;
        this.f10726i = 1;
        this.f10727j = 2;
        this.f10728k = 3;
        this.f10729l = "sf-kwd";
        this.f10730m = "sfv";
        this.f10731n = "stv";
        this.f10732o = "ssv";
        this.f10733p = "kw";
        this.f10734q = "cid";
        this.f10735r = "co";
        this.f10736s = "apn";
        this.f10737t = "ao";
        this.f10738u = "lt";
        this.f10739v = "1";
        this.w = "2";
        this.f10740x = -1;
        this.f10741y = "com.android.settings";
        this.f10742z = "com.samsung.android.scs";
        this.A = -1;
        this.E = new RunestoneCollectionApi(context);
    }

    public final String a(String str) {
        String str2;
        try {
            str2 = this.f10724e.getPackageManager().getPackageInfo(str, 0).versionName;
        } catch (PackageManager.NameNotFoundException e3) {
            LogTagBuildersKt.info(this, "getPackageVersion : " + e3.getMessage());
            str2 = null;
        }
        return str2 == null ? "" : str2;
    }

    public final void b() {
        if (this.B == null || this.C == null || this.D == null) {
            String packageName = this.f10724e.getPackageName();
            gi.k.l(packageName, "context.packageName");
            this.B = a(packageName);
            this.C = a(this.f10741y);
            this.D = a(this.f10742z);
        }
    }

    public final void c() {
        int i6;
        ApiResult<RunestoneState, CommonCode> runestoneState = new RunestoneStateApi(this.f10724e).getRunestoneState();
        if (runestoneState instanceof ApiResult.SUCCESS) {
            RunestoneState data = runestoneState.toSuccess().getData();
            gi.k.k(data, "null cannot be cast to non-null type com.samsung.android.rubin.sdk.module.state.model.RunestoneState");
            RunestoneState runestoneState2 = data;
            RunestoneEnableCondition runestoneEnableConditionComponent1 = runestoneState2.component1();
            Boolean boolComponent6 = runestoneState2.component6();
            if (runestoneEnableConditionComponent1 != RunestoneEnableCondition.ACCOUNT_NOT_SIGNED_IN) {
                if (runestoneEnableConditionComponent1 == RunestoneEnableCondition.OK) {
                    gi.k.j(boolComponent6);
                    i6 = boolComponent6.booleanValue() ? this.f10727j : this.f10728k;
                } else {
                    i6 = this.f10726i;
                }
            }
            this.A = i6;
        }
        LogTagBuildersKt.info(this, "getRubinState: error " + runestoneState.getCode());
        i6 = 0;
        this.A = i6;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "RuneStoneManager";
    }
}
