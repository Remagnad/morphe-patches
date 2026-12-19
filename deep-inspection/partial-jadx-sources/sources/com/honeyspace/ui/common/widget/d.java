package com.honeyspace.ui.common.widget;

import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import gi.k;
import java.util.function.Predicate;
import ld.j;
import md.h;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class d implements Predicate {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6582a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ um.c f6583b;

    public /* synthetic */ d(int i6, um.c cVar) {
        this.f6582a = i6;
        this.f6583b = cVar;
    }

    @Override // java.util.function.Predicate
    public final boolean test(Object obj) {
        int i6 = this.f6582a;
        um.c cVar = this.f6583b;
        switch (i6) {
            case 0:
                return WidgetProviderUtils.removeNonFilteredWidget$lambda$5$lambda$3(cVar, obj);
            case 1:
                return WidgetProviderUtils.removeNonFilteredWidget$lambda$5$lambda$4(cVar, obj);
            case 2:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 3:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 4:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 5:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 6:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 7:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 8:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 9:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 10:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 11:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 12:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 13:
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 14:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 15:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 16:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 17:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 18:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 19:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 20:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 21:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 22:
                SettingsKey settingsKey = j.f16866s;
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 23:
                int i10 = md.k.f17790s;
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 24:
                int i11 = h.f17779c;
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 25:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 26:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 27:
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 28:
                SettingsKey settingsKey2 = TaskListViewModel.A0;
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            default:
                SettingsKey settingsKey3 = TaskListViewModel.A0;
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
        }
    }
}
