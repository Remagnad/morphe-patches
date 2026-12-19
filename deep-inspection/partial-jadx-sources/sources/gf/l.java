package gf;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.view.ViewGroup;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.AddWidgetMode;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.ui.common.widget.ShortcutData;
import com.honeyspace.ui.common.widget.WidgetData;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandCell;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandCellContainer;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandCellPreview;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandContainer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class l implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12159e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f12160h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f12161i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f12162j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Object f12163k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Object f12164l;

    public /* synthetic */ l(Object obj, List list, Object obj2, Object obj3, Object obj4, int i6) {
        this.f12159e = i6;
        this.f12162j = obj;
        this.f12160h = list;
        this.f12161i = obj2;
        this.f12163k = obj3;
        this.f12164l = obj4;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0044  */
    /* JADX WARN: Code duplicated, block: B:22:0x0049  */
    public final Object a(mm.f fVar, Continuation continuation) {
        boolean z2;
        int childCount;
        boolean z3;
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f12159e;
        Object obj = this.f12164l;
        Object obj2 = this.f12163k;
        Object obj3 = this.f12161i;
        List list = this.f12160h;
        boolean z9 = false;
        Object obj4 = this.f12162j;
        switch (i6) {
            case 0:
                int iIntValue = ((Number) fVar.f17966e).intValue();
                Drawable drawable = (Drawable) fVar.f17967h;
                ef.i iVar = (ef.i) obj4;
                WidgetListViewModel widgetListViewModel = iVar.f9771i;
                if (widgetListViewModel == null) {
                    z2 = false;
                } else {
                    if (widgetListViewModel.f7435p) {
                        ff.d dVar = widgetListViewModel.F;
                        if (!((dVar == null || dVar.f11222h) ? false : true) || (widgetListViewModel.f7433n instanceof AddWidgetMode)) {
                            z3 = false;
                        } else {
                            z3 = true;
                        }
                    } else {
                        z3 = false;
                    }
                    if (z3) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                }
                if (z2) {
                    childCount = iVar.f9769e.getChildCount();
                } else {
                    childCount = iIntValue / 3;
                    z9 = true;
                }
                ArrayList arrayList = (ArrayList) list;
                ((ShortcutData) arrayList.get(iIntValue)).setDrawable(drawable);
                ListExpandContainer listExpandContainer = (ListExpandContainer) obj3;
                ListExpandCellContainer listExpandCellContainerA = ListExpandContainer.a(listExpandContainer, childCount);
                f fVar2 = (f) obj2;
                um.a aVar = (um.a) obj;
                LogTagBuildersKt.info(listExpandContainer, "bindShortcut " + ((ShortcutData) arrayList.get(iIntValue)).getActivityInfo());
                listExpandCellContainerA.setWeightSum(z9 ? (iIntValue % 3) + 1 : 1.0f);
                Object obj5 = arrayList.get(iIntValue);
                gi.k.l(obj5, "shortcutData[index]");
                listExpandCellContainerA.a((ShortcutData) obj5, fVar2, aVar, iVar.f9771i, iVar.f9770h);
                return nVar;
            default:
                int iIntValue2 = ((Number) fVar.f17966e).intValue();
                ArrayList arrayList2 = (ArrayList) list;
                int row = tm.a.u(((WidgetData) arrayList2.get(iIntValue2)).getSpan().charAt(0)) < 2 ? ((ListExpandContainer) obj3).getRow() : ((ef.i) obj4).f9769e.getChildCount();
                ((WidgetData) arrayList2.get(iIntValue2)).setDrawable((Drawable) fVar.f17967h);
                ListExpandContainer listExpandContainer2 = (ListExpandContainer) obj3;
                ListExpandCellContainer listExpandCellContainerA2 = ListExpandContainer.a(listExpandContainer2, row);
                f fVar3 = (f) obj2;
                um.a aVar2 = (um.a) obj;
                ef.i iVar2 = (ef.i) obj4;
                LogTagBuildersKt.info(listExpandContainer2, "bindWidget " + ((WidgetData) arrayList2.get(iIntValue2)).getProviderInfo());
                if (listExpandCellContainerA2.getWeightSum() > 0.0f) {
                    listExpandCellContainerA2.setWeightSum(listExpandCellContainerA2.getWeightSum() + 1);
                }
                Object obj6 = arrayList2.get(iIntValue2);
                gi.k.l(obj6, "widgetData[index]");
                WidgetData widgetData = (WidgetData) obj6;
                WidgetListViewModel widgetListViewModel2 = iVar2.f9771i;
                WidgetExpandViewModel widgetExpandViewModel = iVar2.f9770h;
                gi.k.m(fVar3, "bindingPool");
                gi.k.m(aVar2, "addButtonSupplier");
                listExpandCellContainerA2.f7392e = tm.a.u(widgetData.getSpan().charAt(0)) + listExpandCellContainerA2.f7392e;
                ef.k kVarB = listExpandCellContainerA2.b(fVar3);
                kVarB.f(widgetListViewModel2);
                kVarB.e(widgetExpandViewModel);
                kVarB.d(widgetData);
                ListExpandCell listExpandCell = kVarB.f9783e;
                listExpandCell.setAddButtonSupplier(aVar2);
                listExpandCell.a(widgetData, false);
                if (widgetData.getDrawable() == null) {
                    ListExpandCellPreview listExpandCellPreview = listExpandCell.f7388e;
                    if (listExpandCellPreview == null) {
                        gi.k.Z(BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_PREVIEW);
                        throw null;
                    }
                    if (listExpandCellPreview.f7394h == null) {
                        Context context = listExpandCellPreview.getContext();
                        gi.k.l(context, "context");
                        listExpandCellPreview.f7394h = new j(context);
                    }
                    j jVar = listExpandCellPreview.f7394h;
                    if (jVar != null) {
                        widgetData.getProviderInfo().initialLayout = widgetData.getProviderInfo().previewLayout;
                        jVar.setAppWidget(-1, widgetData.getProviderInfo());
                        jVar.updateAppWidget(null);
                        jVar.setClipToPadding(false);
                        jVar.setClipChildren(false);
                        listExpandCellPreview.addView(jVar);
                        if (widgetExpandViewModel != null) {
                            listExpandCellPreview.b(jVar, widgetExpandViewModel);
                        }
                    }
                }
                return nVar;
        }
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        int i6 = this.f12159e;
        mm.n nVar = mm.n.f17980a;
        switch (i6) {
            case 0:
                a((mm.f) obj, continuation);
                break;
            case 1:
                a((mm.f) obj, continuation);
                break;
            default:
                boolean zBooleanValue = ((Boolean) obj).booleanValue();
                xf.p pVar = (xf.p) this.f12162j;
                StringBuilder sb2 = new StringBuilder("composed drawn = ");
                sb2.append(zBooleanValue);
                sb2.append(" postLoadingScreen=");
                List<ItemGroupData> list = this.f12160h;
                sb2.append(list);
                LogTagBuildersKt.info(pVar, sb2.toString());
                if (zBooleanValue) {
                    String str = (String) this.f12163k;
                    ViewGroup viewGroup = (ViewGroup) this.f12164l;
                    for (ItemGroupData itemGroupData : list) {
                        if (!gi.k.d(itemGroupData.getType(), str)) {
                            float f10 = xf.p.f25695n;
                            pVar.b(viewGroup, itemGroupData, null, false);
                        }
                    }
                    CoroutineScopeKt.cancel$default((CoroutineScope) this.f12161i, null, 1, null);
                }
                break;
        }
        return nVar;
    }

    public l(ArrayList arrayList, ListExpandContainer listExpandContainer, ef.i iVar, f fVar, um.a aVar) {
        this.f12159e = 1;
        this.f12160h = arrayList;
        this.f12161i = listExpandContainer;
        this.f12162j = iVar;
        this.f12163k = fVar;
        this.f12164l = aVar;
    }
}
