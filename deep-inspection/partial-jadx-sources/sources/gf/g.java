package gf;

import android.text.TextPaint;
import android.view.View;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.databinding.DataBindingUtil;
import androidx.recyclerview.widget.k1;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListHeaderContainer;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListHeaderLabelContainer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ef.q f12153e;

    /* JADX WARN: Illegal instructions before constructor call */
    public g(ef.q qVar) {
        View root = qVar.getRoot();
        gi.k.l(root, "binding.root");
        super(root);
        this.f12153e = qVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // gf.b
    public final void q(k1 k1Var, ArrayList arrayList, f fVar, int i6) {
        WidgetListViewModel widgetListViewModel;
        int i10;
        gi.k.m(k1Var, "adapter");
        gi.k.m(arrayList, "widgetListData");
        gi.k.m(fVar, "bindingPool");
        WidgetListData widgetListData = (WidgetListData) arrayList.get(i6);
        ef.q qVar = this.f12153e;
        qVar.c(widgetListData);
        ListHeaderContainer listHeaderContainer = qVar.f9805h;
        listHeaderContainer.getClass();
        Object parent = listHeaderContainer.getParent();
        gi.k.k(parent, "null cannot be cast to non-null type android.view.View");
        ef.q qVar2 = (ef.q) DataBindingUtil.getBinding((View) parent);
        if (qVar2 == null || (widgetListViewModel = qVar2.f9812o) == null) {
            return;
        }
        if (widgetListViewModel.f7435p) {
            boolean zD = gi.k.d(arrayList.get(i6), nm.m.H0(arrayList));
            ef.a0 a0Var = qVar2.f9809l;
            if (zD || widgetListViewModel.H == i6) {
                a0Var.c((WidgetListData) arrayList.get(i6));
            } else {
                a0Var.c(null);
            }
        }
        WidgetListViewModel widgetListViewModel2 = qVar2.f9812o;
        if (widgetListViewModel2 != null) {
            boolean z2 = widgetListViewModel2.f7435p;
            View view = qVar2.f9806i;
            if (z2 || (i10 = i6 + 1) == arrayList.size()) {
                view.setVisibility(8);
            } else {
                qVar2.f9810m.c((WidgetListData) arrayList.get(i10));
                view.setVisibility(((WidgetListData) arrayList.get(i10)).getType() != 4 ? 0 : 8);
            }
        }
        ef.w wVar = qVar2.f9808k;
        ListHeaderLabelContainer listHeaderLabelContainer = wVar.f9824h;
        String str = (String) widgetListViewModel.f7443y.getValue();
        listHeaderLabelContainer.getClass();
        if (str != null) {
            int type = ((WidgetListData) arrayList.get(i6)).getType();
            AppCompatTextView appCompatTextView = wVar.f9823e;
            if (type == 1) {
                TextPaint paint = appCompatTextView.getPaint();
                gi.k.l(paint, "binding.headerLabel.paint");
                appCompatTextView.setText(listHeaderLabelContainer.a(paint, ((WidgetListData) arrayList.get(i6)).getLabel().toString(), str, false));
            } else if (type == 2 || type == 3) {
                TextPaint paint2 = appCompatTextView.getPaint();
                gi.k.l(paint2, "binding.headerLabel.paint");
                wVar.f9825i.setText(listHeaderLabelContainer.a(paint2, ((WidgetListData) arrayList.get(i6)).getSubLabel(), str, true));
            } else if (type == 4 && ModelFeature.Companion.isTabletModel()) {
                TextPaint paint3 = appCompatTextView.getPaint();
                gi.k.l(paint3, "binding.headerLabel.paint");
                appCompatTextView.setText(listHeaderLabelContainer.a(paint3, ((WidgetListData) arrayList.get(i6)).getLabel().toString(), str, false));
            }
        }
    }
}
