package gf;

import android.view.LayoutInflater;
import android.view.ViewGroup;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.t2;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;
import ef.g0;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f12190e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final g0 f12191h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final f f12192i;

    public q(ArrayList arrayList, g0 g0Var, f fVar) {
        this.f12190e = arrayList;
        this.f12191h = g0Var;
        this.f12192i = fVar;
    }

    @Override // gf.h
    public final f a() {
        return this.f12192i;
    }

    @Override // gf.h
    public final ArrayList b() {
        return this.f12190e;
    }

    @Override // gf.h
    public final void c(WidgetListData widgetListData, WidgetListViewModel widgetListViewModel) {
        gi.k.m(widgetListViewModel, "viewModel");
        ArrayList arrayList = this.f12190e;
        int iIntValue = widgetListData != null ? Integer.valueOf(arrayList.indexOf(widgetListData)).intValue() : 0;
        widgetListViewModel.H = iIntValue;
        ((WidgetListData) arrayList.get(iIntValue)).setType(4);
        if (widgetListData != null) {
            widgetListViewModel.h(widgetListData);
        }
        notifyItemInserted(widgetListViewModel.H);
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(viewGroup.getContext());
        int i10 = ef.q.f9803p;
        ef.q qVar = (ef.q) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.list_header_container, viewGroup, false, DataBindingUtil.getDefaultComponent());
        g0 g0Var = this.f12191h;
        qVar.d(g0Var.f9761n);
        qVar.setLifecycleOwner(g0Var.getLifecycleOwner());
        qVar.getRoot().setOnClickListener(new v1.d(21, this, qVar));
        return new g(qVar);
    }
}
