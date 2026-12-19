package com.sec.android.app.launcher.gts;

import android.content.Context;
import android.content.pm.ProviderInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.gts.HoneySpaceGtsItemGroup;
import com.samsung.android.gtscell.GtsCellProvider;
import com.samsung.android.gtscell.ResultCallback;
import com.samsung.android.gtscell.data.GtsConfiguration;
import com.samsung.android.gtscell.data.GtsItem;
import gf.a;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import ml.o;
import mm.j;
import nm.l;
import nm.m;

/* JADX INFO: loaded from: classes2.dex */
public final class HoneySpaceGtsCellProvider extends GtsCellProvider implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f8155e = "HoneySpaceGtsCellProvider";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f8156h = new ArrayList();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final j f8157i = k.G(new a(16, this));

    @Override // com.samsung.android.gtscell.GtsCellProvider, android.content.ContentProvider
    public final void attachInfo(Context context, ProviderInfo providerInfo) {
        k.m(providerInfo, "info");
        super.attachInfo(context, providerInfo);
        ArrayList arrayList = this.f8156h;
        arrayList.clear();
        arrayList.add((o) this.f8157i.getValue());
    }

    @Override // com.samsung.android.gtscell.GtsCellItemProvider
    public final List getGtsItemGroups(String str) {
        k.m(str, "category");
        ArrayList arrayList = this.f8156h;
        ArrayList arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            l.x0(((HoneySpaceGtsItemGroup) it.next()).getGtsItemGroups(), arrayList2);
        }
        return m.W0(arrayList2);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8155e;
    }

    @Override // com.samsung.android.gtscell.GtsCellProvider
    public final void onSetGtsItemFinished(String str) {
        k.m(str, "category");
        LogTagBuildersKt.info(this, "onSetGtsItemFinished ".concat(str));
        Iterator it = this.f8156h.iterator();
        while (it.hasNext()) {
            ((HoneySpaceGtsItemGroup) it.next()).onSetGtsItemFinished();
        }
    }

    @Override // com.samsung.android.gtscell.GtsCellItemProvider
    public final void setGtsItem(String str, GtsItem gtsItem, GtsConfiguration gtsConfiguration, ResultCallback resultCallback) {
        Object next;
        k.m(str, "fromCategory");
        k.m(gtsItem, "fromItem");
        k.m(gtsConfiguration, "fromConfiguration");
        k.m(resultCallback, "resultCallback");
        LogTagBuildersKt.info(this, "setGtsItem " + gtsItem.getKey() + " = " + gtsItem.getTypedValue());
        Iterator it = this.f8156h.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!((HoneySpaceGtsItemGroup) next).setGtsItem(gtsItem, gtsConfiguration, resultCallback));
        HoneySpaceGtsItemGroup honeySpaceGtsItemGroup = (HoneySpaceGtsItemGroup) next;
        if (honeySpaceGtsItemGroup != null) {
            LogTagBuildersKt.info(this, "handled : " + gtsItem.getKey() + " by " + honeySpaceGtsItemGroup);
        }
    }
}
