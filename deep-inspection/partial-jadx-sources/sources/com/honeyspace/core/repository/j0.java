package com.honeyspace.core.repository;

import android.content.Context;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyFactory;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneyPlugin;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import java.util.List;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class j0 implements HoneyFactory, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final s1 f5985e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final h8.c f5986h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final h0 f5987i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f5988j;

    @Inject
    public j0(s1 s1Var, h8.c cVar, HoneyDataSource honeyDataSource, HoneySystemSource honeySystemSource, HoneySystemController honeySystemController, h0 h0Var) {
        gi.k.m(s1Var, "pluginManager");
        gi.k.m(cVar, "honeyInfoMapper");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(honeySystemController, "honeySystemController");
        gi.k.m(h0Var, "honeyCache");
        this.f5985e = s1Var;
        this.f5986h = cVar;
        this.f5987i = h0Var;
        this.f5988j = "HoneyFactoryImpl";
        s1Var.f6119j = this;
        s1Var.f6120k = honeyDataSource;
        s1Var.f6121l = honeySystemSource;
        s1Var.f6122m = honeySystemController;
    }

    @Override // com.honeyspace.sdk.HoneyFactory
    public final void clearCache() {
        LogTagBuildersKt.info(this, "clearCache");
        h0 h0Var = this.f5987i;
        synchronized (h0Var.f5954e) {
            h0Var.f5954e.clear();
        }
    }

    @Override // com.honeyspace.sdk.HoneyFactory
    public final Honey create(HoneyInfo honeyInfo, HoneyData honeyData, Context context) {
        Honey honeyCreateHoney;
        gi.k.m(honeyInfo, "honeyInfo");
        gi.k.m(honeyData, "honeyData");
        HoneyInfo honeyInfoA = this.f5986h.a(honeyInfo);
        LogTagBuildersKt.info(this, "create honeyInfo=" + honeyInfoA + ", honeyData=" + honeyData + ", context=" + (context == null ? "null" : context));
        HoneyPlugin honeyPluginA = this.f5985e.a(honeyInfoA.getPackageName());
        if (honeyPluginA == null || (honeyCreateHoney = honeyPluginA.createHoney(honeyInfoA, honeyData, context)) == null) {
            return null;
        }
        honeyCreateHoney.onCreate();
        return honeyCreateHoney;
    }

    @Override // com.honeyspace.sdk.HoneyFactory
    public final Honey createAlone(HoneyInfo honeyInfo, HoneyData honeyData, Context context) {
        Honey honeyCreateHoney;
        gi.k.m(honeyInfo, "honeyInfo");
        gi.k.m(honeyData, "honeyData");
        HoneyInfo honeyInfoA = this.f5986h.a(honeyInfo);
        LogTagBuildersKt.info(this, "createAlone honeyInfo=" + honeyInfoA + ", honeyData=" + honeyData + ", context=" + (context == null ? "null" : context));
        HoneyPlugin honeyPluginA = this.f5985e.a(honeyInfoA.getPackageName());
        if (honeyPluginA == null || (honeyCreateHoney = honeyPluginA.createHoney(honeyInfoA, honeyData, context)) == null) {
            return null;
        }
        honeyCreateHoney.setStandAlone();
        honeyCreateHoney.onCreate();
        return honeyCreateHoney;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f5988j;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0075 A[Catch: all -> 0x00c3, TRY_ENTER, TRY_LEAVE, TryCatch #0 {, blocks: (B:4:0x0021, B:6:0x002c, B:10:0x0034, B:12:0x003e, B:14:0x0044, B:16:0x0048, B:18:0x0052, B:20:0x005b, B:24:0x0063, B:27:0x0075), top: B:47:0x0021 }] */
    @Override // com.honeyspace.sdk.HoneyFactory
    public final Honey obtain(HoneyInfo honeyInfo, HoneyData honeyData, Context context) {
        Honey honey;
        Honey honeyCreateHoney;
        gi.k.m(honeyInfo, "honeyInfo");
        gi.k.m(honeyData, "honeyData");
        HoneyInfo honeyInfoA = this.f5986h.a(honeyInfo);
        h0 h0Var = this.f5987i;
        h0Var.getClass();
        gi.k.m(honeyInfoA, "honeyInfo");
        String type = honeyInfoA.getType();
        synchronized (h0Var.f5954e) {
            List list = (List) h0Var.f5954e.get(type);
            if (list != null && !list.isEmpty()) {
                honey = (Honey) nm.l.B0(list);
                Honey honey2 = h0Var.f5956i;
                if (honey2 == null || !gi.k.d(honey, honey2)) {
                    honey.updateData(honeyData);
                    honey.updateHoneyInfo(honeyInfoA);
                } else {
                    HoneyData honeyData2 = h0Var.f5957j;
                    Boolean boolValueOf = honeyData2 != null ? Boolean.valueOf(honeyData2.equals(honeyData)) : null;
                    gi.k.j(boolValueOf);
                    if (boolValueOf.booleanValue()) {
                        honey.updateData(honeyData);
                        honey.updateHoneyInfo(honeyInfoA);
                    } else if (!list.isEmpty()) {
                        Honey honey3 = (Honey) nm.l.B0(list);
                        h0Var.a(honey);
                        honey3.updateData(honeyData);
                        honey3.updateHoneyInfo(honeyInfoA);
                        honey = honey3;
                    }
                }
            }
            honey = null;
        }
        if (honey != null) {
            honey.onCreate();
            return honey;
        }
        LogTagBuildersKt.debug(this, "createRecycle honeyInfo=" + honeyInfoA + ", honeyData=" + honeyData + ", context=" + (context == null ? "null" : context));
        HoneyPlugin honeyPluginA = this.f5985e.a(honeyInfoA.getPackageName());
        if (honeyPluginA == null || (honeyCreateHoney = honeyPluginA.createHoney(honeyInfoA, honeyData, context)) == null) {
            return null;
        }
        honeyCreateHoney.onCreate();
        return honeyCreateHoney;
    }

    @Override // com.honeyspace.sdk.HoneyFactory
    public final void recycle(Honey honey) {
        gi.k.m(honey, "honey");
        honey.clear();
        this.f5987i.a(honey);
    }

    @Override // com.honeyspace.sdk.HoneyFactory
    public final void setA11yFocusedHoney(Honey honey) {
        gi.k.m(honey, "honey");
        h0 h0Var = this.f5987i;
        h0Var.getClass();
        h0Var.f5956i = honey;
        h0Var.f5957j = honey.getData();
    }
}
