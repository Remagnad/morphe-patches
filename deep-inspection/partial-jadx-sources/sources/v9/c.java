package v9;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import com.sec.android.app.launcher.R;
import d9.l1;
import gi.k;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class c extends k1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f24379e = new ArrayList();

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f24379e.size();
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        d dVar = (d) t2Var;
        k.m(dVar, "holder");
        dVar.q((u9.c) this.f24379e.get(i6));
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        k.m(viewGroup, "parent");
        Context context = viewGroup.getContext();
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        int i10 = l1.f8507l;
        l1 l1Var = (l1) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.tip_page_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
        k.l(l1Var, "inflate(\n               …      false\n            )");
        k.l(context, "context");
        return new d(l1Var, context);
    }
}
