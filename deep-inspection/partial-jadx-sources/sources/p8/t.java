package p8;

import android.content.Context;
import android.content.pm.LauncherApps;
import android.view.View;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.core.repository.f1;
import com.honeyspace.core.repository.h1;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.FolderIconSupplier;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import eb.d4;
import eb.r2;
import eb.w0;
import hc.v2;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import ka.y1;
import of.n2;
import pf.a1;

/* JADX INFO: loaded from: classes.dex */
public final class t extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19867e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f19868h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f19869i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f19870j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(w0 w0Var, Context context, eb.q0 q0Var) {
        super(0);
        this.f19867e = 7;
        this.f19869i = w0Var;
        this.f19868h = context;
        this.f19870j = q0Var;
    }

    /* JADX WARN: Code duplicated, block: B:75:0x0220  */
    /* JADX WARN: Type inference failed for: r0v39, types: [kotlin.jvm.internal.k, um.f] */
    public final void invoke() {
        String str;
        ?? r10;
        int i6 = this.f19867e;
        Object obj = this.f19870j;
        Object obj2 = this.f19869i;
        Object obj3 = this.f19868h;
        switch (i6) {
            case 1:
                LogTagBuildersKt.info((h1) obj3, "unregister callback");
                ((LauncherApps) obj2).unregisterCallback((f1) obj);
                return;
            case 2:
                v8.i iVar = (v8.i) obj3;
                ItemData itemData = (ItemData) obj;
                LogTagBuildersKt.infoToFile$default(iVar, iVar.f24291j, iVar.f24289h, "delete item : " + ((String) obj2) + " - " + itemData.flattenToShortString(), null, 8, null);
                w8.c0 c0VarS = iVar.f24288e.s();
                Object obj4 = c0VarS.f24809a;
                f3.d0 d0Var = (f3.d0) obj4;
                d0Var.b();
                d0Var.c();
                try {
                    ((f3.m) c0VarS.f24815g).j(itemData);
                    ((f3.d0) obj4).p();
                    return;
                } finally {
                    d0Var.l();
                }
            case 3:
                v8.i iVar2 = (v8.i) obj3;
                ItemGroupData itemGroupData = (ItemGroupData) obj;
                LogTagBuildersKt.infoToFile$default(iVar2, iVar2.f24291j, iVar2.f24289h, "delete item group : " + ((String) obj2) + " - " + itemGroupData, null, 8, null);
                w8.c0 c0VarS2 = iVar2.f24288e.s();
                Object obj5 = c0VarS2.f24809a;
                f3.d0 d0Var2 = (f3.d0) obj5;
                d0Var2.b();
                d0Var2.c();
                try {
                    ((f3.m) c0VarS2.f24816h).j(itemGroupData);
                    ((f3.d0) obj5).p();
                    return;
                } finally {
                    d0Var2.l();
                }
            case 4:
                v8.i iVar3 = (v8.i) obj3;
                LogTagBuildersKt.infoToFile$default(iVar3, iVar3.f24291j, iVar3.f24289h, android.support.v4.media.e.r("delete multiDisplayPosition : ", (String) obj2, "}"), null, 8, null);
                w8.c0 c0VarS3 = iVar3.f24288e.s();
                MultiDisplayPosition multiDisplayPosition = (MultiDisplayPosition) obj;
                Object obj6 = c0VarS3.f24809a;
                f3.d0 d0Var3 = (f3.d0) obj6;
                d0Var3.b();
                d0Var3.c();
                try {
                    ((f3.m) c0VarS3.f24817i).j(multiDisplayPosition);
                    ((f3.d0) obj6).p();
                    return;
                } finally {
                    d0Var3.l();
                }
            case 5:
                y1.f((y1) obj3, ((kotlin.jvm.internal.v) obj2).f16615e, ((kotlin.jvm.internal.v) obj).f16615e);
                return;
            case 6:
            default:
                AppsEdgeViewModel appsEdgeViewModel = (AppsEdgeViewModel) obj3;
                OverlayAppsHelper.show$default(OverlayAppsHelper.INSTANCE, appsEdgeViewModel.f7767e, (View) obj2, (int[]) obj, 1, 0, 16, null);
                SALoggingUtils sALoggingUtils = SALoggingUtils.INSTANCE;
                if (ModelFeature.Companion.isFoldModel()) {
                    boolean z2 = ki.c.f16551a;
                    if (ki.b.a()) {
                        str = "EG_201_S1";
                    } else {
                        str = "EG_201";
                    }
                } else {
                    str = "EG_201";
                }
                sALoggingUtils.sendEvent(str, (12 & 2) != 0 ? "" : "EG_2012", (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
                appsEdgeViewModel.V = a1.f20009j;
                return;
            case 7:
                LogTagBuildersKt.info((w0) obj2, "unregister component callbacks");
                ((Context) obj3).unregisterComponentCallbacks((eb.q0) obj);
                return;
            case 8:
                ((r2) obj3).e((View) obj2, (cb.n) obj);
                return;
            case 9:
                View view = (View) obj2;
                gi.k.l(view, "view");
                fc.i iVar4 = (fc.i) obj;
                ((hc.h0) obj3).m(view, iVar4.b(), iVar4.c());
                return;
            case 10:
                v2 v2Var = (v2) obj3;
                v2Var.f13525h.close();
                View view2 = (View) obj2;
                gi.k.l(view2, "view");
                v2Var.a(view2, (yc.g) obj);
                return;
            case 11:
                ic.o oVar = (ic.o) obj3;
                LogTagBuildersKt.info(oVar, "dropToExistFolder notifyFolderItemsChanged doOnEnd");
                Iterator it = ((List) obj2).iterator();
                while (it.hasNext()) {
                    ViewExtensionKt.removeFromParent((View) it.next());
                }
                IconView iconView = (IconView) obj;
                FolderIconView folderIconView = iconView instanceof FolderIconView ? (FolderIconView) iconView : null;
                if (folderIconView != null) {
                    folderIconView.doOnIconDropEnd();
                }
                HotseatCellLayout hotseatCellLayout = oVar.f14263h;
                int i10 = HotseatCellLayout.w;
                hotseatCellLayout.B(null);
                return;
            case 12:
                LogTagBuildersKt.info((WorkspaceCellLayout) obj3, "dropToExistFolder notifyFolderItemsChanged doOnEnd");
                Iterator it2 = ((List) obj2).iterator();
                while (it2.hasNext()) {
                    ViewExtensionKt.removeFromParent((View) it2.next());
                }
                IconView iconView2 = (IconView) obj;
                FolderIconView folderIconView2 = iconView2 instanceof FolderIconView ? (FolderIconView) iconView2 : null;
                if (folderIconView2 != null) {
                    folderIconView2.doOnIconDropEnd();
                    return;
                }
                return;
            case 13:
                lf.i0 i0Var = (lf.i0) obj2;
                CellLayout.removeItem$default((WorkspaceCellLayout) obj3, i0Var.d(), i0Var.e(), 0, 0, 12, null);
                n2 n2Var = (n2) obj;
                n2Var.A.remove(i0Var);
                Honey honeyG = n2Var.g(i0Var.getItem().getId());
                if (honeyG != null) {
                    HoneyPot.removeHoney$default(n2Var.f19196p, honeyG, false, 2, null);
                    return;
                }
                return;
            case 14:
                ni.a aVar = ((hj.m0) obj3).f13771o;
                if (aVar == null || (r10 = ((hj.h) aVar).f13734a) == 0) {
                    return;
                }
                r10.invoke((IconView) obj2, (AppsEdgeItem) obj, Boolean.TRUE);
                return;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ t(Object obj, Object obj2, int i6, Object obj3) {
        super(0);
        this.f19867e = i6;
        this.f19868h = obj;
        this.f19869i = obj2;
        this.f19870j = obj3;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f19867e;
        Object obj = this.f19870j;
        Object obj2 = this.f19869i;
        Object obj3 = this.f19868h;
        switch (i6) {
            case 0:
                w wVar = (w) obj2;
                return new j((Context) obj3, wVar.f19902i, new s(0, wVar), wVar.g(), wVar.f19889j, (HoneyGeneratedComponentManager) obj);
            case 1:
                invoke();
                return nVar;
            case 2:
                invoke();
                return nVar;
            case 3:
                invoke();
                return nVar;
            case 4:
                invoke();
                return nVar;
            case 5:
                invoke();
                return nVar;
            case 6:
                FolderIconView folderIconView = (FolderIconView) obj3;
                x0.h iconSupplier = folderIconView.getIconSupplier();
                gi.k.k(iconSupplier, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier");
                FolderIconSupplier folderIconSupplier = (FolderIconSupplier) iconSupplier;
                eb.o0 o0Var = (eb.o0) obj2;
                FolderItem folderItem = ((bb.g) obj).f3689h;
                Map<IconItem, Integer> children = folderItem != null ? folderItem.getChildren() : null;
                boolean rtlMode = folderIconView.getRtlMode();
                List listG = o0Var.n().G(children);
                ArrayList<cb.n> arrayList = new ArrayList();
                for (Object obj4 : listG) {
                    if (((cb.n) obj4).e() < FolderIconSupplier.Companion.getMaxCountInPreview()) {
                        arrayList.add(obj4);
                    }
                }
                ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
                for (cb.n nVar2 : arrayList) {
                    d4 d4Var = o0Var.f9504o;
                    if (d4Var != null) {
                        d4Var.a(o0Var.getContext(), nVar2, o0Var.n().S().getIconSize());
                        arrayList2.add(o0Var.i(nVar2, rtlMode));
                    } else {
                        gi.k.Z("previewIconApplier");
                        throw null;
                    }
                }
                return folderIconSupplier.createIconBitmap(arrayList2, o0Var.n().S().getIconSize(), folderIconView.getContext().getResources().getConfiguration().densityDpi);
            case 7:
                invoke();
                return nVar;
            case 8:
                invoke();
                return nVar;
            case 9:
                invoke();
                return nVar;
            case 10:
                invoke();
                return nVar;
            case 11:
                invoke();
                return nVar;
            case 12:
                invoke();
                return nVar;
            case 13:
                invoke();
                return nVar;
            case 14:
                invoke();
                return nVar;
            case 15:
                invoke();
                return nVar;
            default:
                jn.o0 o0Var2 = (jn.o0) obj3;
                gn.a aVar = (gn.a) obj2;
                o0Var2.getClass();
                gi.k.m(aVar, "deserializer");
                return t5.f.j((ln.a) o0Var2, aVar);
        }
    }
}
