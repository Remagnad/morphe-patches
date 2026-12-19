package hj;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation.AppsEdgeRecyclerView;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import java.util.ArrayList;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import of.f1;

/* JADX INFO: loaded from: classes2.dex */
public final class t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ z f13807a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ c0 f13808b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ej.a f13809c;

    public t(z zVar, c0 c0Var, ej.a aVar) {
        this.f13807a = zVar;
        this.f13808b = c0Var;
        this.f13809c = aVar;
    }

    public final void a(int i6, int i10, AppsEdgeItem appsEdgeItem) {
        String strM = android.support.v4.media.e.m("onDropItem : ", i6, " -> ", i10);
        z zVar = this.f13807a;
        LogTagBuildersKt.info(zVar, strM);
        c0 c0Var = this.f13808b;
        if (appsEdgeItem == null) {
            if (i6 != i10) {
                c0Var.f13710t = true;
                AppsEdgeViewModel appsEdgeViewModel = zVar.f13824h;
                appsEdgeViewModel.getClass();
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel), appsEdgeViewModel.f7779s, null, new jj.r(appsEdgeViewModel, i6, i10, null), 2, null);
                return;
            }
            return;
        }
        if (22 <= zVar.f13824h.e()) {
            return;
        }
        c0Var.f13710t = true;
        appsEdgeItem.setPosition(i10);
        AppsEdgeViewModel appsEdgeViewModel2 = zVar.f13824h;
        appsEdgeViewModel2.getClass();
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel2), appsEdgeViewModel2.f7779s, null, new jj.o(appsEdgeViewModel2, appsEdgeItem, null), 2, null);
        z.b(zVar, appsEdgeItem);
    }

    public final void b(int i6, int i10) {
        String strM = android.support.v4.media.e.m("onMoveItem : ", i6, " -> ", i10);
        z zVar = this.f13807a;
        LogTagBuildersKt.info(zVar, strM);
        if (i6 == i10) {
            return;
        }
        zVar.f13836t.A = true;
        m0 m0Var = zVar.f13837u;
        if (m0Var == null) {
            gi.k.Z("favoriteAdapter");
            throw null;
        }
        LogTagBuildersKt.info(m0Var, "moveItem : " + i6 + " -> " + i10);
        List list = m0Var.f3493e.f3232f;
        gi.k.l(list, "currentList");
        ArrayList arrayListX0 = nm.m.X0(list);
        AppsEdgeItem appsEdgeItem = (AppsEdgeItem) arrayListX0.get(i6);
        if (i6 > i10) {
            arrayListX0.remove(i6);
            arrayListX0.add(i10, appsEdgeItem);
        } else if (i6 < i10) {
            arrayListX0.add(i10 + 1, appsEdgeItem);
            arrayListX0.remove(i6);
        }
        int i11 = 0;
        for (Object obj : arrayListX0) {
            int i12 = i11 + 1;
            if (i11 < 0) {
                uh.a.k0();
                throw null;
            }
            ((AppsEdgeItem) obj).setPosition(i11);
            i11 = i12;
        }
        m0Var.b(arrayListX0);
    }

    public final void c() {
        z zVar = this.f13807a;
        LogTagBuildersKt.info(zVar, "onRemoveDummyItem");
        AppsEdgeRecyclerView appsEdgeRecyclerView = this.f13809c.f9854m;
        gi.k.l(appsEdgeRecyclerView, "favoriteLayout");
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(appsEdgeRecyclerView), null, null, new s(zVar, null), 3, null);
    }

    public final void d(int i6, boolean z2) {
        String strL = android.support.v4.media.e.l("onRemoveItem : pos=", i6);
        z zVar = this.f13807a;
        LogTagBuildersKt.info(zVar, strL);
        zVar.f13836t.A = true;
        m0 m0Var = zVar.f13837u;
        if (m0Var == null) {
            gi.k.Z("favoriteAdapter");
            throw null;
        }
        LogTagBuildersKt.info(m0Var, "removeItem : pos=" + i6 + ", includeEmpty=" + z2);
        List list = m0Var.f3493e.f3232f;
        gi.k.l(list, "currentList");
        ArrayList arrayListX0 = nm.m.X0(list);
        arrayListX0.remove(i6);
        if (z2) {
            arrayListX0.removeIf(new bf.c(5, f1.C));
        }
        int i10 = 0;
        for (Object obj : arrayListX0) {
            int i11 = i10 + 1;
            if (i10 < 0) {
                uh.a.k0();
                throw null;
            }
            ((AppsEdgeItem) obj).setPosition(i10);
            i10 = i11;
        }
        m0Var.b(arrayListX0);
    }

    public final void e(int i6, int i10, AppsEdgeItem appsEdgeItem) {
        IconItem item;
        StringBuilder sbS = android.support.v4.media.e.s("onUpdateFolder : ", i6, " -> ", i10, " item=");
        sbS.append(appsEdgeItem);
        String string = sbS.toString();
        z zVar = this.f13807a;
        LogTagBuildersKt.info(zVar, string);
        AppsEdgeViewModel appsEdgeViewModel = zVar.f13824h;
        int i11 = 0;
        boolean z2 = !appsEdgeViewModel.r(appsEdgeViewModel.e()) && appsEdgeViewModel.r(appsEdgeViewModel.e() - 1);
        zVar.f13836t.A = !z2;
        m0 m0Var = zVar.f13837u;
        if (m0Var == null) {
            gi.k.Z("favoriteAdapter");
            throw null;
        }
        StringBuilder sbS2 = android.support.v4.media.e.s("addItemToFolder : ", i6, " -> ", i10, " item=");
        sbS2.append(appsEdgeItem);
        LogTagBuildersKt.info(m0Var, sbS2.toString());
        List list = m0Var.f3493e.f3232f;
        gi.k.l(list, "currentList");
        ArrayList arrayListX0 = nm.m.X0(list);
        if (appsEdgeItem == null || (item = appsEdgeItem.getItem()) == null) {
            item = ((AppsEdgeItem) arrayListX0.get(i6)).getItem();
        }
        IconItem item2 = ((AppsEdgeItem) arrayListX0.get(i10)).getItem();
        FolderItem folderItem = item2 instanceof FolderItem ? (FolderItem) item2 : null;
        if (folderItem != null) {
            folderItem.getChildren().put(item, Integer.valueOf(folderItem.getChildren().size()));
        }
        if (i6 != -1) {
            arrayListX0.remove(i6);
        }
        for (Object obj : arrayListX0) {
            int i12 = i11 + 1;
            if (i11 < 0) {
                uh.a.k0();
                throw null;
            }
            ((AppsEdgeItem) obj).setPosition(i11);
            i11 = i12;
        }
        m0Var.b(arrayListX0);
        if (appsEdgeItem != null) {
            z.b(zVar, appsEdgeItem);
        }
        if (zVar.f13826j || !z2) {
            return;
        }
        z.e(zVar, true);
    }
}
