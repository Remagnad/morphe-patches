package com.honeyspace.ui.honeypots.widgetlist.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AddWidgetMode;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;
import ef.i;
import ff.d;
import gf.f;
import gf.m;
import gf.n;
import gi.k;
import java.util.ArrayList;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class ListExpandContainer extends LinearLayout implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7402e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public i f7403h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ListExpandContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7402e = "ListExpandContainer";
    }

    public static final ListExpandCellContainer a(ListExpandContainer listExpandContainer, int i6) {
        i iVar = listExpandContainer.f7403h;
        if (iVar == null) {
            k.Z("listExpandBinding");
            throw null;
        }
        LinearLayout linearLayout = iVar.f9769e;
        if (linearLayout.getChildAt(i6) != null) {
            View childAt = linearLayout.getChildAt(i6);
            k.k(childAt, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandCellContainer");
            return (ListExpandCellContainer) childAt;
        }
        View viewInflate = LayoutInflater.from(linearLayout.getContext()).inflate(R.layout.list_expand_cell_container, (ViewGroup) null, false);
        k.k(viewInflate, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandCellContainer");
        ListExpandCellContainer listExpandCellContainer = (ListExpandCellContainer) viewInflate;
        linearLayout.addView(listExpandCellContainer);
        return listExpandCellContainer;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:28:0x0044  */
    /* JADX WARN: Code duplicated, block: B:31:0x0048  */
    public final int getRow() {
        boolean z2;
        boolean z3;
        i iVar = this.f7403h;
        if (iVar == null) {
            k.Z("listExpandBinding");
            throw null;
        }
        LinearLayout linearLayout = iVar.f9769e;
        int childCount = linearLayout.getChildCount() - 1;
        if (childCount <= 0) {
            childCount = 0;
        }
        View childAt = linearLayout.getChildAt(childCount);
        if (childAt != null && ((ListExpandCellContainer) childAt).getRowCount() < 3) {
            i iVar2 = this.f7403h;
            if (iVar2 == null) {
                k.Z("listExpandBinding");
                throw null;
            }
            WidgetListViewModel widgetListViewModel = iVar2.f9771i;
            if (widgetListViewModel != null) {
                if (widgetListViewModel.f7435p) {
                    d dVar = widgetListViewModel.F;
                    if (!((dVar == null || dVar.f11222h) ? false : true) || (widgetListViewModel.f7433n instanceof AddWidgetMode)) {
                        z3 = false;
                    } else {
                        z3 = true;
                    }
                } else {
                    z3 = false;
                }
                z2 = z3 ? false : true;
            }
            if (z2) {
                return childCount;
            }
        }
        i iVar3 = this.f7403h;
        if (iVar3 != null) {
            return iVar3.f9769e.getChildCount();
        }
        k.Z("listExpandBinding");
        throw null;
    }

    public final void c(ArrayList arrayList, i iVar, f fVar, int i6, a aVar) {
        k.m(arrayList, "widgetListData");
        k.m(fVar, "bindingPool");
        k.m(aVar, "addButtonSupplier");
        iVar.f9769e.removeAllViews();
        this.f7403h = iVar;
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new m(iVar, ((WidgetListData) arrayList.get(i6)).getShortcutData(), this, fVar, aVar, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new n(iVar, ((WidgetListData) arrayList.get(i6)).getWidgetData(), this, fVar, aVar, null), 3, null);
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7402e;
    }
}
