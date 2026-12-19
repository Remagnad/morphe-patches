package com.honeyspace.ui.honeypots.appspicker.viewmodel;

import androidx.lifecycle.ViewModel;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import gi.k;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import javax.inject.Inject;
import mm.f;
import nm.o;
import wa.d;

/* JADX INFO: loaded from: classes2.dex */
public final class AppsPickerViewModel extends ViewModel implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneyDataSource f6764e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySpacePackageSource f6765h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneySharedData f6766i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final OpenThemeDataSource f6767j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f6768k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public d f6769l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList f6770m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ArrayList f6771n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public List f6772o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f6773p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f6774q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final LinkedHashMap f6775r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f6776s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public String f6777t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f6778u;

    @Inject
    public AppsPickerViewModel(HoneyDataSource honeyDataSource, HoneySpacePackageSource honeySpacePackageSource, HoneySharedData honeySharedData, OpenThemeDataSource openThemeDataSource) {
        k.m(honeyDataSource, "honeyDataSource");
        k.m(honeySpacePackageSource, "honeySpacePackageSource");
        k.m(honeySharedData, "honeySharedData");
        k.m(openThemeDataSource, "openThemeDataSource");
        this.f6764e = honeyDataSource;
        this.f6765h = honeySpacePackageSource;
        this.f6766i = honeySharedData;
        this.f6767j = openThemeDataSource;
        this.f6768k = "AppPickerViewModel";
        HomeScreen.AppPicker appPicker = HomeScreen.AppPicker.INSTANCE;
        this.f6770m = new ArrayList();
        this.f6771n = new ArrayList();
        this.f6772o = o.f18313e;
        this.f6774q = 1;
        this.f6775r = new LinkedHashMap();
    }

    public final List a() {
        ArrayList arrayList = new ArrayList();
        ArrayList<ComponentKey> arrayList2 = this.f6770m;
        arrayList2.clear();
        arrayList2.addAll(this.f6765h.getHiddenItems(HiddenType.USER));
        for (ComponentKey componentKey : arrayList2) {
            arrayList.add(new f(componentKey.getComponentName().getPackageName(), Integer.valueOf(componentKey.getUserId())));
        }
        return arrayList;
    }

    public final boolean b() {
        WindowBounds windowBounds;
        d dVar = this.f6769l;
        return (dVar == null || (windowBounds = (WindowBounds) dVar.f24971b.getValue()) == null || !windowBounds.isLandscape()) ? false : true;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6768k;
    }
}
