package com.honeyspace.core.repository;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Process;
import android.os.UserHandle;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.GamePackageSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.samsung.android.gtscell.data.FieldName;
import com.samsung.android.knox.SemPersonaManager;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class r0 implements HoneySpacePackageSource, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f6087e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f6088h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final t f6089i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneyDataSource f6090j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final q1 f6091k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final GamePackageSource f6092l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final GlobalSettingsDataSource f6093m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f6094n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList f6095o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList f6096p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final Job f6097q;

    @Inject
    public r0(@ApplicationContext Context context, CoroutineScope coroutineScope, t tVar, HoneyDataSource honeyDataSource, q1 q1Var, GamePackageSource gamePackageSource, GlobalSettingsDataSource globalSettingsDataSource) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(tVar, "gameLauncherTracker");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(q1Var, "packageSource");
        gi.k.m(gamePackageSource, "gamePackageSource");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.f6087e = context;
        this.f6088h = coroutineScope;
        this.f6089i = tVar;
        this.f6090j = honeyDataSource;
        this.f6091k = q1Var;
        this.f6092l = gamePackageSource;
        this.f6093m = globalSettingsDataSource;
        this.f6094n = "HoneySpacePackageSourceImpl";
        this.f6095o = new ArrayList();
        this.f6096p = new ArrayList();
        FlowKt.launchIn(FlowKt.onEach(q1Var.f6076o, new l0(this, null)), coroutineScope);
        this.f6097q = BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new n0(this, null), 3, null);
    }

    public static final void a(r0 r0Var, ComponentKey componentKey) {
        synchronized (r0Var.f6095o) {
            if (r0Var.f6095o.contains(componentKey)) {
                LogTagBuildersKt.info(r0Var, "addActiveItem [Already Exist] : " + componentKey);
            } else {
                LogTagBuildersKt.info(r0Var, "addActiveItem [ADD] : " + componentKey);
                r0Var.f6095o.add(componentKey);
            }
        }
    }

    public static final boolean b(r0 r0Var, String str, UserHandle userHandle) {
        r0Var.getClass();
        boolean z2 = SemPersonaManager.isKnoxId(UserHandle.semGetMyUserId()) && !gi.k.d(Process.myUserHandle(), userHandle);
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        SettingsKey<Integer> ultra_power_saving_mode = globalSettingKeys.getULTRA_POWER_SAVING_MODE();
        GlobalSettingsDataSource globalSettingsDataSource = r0Var.f6093m;
        Integer num = (Integer) globalSettingsDataSource.get(ultra_power_saving_mode).getValue();
        boolean z3 = num != null && num.intValue() == 1;
        Integer num2 = (Integer) globalSettingsDataSource.get(globalSettingKeys.getEMERGENCY_MODE()).getValue();
        boolean z9 = num2 != null && num2.intValue() == 1;
        Integer num3 = (Integer) globalSettingsDataSource.get(globalSettingKeys.getMINIMAL_BATTERY_USE()).getValue();
        boolean z10 = num3 != null && num3.intValue() == 1;
        if (!z2 && !z3 && !z9 && !z10) {
            return false;
        }
        StringBuilder sb2 = new StringBuilder("isRestrictedToUpdatePackage:");
        sb2.append(str);
        sb2.append(", userHandle:");
        sb2.append(userHandle);
        sb2.append(", isValidStateInKnoxMode : ");
        i4.e.v(sb2, z2, ", isUpsModeEnabled = ", z3, ", isEmergencyEnabled = ");
        sb2.append(z9);
        sb2.append(", isMinimalBatteryEnabled = ");
        sb2.append(z10);
        LogTagBuildersKt.info(r0Var, sb2.toString());
        return true;
    }

    public static final void c(r0 r0Var, String str) {
        boolean z2;
        r0Var.getClass();
        if (gi.k.d(str, "com.samsung.android.game.gamehome")) {
            try {
                z2 = r0Var.f6087e.getPackageManager().getApplicationInfo(str, 0).enabled ? false : true;
            } catch (PackageManager.NameNotFoundException unused) {
            }
            if (z2) {
                r0Var.f6089i.f(true);
            }
        }
    }

    public final void d(String str, UserHandle userHandle) {
        synchronized (this.f6095o) {
            this.f6095o.removeIf(new u4.o0(3, new o0(str, userHandle, 0)));
        }
    }

    public final void e() {
        if (this.f6097q.isCompleted()) {
            return;
        }
        BuildersKt__BuildersKt.runBlocking$default(null, new q0(this, null), 1, null);
    }

    @Override // com.honeyspace.sdk.source.HoneySpacePackageSource
    public final List getActiveItems() {
        List listW0;
        e();
        synchronized (this.f6095o) {
            LogTagBuildersKt.info(this, "getActiveItems : " + this.f6095o.size());
            listW0 = nm.m.W0(this.f6095o);
        }
        return listW0;
    }

    @Override // com.honeyspace.sdk.source.HoneySpacePackageSource
    public final List getHiddenItems() {
        List listW0;
        e();
        synchronized (this.f6096p) {
            LogTagBuildersKt.info(this, "getHiddenItems : " + this.f6096p.size());
            listW0 = nm.m.W0(this.f6096p);
        }
        return listW0;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6094n;
    }

    @Override // com.honeyspace.sdk.source.HoneySpacePackageSource
    public final void reloadActiveItems() {
        e();
        synchronized (this.f6095o) {
            this.f6095o.clear();
            this.f6095o.addAll(this.f6091k.getActivityList());
            this.f6095o.removeIf(new u4.o0(2, new m0(this, 1)));
        }
    }

    @Override // com.honeyspace.sdk.source.HoneySpacePackageSource
    public final void reloadHiddenItems() {
        e();
        List<ItemData> hiddenAppList = this.f6090j.getHiddenAppList();
        ArrayList<ItemData> arrayList = new ArrayList();
        for (Object obj : hiddenAppList) {
            ItemData itemData = (ItemData) obj;
            boolean z2 = false;
            if (itemData.getHidden() != HiddenType.UNHIDDEN) {
                String component = itemData.getComponent();
                if (component != null && component.length() > 0) {
                    z2 = true;
                }
            }
            if (z2) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = new ArrayList();
        for (ItemData itemData2 : arrayList) {
            String component2 = itemData2.getComponent();
            ComponentKey componentKey = component2 != null ? new ComponentKey(component2, itemData2.getProfileId()) : null;
            if (componentKey != null) {
                arrayList2.add(componentKey);
            }
        }
        ArrayList arrayListX0 = nm.m.X0(nm.m.E0(arrayList2));
        synchronized (this.f6096p) {
            this.f6096p.clear();
            this.f6096p.addAll(arrayListX0);
        }
    }

    @Override // com.honeyspace.sdk.source.HoneySpacePackageSource
    public final void updateGameItems() {
        BuildersKt__Builders_commonKt.launch$default(this.f6088h, null, null, new p0(this, null), 3, null);
    }

    @Override // com.honeyspace.sdk.source.HoneySpacePackageSource
    public final void updateHiddenItem(ComponentKey componentKey) {
        gi.k.m(componentKey, ParserConstants.TAG_ITEM);
        synchronized (this.f6096p) {
            if (!this.f6096p.contains(componentKey)) {
                this.f6096p.add(componentKey);
            }
        }
        synchronized (this.f6095o) {
            this.f6095o.remove(componentKey);
        }
    }

    @Override // com.honeyspace.sdk.source.HoneySpacePackageSource
    public final void updateUnHiddenItem(List list) {
        gi.k.m(list, FieldName.ITEMS);
        synchronized (this.f6096p) {
            this.f6096p.removeAll(list);
        }
        synchronized (this.f6095o) {
            this.f6095o.addAll(list);
        }
    }

    @Override // com.honeyspace.sdk.source.HoneySpacePackageSource
    public final List getHiddenItems(HiddenType hiddenType) {
        gi.k.m(hiddenType, SALogging.Constants.Detail.KEY_TYPE);
        e();
        List<ItemData> hiddenAppList = this.f6090j.getHiddenAppList();
        ArrayList<ItemData> arrayList = new ArrayList();
        for (Object obj : hiddenAppList) {
            ItemData itemData = (ItemData) obj;
            boolean z2 = false;
            if (itemData.getHidden() == hiddenType) {
                String component = itemData.getComponent();
                if (component != null && component.length() > 0) {
                    z2 = true;
                }
            }
            if (z2) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        for (ItemData itemData2 : arrayList) {
            String component2 = itemData2.getComponent();
            gi.k.j(component2);
            arrayList2.add(new ComponentKey(component2, itemData2.getProfileId()));
        }
        return nm.m.E0(arrayList2);
    }
}
