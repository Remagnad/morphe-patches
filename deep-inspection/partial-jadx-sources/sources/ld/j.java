package ld;

import android.content.Context;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.util.GroupTask;
import gi.k;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.CopyOnWriteArraySet;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends f {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final SettingsKey f16866s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final SettingsKey f16867t;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f16868l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final CopyOnWriteArrayList f16869m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f16870n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f16871o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f16872p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f16873q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final mm.j f16874r;

    static {
        SettingsKey.Type type = SettingsKey.Type.SECURE;
        SettingsKey.Data data = SettingsKey.Data.INT;
        f16866s = new SettingsKey(type, "key_toggle_plugin", data, 0);
        f16867t = new SettingsKey(type, "key_layout_type", data, Integer.valueOf(ModelFeature.Companion.isTabletModel() ? 1 : 0));
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(Context context, CoroutineScope coroutineScope) {
        super(context);
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        this.f16868l = "FilteredItemProvider[VisibleTaskItems]";
        this.f16869m = new CopyOnWriteArrayList();
        boolean zIsTabletModel = ModelFeature.Companion.isTabletModel();
        this.f16872p = zIsTabletModel ? 1 : 0;
        this.f16873q = zIsTabletModel ? 1 : 0;
        mm.j jVarN = i4.e.n(context, 26);
        this.f16874r = jVarN;
        FlowKt.launchIn(FlowKt.onEach(((PreferenceDataSource) i4.e.n(context, 27).getValue()).getHomeUp().getEnabled(), new g(this, null)), coroutineScope);
        FlowKt.launchIn(FlowKt.onEach(((GlobalSettingsDataSource) jVarN.getValue()).get(f16866s), new h(this, null)), coroutineScope);
        FlowKt.launchIn(FlowKt.onEach(((GlobalSettingsDataSource) jVarN.getValue()).get(f16867t), new i(this, null)), coroutineScope);
    }

    public static final void e(j jVar, boolean z2) {
        LogTagBuildersKt.info(jVar, "taskChangerEnabled: " + z2 + ", homeUp: " + jVar.f16871o);
        Object value = ((GlobalSettingsDataSource) jVar.f16874r.getValue()).get(f16867t).getValue();
        k.k(value, "null cannot be cast to non-null type kotlin.Int");
        int iIntValue = ((Integer) value).intValue();
        if (!z2) {
            iIntValue = jVar.f16872p;
        }
        jVar.f16873q = iIntValue;
    }

    @Override // ld.f
    public final CopyOnWriteArraySet a() {
        int i6 = this.f16873q == 1 ? 2 : 1;
        int i10 = i6 * 3;
        if ((!this.f16857i && this.f16856h) && i6 == 1) {
            i10--;
        }
        CopyOnWriteArraySet copyOnWriteArraySet = this.f16859k;
        copyOnWriteArraySet.clear();
        int i11 = 0;
        for (GroupTask groupTask : new CopyOnWriteArrayList(this.f16869m)) {
            if (!(groupTask == null || groupTask.getTask1().topActivity == null)) {
                i11++;
                ComponentKey componentKeyB = b(groupTask.getTask1().topActivity);
                if (componentKeyB != null) {
                    copyOnWriteArraySet.add(componentKeyB);
                }
                if (groupTask.getTask2() != null) {
                    Task task2 = groupTask.getTask2();
                    k.j(task2);
                    ComponentKey componentKeyB2 = b(task2.topActivity);
                    if (componentKeyB2 != null) {
                        copyOnWriteArraySet.add(componentKeyB2);
                    }
                }
                if (groupTask.getTask3() != null) {
                    Task task3 = groupTask.getTask3();
                    k.j(task3);
                    ComponentKey componentKeyB3 = b(task3.topActivity);
                    if (componentKeyB3 != null) {
                        copyOnWriteArraySet.add(componentKeyB3);
                    }
                }
                if (i10 <= i11) {
                    break;
                }
            }
        }
        return copyOnWriteArraySet;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16868l;
    }
}
