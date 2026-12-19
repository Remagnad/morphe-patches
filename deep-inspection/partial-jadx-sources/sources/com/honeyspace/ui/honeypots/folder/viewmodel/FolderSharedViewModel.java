package com.honeyspace.ui.honeypots.folder.viewmodel;

import android.content.ComponentName;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.drawable.Drawable;
import android.support.v4.media.e;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import cb.g;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.ModelFeature;
import dn.n;
import gi.k;
import hb.j0;
import hb.k0;
import hb.l0;
import hb.m0;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.sync.Mutex;
import kotlinx.coroutines.sync.MutexKt;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class FolderSharedViewModel extends ViewModel implements LogTag {
    public int A;
    public final HashMap B;
    public final Mutex C;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineDispatcher f6824e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySharedData f6825h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final GlobalSettingsDataSource f6826i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneySpaceInfo f6827j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final DeviceStatusSource f6828k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HoneySpaceInfo f6829l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f6830m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f6831n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f6832o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public HoneyState f6833p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public DisplayType f6834q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f6835r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f6836s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f6837t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f6838u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final LinkedHashMap f6839v;
    public final LinkedHashMap w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final LinkedHashMap f6840x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f6841y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f6842z;

    @Inject
    public FolderSharedViewModel(CoroutineDispatcher coroutineDispatcher, HoneySharedData honeySharedData, GlobalSettingsDataSource globalSettingsDataSource, HoneySpaceInfo honeySpaceInfo, DeviceStatusSource deviceStatusSource, HoneySpaceInfo honeySpaceInfo2, PreferenceDataSource preferenceDataSource) {
        Flow flowOnEach;
        k.m(coroutineDispatcher, "defaultDispatcher");
        k.m(honeySharedData, "honeySharedData");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(honeySpaceInfo, "honeySpaceInfo");
        k.m(deviceStatusSource, "deviceStatusSource");
        k.m(honeySpaceInfo2, "spaceInfo");
        k.m(preferenceDataSource, "preferenceSettings");
        this.f6824e = coroutineDispatcher;
        this.f6825h = honeySharedData;
        this.f6826i = globalSettingsDataSource;
        this.f6827j = honeySpaceInfo;
        this.f6828k = deviceStatusSource;
        this.f6829l = honeySpaceInfo2;
        this.f6830m = "FolderSharedViewModel";
        this.f6831n = -1;
        this.f6834q = deviceStatusSource.getCurrentDisplay();
        this.f6836s = -1;
        this.f6838u = -1;
        this.f6839v = new LinkedHashMap();
        this.w = new LinkedHashMap();
        this.f6840x = new LinkedHashMap();
        this.C = MutexKt.Mutex$default(false, 1, null);
        MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "UpdateWorkspaceIconSize");
        if (event != null && (flowOnEach = FlowKt.onEach(event, new l0(this, null))) != null) {
            FlowKt.launchIn(flowOnEach, ViewModelKt.getViewModelScope(this));
        }
        if (Rune.Companion.getSUPPORT_FOLDER_LOCK()) {
            this.B = new HashMap();
        }
        FlowKt.launchIn(FlowKt.onEach(preferenceDataSource.getHomeUp().getPopupFolder(), new k0(this, null)), ViewModelKt.getViewModelScope(this));
    }

    public final void a(int i6, String str, ArrayList arrayList) {
        StringBuilder sb2 = new StringBuilder();
        int i10 = 0;
        for (Object obj : arrayList) {
            int i11 = i10 + 1;
            if (i10 < 0) {
                a.k0();
                throw null;
            }
            ComponentName componentName = (ComponentName) obj;
            if (!k.d(componentName.getPackageName(), "") && !k.d(componentName.getClassName(), "")) {
                if (sb2.length() > 0) {
                    sb2.append(";");
                }
                sb2.append(componentName.getPackageName());
                sb2.append(",");
                sb2.append(componentName.getClassName());
                sb2.append("-");
                sb2.append(str);
            }
            i10 = i11;
        }
        HashMap map = this.B;
        if (map != null) {
        }
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(this.f6824e), null, null, new m0(this, null), 3, null);
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0069  */
    public final void b(int i6, List list) {
        boolean z2;
        k.m(list, "changedPackageList");
        LinkedHashMap linkedHashMap = this.f6839v;
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        for (Map.Entry entry : linkedHashMap.entrySet()) {
            boolean z3 = true;
            if (!((j0) entry.getValue()).f13103b.isEmpty()) {
                if (((j0) entry.getValue()).f13102a != i6) {
                    List list2 = ((j0) entry.getValue()).f13103b;
                    if (!(list2 instanceof Collection) || !list2.isEmpty()) {
                        Iterator it = list2.iterator();
                        while (true) {
                            if (it.hasNext()) {
                                if (list.contains((String) it.next())) {
                                    z2 = true;
                                    break;
                                }
                            } else {
                                z2 = false;
                                break;
                            }
                        }
                    } else {
                        z2 = false;
                        break;
                    }
                    if (!z2) {
                        z3 = false;
                    }
                } else {
                    z3 = false;
                }
            }
            if (z3) {
                linkedHashMap2.put(entry.getKey(), entry.getValue());
            }
        }
        ArrayList arrayList = new ArrayList(linkedHashMap2.size());
        Iterator it2 = linkedHashMap2.entrySet().iterator();
        while (it2.hasNext()) {
            arrayList.add(Integer.valueOf(((Number) ((Map.Entry) it2.next()).getKey()).intValue()));
        }
        Iterator it3 = arrayList.iterator();
        while (it3.hasNext()) {
            int iIntValue = ((Number) it3.next()).intValue();
            g(iIntValue);
            LogTagBuildersKt.info(this, "clearFolderIconCache id: " + iIntValue);
        }
    }

    public final void c() {
        this.f6831n = -1;
        this.f6832o = 0;
        this.f6833p = null;
        DisplayType currentDisplay = this.f6828k.getCurrentDisplay();
        this.f6834q = currentDisplay;
        this.f6835r = false;
        this.f6836s = -1;
        this.f6837t = false;
        LogTagBuildersKt.info(this, "clear info id: " + this.f6831n + " displayType: " + currentDisplay);
    }

    public final void d(Context context, int i6, boolean z2) {
        k.m(context, "context");
        HashMap map = this.B;
        if (map != null) {
        }
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(this.f6824e), null, null, new m0(this, null), 3, null);
        SharedPreferences sharedPreferences = context.getSharedPreferences("locked_folder_records", 0);
        String strF = f(z2);
        String string = sharedPreferences.getString(strF, "");
        if (string != null) {
            List<String> listD0 = n.D0(string, new String[]{","});
            StringBuilder sb2 = new StringBuilder("");
            for (String str : listD0) {
                if (!k.d(str, String.valueOf(i6))) {
                    sb2.append(str);
                    sb2.append(",");
                }
            }
            SharedPreferences.Editor editorEdit = sharedPreferences.edit();
            LogTagBuildersKt.info(this, "removeFolderLockPref update: " + ((Object) sb2) + "  removed: " + i6 + " " + strF);
            editorEdit.putString(strF, sb2.toString());
            editorEdit.apply();
        }
    }

    public final g e(Context context) {
        k.m(context, "context");
        if (this.f6829l.isDexSpace()) {
            return g.DEX;
        }
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel()) {
            return g.TABLET;
        }
        if (companion.isFoldModel()) {
            return context.getResources().getConfiguration().semDisplayDeviceType == 0 ? g.FOLD_MAIN : g.FOLD_COVER;
        }
        return g.PHONE;
    }

    public final String f(boolean z2) {
        if (this.f6827j.isHomeOnlySpace()) {
            return "home_only_locked_items";
        }
        return z2 ? "home_locked_items" : "menu_locked_items";
    }

    public final void g(int i6) {
        this.f6839v.remove(Integer.valueOf(i6));
        this.w.remove(Integer.valueOf(i6));
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6830m;
    }

    public final void h(int i6, int i10, List list, Drawable drawable, boolean z2) {
        k.m(drawable, "drawable");
        int size = list.size();
        StringBuilder sbS = e.s("setFolderIconCache id:", i6, " type:", i10, " size:");
        sbS.append(size);
        sbS.append(" nightMode:");
        sbS.append(z2);
        LogTagBuildersKt.info(this, sbS.toString());
        this.f6839v.put(Integer.valueOf(i6), new j0(i10, list, drawable, z2));
    }
}
