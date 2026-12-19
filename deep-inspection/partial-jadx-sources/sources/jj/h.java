package jj;

import android.content.ComponentName;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15667e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15668h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ h(AppsEdgeViewModel appsEdgeViewModel, int i6) {
        super(1);
        this.f15667e = i6;
        this.f15668h = appsEdgeViewModel;
    }

    public final void a(AppsEdgeItem appsEdgeItem) {
        ComponentKey component;
        ComponentKey component2;
        int i6 = this.f15667e;
        AppsEdgeViewModel appsEdgeViewModel = this.f15668h;
        switch (i6) {
            case 1:
                gi.k.m(appsEdgeItem, ParserConstants.TAG_ITEM);
                HashMap map = pi.i.f20387a;
                IconItem item = appsEdgeItem.getItem();
                AppItem appItem = item instanceof AppItem ? (AppItem) item : null;
                if (pi.i.c((appItem == null || (component2 = appItem.getComponent()) == null) ? null : component2.getPackageName())) {
                    IconItem item2 = appsEdgeItem.getItem();
                    AppItem appItem2 = item2 instanceof AppItem ? (AppItem) item2 : null;
                    if (appItem2 != null) {
                        Set<Map.Entry> setEntrySet = pi.i.f20387a.entrySet();
                        gi.k.l(setEntrySet, "sComponentMapWithoutCategoryLauncher.entries");
                        for (Map.Entry entry : setEntrySet) {
                            if (gi.k.d(((ComponentName) entry.getKey()).getPackageName(), appItem2.getComponent().getPackageName()) && !gi.k.d(((ComponentName) entry.getKey()).getClassName(), appItem2.getComponent().getClassName())) {
                                Object key = entry.getKey();
                                gi.k.l(key, "it.key");
                                appItem2.setComponent(new ComponentKey((ComponentName) key, appItem2.getComponent().getUser(), appItem2.getComponent().getFirstInstallTime(), appItem2.getComponent().isSuspended()));
                            }
                        }
                    }
                }
                LogTagBuildersKt.info(appsEdgeViewModel, "packageChanged[updated]: " + appsEdgeItem);
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel), appsEdgeViewModel.f7779s, null, new i(appsEdgeViewModel, appsEdgeItem, null), 2, null);
                break;
            default:
                gi.k.m(appsEdgeItem, ParserConstants.TAG_ITEM);
                HashMap map2 = pi.i.f20387a;
                IconItem item3 = appsEdgeItem.getItem();
                AppItem appItem3 = item3 instanceof AppItem ? (AppItem) item3 : null;
                if (!pi.i.c((appItem3 == null || (component = appItem3.getComponent()) == null) ? null : component.getPackageName())) {
                    LogTagBuildersKt.info(appsEdgeViewModel, "packageChanged[removed]: " + appsEdgeItem);
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel), appsEdgeViewModel.f7779s, null, new j(appsEdgeViewModel, appsEdgeItem, null), 2, null);
                }
                break;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f15667e) {
            case 0:
                List list = (List) obj;
                gi.k.m(list, "removed");
                String strConcat = "packageRemoved : ".concat(nm.m.M0(list, ",", null, null, null, 62));
                AppsEdgeViewModel appsEdgeViewModel = this.f15668h;
                LogTagBuildersKt.info(appsEdgeViewModel, strConcat);
                if (!list.isEmpty()) {
                    Iterator it = list.iterator();
                    while (it.hasNext()) {
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel), appsEdgeViewModel.f7779s, null, new g(appsEdgeViewModel, (AppsEdgeItem) it.next(), null), 2, null);
                    }
                }
                break;
            case 1:
                a((AppsEdgeItem) obj);
                break;
            default:
                a((AppsEdgeItem) obj);
                break;
        }
        return nVar;
    }
}
