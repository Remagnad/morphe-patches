package ml;

import android.content.Context;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.gts.HoneySpaceGtsItem;
import com.honeyspace.sdk.gts.HoneySpaceGtsItemGroup;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.samsung.android.gtscell.ResultCallback;
import com.samsung.android.gtscell.data.GtsConfiguration;
import com.samsung.android.gtscell.data.GtsItem;
import com.samsung.android.gtscell.data.GtsItemSupplierGroupBuilder;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.EntryPointAccessors;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gl.t;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import javax.inject.Provider;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import q4.a0;
import q4.l0;
import q7.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class o implements HoneySpaceGtsItemGroup, i, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f17956e;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f17957h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f17958i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ArrayList f17959j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public HoneySpaceInfo f17960k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public PreferenceDataSource f17961l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public PreferenceDataSource f17962m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public String f17963n;

    @Inject
    public o(@ApplicationContext Context context, CoroutineScope coroutineScope) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "applicationScope");
        this.f17956e = context;
        this.f17957h = coroutineScope;
        this.f17958i = "LayoutGtsItemGroup";
        ArrayList arrayList = new ArrayList();
        this.f17959j = arrayList;
        arrayList.add(new m(this));
        arrayList.add(new e(this, 1));
        arrayList.add(new e(this, 5));
        arrayList.add(new e(this, 3));
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            arrayList.add(new e(this, 0));
            arrayList.add(new e(this, 4));
            arrayList.add(new e(this, 2));
        }
    }

    public final HoneySpaceInfo a() {
        HoneySpaceInfo honeySpaceInfo = this.f17960k;
        if (honeySpaceInfo != null) {
            return honeySpaceInfo;
        }
        gi.k.Z("spaceInfo");
        throw null;
    }

    public final PreferenceDataSource b() {
        PreferenceDataSource preferenceDataSource = this.f17961l;
        if (preferenceDataSource != null) {
            return preferenceDataSource;
        }
        gi.k.Z("settingsData");
        throw null;
    }

    public final void c() {
        Object obj;
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.generatedComponentManager;
        if (honeyGeneratedComponentManager == null) {
            return;
        }
        if (honeyGeneratedComponentManager == null) {
            gi.k.Z("generatedComponentManager");
            throw null;
        }
        this.f17960k = ((gl.q) ((a0) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(honeyGeneratedComponentManager, 0, 1, null), a0.class))).f12337a;
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager2 = this.generatedComponentManager;
        if (honeyGeneratedComponentManager2 == null) {
            gi.k.Z("generatedComponentManager");
            throw null;
        }
        this.f17961l = ((gl.q) ((l0) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(honeyGeneratedComponentManager2, 0, 1, null), l0.class))).f12349d;
        EntryPointAccessors entryPointAccessors = EntryPointAccessors.INSTANCE;
        Context applicationContext = this.f17956e.getApplicationContext();
        gi.k.l(applicationContext, "context.applicationContext");
        i0 i0VarL0 = ((t) ((q) EntryPointAccessors.fromApplication(applicationContext, q.class))).l0();
        HoneySpaceInfo honeySpaceInfo = this.f17960k;
        if (honeySpaceInfo == null) {
            gi.k.Z("spaceInfo");
            throw null;
        }
        if (gi.k.d(honeySpaceInfo.getName(), HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME)) {
            Provider provider = (Provider) i0VarL0.get(HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME);
            obj = provider != null ? (PreferenceDataSource) provider.get() : null;
            if (obj == null && (obj = this.f17960k) == null) {
                gi.k.Z("spaceInfo");
                throw null;
            }
        } else {
            Provider provider2 = (Provider) i0VarL0.get(HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME);
            obj = provider2 != null ? (PreferenceDataSource) provider2.get() : null;
            if (obj == null && (obj = this.f17960k) == null) {
                gi.k.Z("spaceInfo");
                throw null;
            }
        }
        this.f17962m = (PreferenceDataSource) obj;
    }

    @Override // com.honeyspace.sdk.gts.HoneySpaceGtsItemGroup
    public final List getGtsItemGroups() {
        c();
        Context context = this.f17956e;
        String string = context.getString(R.string.home_screen_layout);
        gi.k.l(string, "context.getString(R.string.home_screen_layout)");
        GtsItemSupplierGroupBuilder gtsItemSupplierGroupBuilder = new GtsItemSupplierGroupBuilder(string);
        ArrayList arrayList = this.f17959j;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (((HoneySpaceGtsItem) obj).isEnabled(context)) {
                arrayList2.add(obj);
            }
        }
        Iterator it = arrayList2.iterator();
        while (it.hasNext()) {
            gtsItemSupplierGroupBuilder.add(((HoneySpaceGtsItem) it.next()).getGtsItemSupplier(context));
        }
        return uh.a.O(gtsItemSupplierGroupBuilder.build());
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17958i;
    }

    @Override // com.honeyspace.sdk.gts.HoneySpaceGtsItemGroup
    public final void onSetGtsItemFinished() {
        this.f17963n = null;
        Iterator it = this.f17959j.iterator();
        boolean z2 = true;
        while (it.hasNext()) {
            if (((HoneySpaceGtsItem) it.next()).onSetGtsItemFinished()) {
                z2 = false;
            }
        }
        if (z2) {
            BuildersKt__Builders_commonKt.launch$default(this.f17957h, null, null, new n(this, null), 3, null);
        }
    }

    @Override // com.honeyspace.sdk.gts.HoneySpaceGtsItemGroup
    public final boolean setGtsItem(GtsItem gtsItem, GtsConfiguration gtsConfiguration, ResultCallback resultCallback) {
        gi.k.m(gtsItem, "gtsItem");
        gi.k.m(gtsConfiguration, "gtsConfiguration");
        gi.k.m(resultCallback, "resultCallback");
        c();
        HoneySpaceInfo honeySpaceInfo = this.f17960k;
        Object obj = null;
        if (honeySpaceInfo == null) {
            gi.k.Z("spaceInfo");
            throw null;
        }
        if (!honeySpaceInfo.isEasySpace()) {
            HoneySpaceInfo honeySpaceInfo2 = this.f17960k;
            if (honeySpaceInfo2 == null) {
                gi.k.Z("spaceInfo");
                throw null;
            }
            if (!honeySpaceInfo2.isDexSpace()) {
                for (Object obj2 : this.f17959j) {
                    if (gi.k.d(((HoneySpaceGtsItem) obj2).getKey(), gtsItem.getKey())) {
                        obj = obj2;
                        break;
                    }
                }
                HoneySpaceGtsItem honeySpaceGtsItem = (HoneySpaceGtsItem) obj;
                if (honeySpaceGtsItem != null) {
                    honeySpaceGtsItem.setGtsItem(this.f17956e, gtsItem, gtsConfiguration, resultCallback);
                    return true;
                }
                LogTagBuildersKt.info(this, "Not matched : " + gtsItem.getKey());
                return false;
            }
        }
        LogTagBuildersKt.info(this, "GTS not Supported in easy space or dex space");
        return false;
    }
}
