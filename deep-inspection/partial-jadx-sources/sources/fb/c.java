package fb;

import android.view.View;
import cb.n;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.iconview.IconView;
import eb.b2;
import gi.k;
import hb.i0;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements e, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i0 f10947e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Supplier f10948h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Supplier f10949i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f10950j;

    public c(i0 i0Var, z4.a aVar, z4.a aVar2) {
        k.m(i0Var, "viewModel");
        this.f10947e = i0Var;
        this.f10948h = aVar;
        this.f10949i = aVar2;
        this.f10950j = "HomeAppOpenFolderClickAction";
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // fb.e
    public final void a(View view, n nVar) {
        Object next;
        MultiSelectPanel multiSelectPanel;
        k.m(view, "view");
        k.m(nVar, "iconItem");
        i0 i0Var = this.f10947e;
        if (i0Var.N0()) {
            LogTagBuildersKt.info(this, "onAppClick() skip open folder item click while dragging");
            return;
        }
        if (QuickOptionUtil.Companion.isShowQuickOption() && !i0Var.O0()) {
            LogTagBuildersKt.info(this, "onAppClick() skip open folder item click while showing quickoption");
            return;
        }
        MultiSelectMode multiSelectMode = (MultiSelectMode) i0Var.f13065e0.getValue();
        if (!(multiSelectMode != null && multiSelectMode.getVisibility())) {
            LogTagBuildersKt.info(this, "onAppClick() id: " + nVar.d().getId());
            i0Var.e1(nVar.e(), view, nVar.d());
            return;
        }
        LogTagBuildersKt.info(this, "onAppClick() skip open folder item click while multi select mode");
        IconView iconView = (IconView) view;
        iconView.toggleCheckBox();
        int id2 = nVar.d().getId();
        boolean zIsChecked = iconView.isChecked();
        Supplier supplier = this.f10948h;
        Object obj = supplier.get();
        k.l(obj, "appItemSupplier.get()");
        Iterator it = ((Iterable) obj).iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((n) next).d().getId() == id2));
        n nVar2 = (n) next;
        if (nVar2 == null || (multiSelectPanel = (MultiSelectPanel) this.f10949i.get()) == null) {
            return;
        }
        if (zIsChecked) {
            multiSelectPanel.addItem(nVar2.d());
        } else {
            multiSelectPanel.removeItem(nVar2.d());
        }
        multiSelectPanel.allOpenFolderItemSelected(multiSelectPanel.getSelectedItemCount() == ((ArrayList) supplier.get()).size());
    }

    @Override // fb.e
    public final void c(View view, n nVar, la.f fVar) {
        k.m(view, "view");
        k.m(nVar, "iconItem");
    }

    @Override // fb.e
    public final void d(View view, n nVar, b2 b2Var) {
        k.m(view, "view");
        k.m(nVar, "iconItem");
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f10950j;
    }
}
