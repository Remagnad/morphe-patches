package lj;

import android.content.Context;
import cn.n;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.ItemFactory;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class m implements a, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f17178e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AppItemCreator f17179h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneySpacePackageSource f17180i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final w f17181j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ItemFactory f17182k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final CoroutineDispatcher f17183l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final CoroutineDispatcher f17184m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final GlobalSettingsDataSource f17185n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f17186o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public List f17187p;

    @Inject
    public m(@ApplicationContext Context context, AppItemCreator appItemCreator, HoneySpacePackageSource honeySpacePackageSource, w wVar, ItemFactory itemFactory, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, GlobalSettingsDataSource globalSettingsDataSource) {
        gi.k.m(context, "context");
        gi.k.m(appItemCreator, "appItemCreator");
        gi.k.m(honeySpacePackageSource, "honeySpacePackageSource");
        gi.k.m(wVar, "dbHelper");
        gi.k.m(itemFactory, "itemFactory");
        gi.k.m(coroutineDispatcher, "defaultDispatcher");
        gi.k.m(coroutineDispatcher2, "ioDispatcher");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.f17178e = context;
        this.f17179h = appItemCreator;
        this.f17180i = honeySpacePackageSource;
        this.f17181j = wVar;
        this.f17182k = itemFactory;
        this.f17183l = coroutineDispatcher;
        this.f17184m = coroutineDispatcher2;
        this.f17185n = globalSettingsDataSource;
        this.f17186o = "AppsEdge.AvailableListRepositoryImpl";
        this.f17187p = new ArrayList();
    }

    public static final ArrayList a(m mVar) {
        ArrayList arrayListD = mVar.d();
        ArrayList arrayList = new ArrayList(n.u0(arrayListD, 10));
        Iterator it = arrayListD.iterator();
        while (it.hasNext()) {
            arrayList.add(((ComponentKey) it.next()).getPackageName());
        }
        HashMap map = pi.i.f20387a;
        for (ComponentKey componentKey : pi.i.a(mVar.f17178e, false)) {
            ListIterator listIterator = arrayListD.listIterator();
            while (listIterator.hasNext()) {
                ComponentKey componentKey2 = (ComponentKey) listIterator.next();
                HashMap map2 = pi.i.f20387a;
                if (pi.i.c(componentKey2.getPackageName())) {
                    listIterator.set(componentKey);
                }
            }
            if (!arrayList.contains(componentKey.getPackageName())) {
                arrayListD.add(componentKey);
            }
        }
        return arrayListD;
    }

    public static final ArrayList b(m mVar) {
        mVar.getClass();
        HashMap map = pi.i.f20387a;
        GlobalSettingsDataSource globalSettingsDataSource = mVar.f17185n;
        Context context = mVar.f17178e;
        ArrayList arrayListB = pi.i.b(context, globalSettingsDataSource);
        ArrayList arrayList = new ArrayList();
        for (ComponentKey componentKey : mVar.d()) {
            if (arrayListB.contains(componentKey)) {
                arrayList.add(componentKey);
            }
        }
        arrayList.addAll(pi.i.a(context, true));
        return arrayList;
    }

    public static final void c(m mVar, ArrayList arrayList, boolean z2) {
        mVar.getClass();
        if (arrayList.isEmpty()) {
            return;
        }
        synchronized (mVar.f17187p) {
            ArrayList arrayList2 = new ArrayList();
            for (AppsEdgeItem appsEdgeItem : mVar.f17187p) {
                IconItem item = appsEdgeItem.getItem();
                gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                if (arrayList.contains(((AppItem) item).getComponent())) {
                    IconItem item2 = appsEdgeItem.getItem();
                    gi.k.k(item2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                    LogTagBuildersKt.info(mVar, "update selected item " + ((AppItem) item2).getComponent());
                    arrayList2.add(appsEdgeItem.copy(z2));
                } else {
                    arrayList2.add(appsEdgeItem.copy(appsEdgeItem.isSelected()));
                }
            }
            mVar.f17187p = arrayList2;
        }
    }

    public final ArrayList d() {
        ArrayList arrayList = new ArrayList();
        HoneySpacePackageSource honeySpacePackageSource = this.f17180i;
        arrayList.addAll(nm.m.E0(honeySpacePackageSource.getActiveItems()));
        arrayList.addAll(nm.m.E0(honeySpacePackageSource.getHiddenItems()));
        return arrayList;
    }

    public final Object e(ArrayList arrayList, String str, Continuation continuation) {
        return BuildersKt.withContext(this.f17183l, new l(this, arrayList, str, null), continuation);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17186o;
    }
}
