package gf;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;
import ef.e0;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f12185e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final e0 f12186h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final f f12187i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Context f12188j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final mm.j f12189k;

    public p(ArrayList arrayList, e0 e0Var, f fVar, Context context) {
        gi.k.m(context, "context");
        this.f12185e = arrayList;
        this.f12186h = e0Var;
        this.f12187i = fVar;
        this.f12188j = context;
        this.f12189k = gi.k.G(new o(this, 1));
    }

    @Override // gf.h
    public final f a() {
        return this.f12187i;
    }

    @Override // gf.h
    public final ArrayList b() {
        return this.f12185e;
    }

    @Override // gf.h
    public final void c(WidgetListData widgetListData, WidgetListViewModel widgetListViewModel) {
        gi.k.m(widgetListViewModel, "viewModel");
        ArrayList arrayList = this.f12185e;
        int iK0 = nm.m.K0(arrayList, widgetListData);
        int i6 = iK0 + 1;
        widgetListViewModel.H = i6;
        Object obj = arrayList.get(iK0);
        gi.k.l(obj, "widgetListData[indexOfData]");
        WidgetListData widgetListDataCopy$default = WidgetListData.copy$default((WidgetListData) obj, null, null, null, null, null, 0, 63, null);
        widgetListDataCopy$default.setType(4);
        arrayList.add(i6, widgetListDataCopy$default);
        notifyItemInserted(widgetListViewModel.H);
    }

    public final void d(String str, boolean z2) {
        SALogging.insertEventLog$default((SALogging) this.f12189k.getValue(), this.f12188j, SALogging.Constants.Screen.WIDGET_LIST, z2 ? SALogging.Constants.Event.WIDGET_HEADER_OPEN : SALogging.Constants.Event.WIDGET_HEADER_CLOSE, 0L, str, null, 40, null);
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        e0 e0Var = this.f12186h;
        if (i6 == 4) {
            LayoutInflater layoutInflaterFrom = LayoutInflater.from(viewGroup.getContext());
            int i10 = ef.o.f9796k;
            ef.o oVar = (ef.o) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.list_expand_container, viewGroup, false, DataBindingUtil.getDefaultComponent());
            oVar.c(e0Var.f9740k);
            ((ef.p) oVar).f9799i = e0Var.f9741l;
            oVar.setLifecycleOwner(e0Var.getLifecycleOwner());
            return new c(oVar, new o(this, 0));
        }
        LayoutInflater layoutInflaterFrom2 = LayoutInflater.from(viewGroup.getContext());
        int i11 = ef.q.f9803p;
        ef.q qVar = (ef.q) ViewDataBinding.inflateInternal(layoutInflaterFrom2, R.layout.list_header_container, viewGroup, false, DataBindingUtil.getDefaultComponent());
        qVar.d(e0Var.f9740k);
        qVar.setLifecycleOwner(e0Var.getLifecycleOwner());
        qVar.getRoot().setOnClickListener(new v1.d(20, this, qVar));
        return new g(qVar);
    }
}
