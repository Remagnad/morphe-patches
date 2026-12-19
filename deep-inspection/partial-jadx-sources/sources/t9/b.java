package t9;

import android.view.LayoutInflater;
import android.view.ViewGroup;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import com.sec.android.app.launcher.R;
import d9.j1;
import d9.o;
import d9.q;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class b extends k1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f22902e = "CardAdapter";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public CoroutineScope f22903h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final List f22904i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f22905j;

    public b() {
        List listSynchronizedList = Collections.synchronizedList(new ArrayList());
        gi.k.l(listSynchronizedList, "synchronizedList(mutableListOf())");
        this.f22904i = listSynchronizedList;
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f22904i.size();
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemViewType(int i6) {
        return ((a) this.f22904i.get(i6)).f22889m;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        d dVar = (d) t2Var;
        gi.k.m(dVar, "holder");
        dVar.f22907e = this.f22905j;
        dVar.r((a) this.f22904i.get(i6), this.f22903h);
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(viewGroup.getContext());
        if (i6 == 2) {
            int i10 = j1.f8478i;
            j1 j1Var = (j1) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.tip_card_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
            gi.k.l(j1Var, "inflate(\n               …  false\n                )");
            return new n(j1Var);
        }
        if (i6 == 3) {
            int i11 = q.f8555h;
            q qVar = (q) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.card_see_more, viewGroup, false, DataBindingUtil.getDefaultComponent());
            gi.k.l(qVar, "inflate(\n               …  false\n                )");
            return new m(qVar);
        }
        if (i6 == 4) {
            int i12 = o.f8536e;
            o oVar = (o) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.card_progress, viewGroup, false, DataBindingUtil.getDefaultComponent());
            gi.k.l(oVar, "inflate(\n               …  false\n                )");
            return new e(oVar);
        }
        if (i6 == 5) {
            int i13 = d9.m.f8513k;
            d9.m mVar = (d9.m) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.card_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
            gi.k.l(mVar, "inflate(\n               …  false\n                )");
            return new g(mVar);
        }
        if (i6 == 6) {
            int i14 = d9.g.f8450e;
            d9.g gVar = (d9.g) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.card_dummy, viewGroup, false, DataBindingUtil.getDefaultComponent());
            gi.k.l(gVar, "inflate(\n               …  false\n                )");
            return new e(gVar);
        }
        int i15 = d9.m.f8513k;
        d9.m mVar2 = (d9.m) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.card_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
        gi.k.l(mVar2, "inflate(\n               …  false\n                )");
        return new l(mVar2);
    }
}
