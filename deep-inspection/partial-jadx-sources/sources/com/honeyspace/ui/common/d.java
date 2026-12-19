package com.honeyspace.ui.common;

import androidx.lifecycle.Observer;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import gi.k;
import ie.q1;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class d implements Observer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6507a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ um.c f6508b;

    public /* synthetic */ d(int i6, um.c cVar) {
        this.f6507a = i6;
        this.f6508b = cVar;
    }

    @Override // androidx.lifecycle.Observer
    public final void onChanged(Object obj) {
        int i6 = this.f6507a;
        um.c cVar = this.f6508b;
        switch (i6) {
            case 0:
                FastRecyclerView.observePageMoved$lambda$5(cVar, obj);
                break;
            case 1:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 2:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 3:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 4:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 5:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 6:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 7:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 8:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 9:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 10:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 11:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 12:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 13:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 14:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 15:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 16:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 17:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 18:
                SettingsKey settingsKey = q1.F;
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 19:
                SettingsKey settingsKey2 = q1.F;
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 20:
                SettingsKey settingsKey3 = q1.F;
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 21:
                SettingsKey settingsKey4 = q1.F;
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 22:
                SettingsKey settingsKey5 = q1.F;
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 23:
                SettingsKey settingsKey6 = q1.F;
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 24:
                SettingsKey settingsKey7 = TaskListViewModel.A0;
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 25:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 26:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 27:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            case 28:
                int i10 = WorkspaceFastRecyclerView.f7525r;
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
            default:
                k.m(cVar, "$tmp0");
                cVar.invoke(obj);
                break;
        }
    }
}
