package u9;

import android.content.Context;
import android.content.res.Configuration;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.AnimatableRecyclerView;
import com.sec.android.app.launcher.R;
import d9.a0;
import d9.b1;
import d9.c0;
import d9.d1;
import d9.e0;
import d9.g0;
import d9.l0;
import d9.n0;
import d9.n1;
import d9.p0;
import d9.p1;
import d9.r0;
import d9.t0;
import d9.v0;
import d9.y;
import java.util.ArrayList;
import java.util.List;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class d extends k1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f23732e = new ArrayList();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final qh.a f23733h = new qh.a();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public s9.b f23734i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public CoroutineScope f23735j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public AnimatableRecyclerView f23736k;

    public d(Context context) {
    }

    public final void a(List list, CoroutineScope coroutineScope, s9.b bVar, boolean z2) {
        AnimatableRecyclerView animatableRecyclerView;
        gi.k.m(list, "newItemList");
        this.f23735j = coroutineScope;
        ArrayList arrayList = this.f23732e;
        arrayList.clear();
        arrayList.addAll(list);
        this.f23734i = bVar;
        if (!z2 || (animatableRecyclerView = this.f23736k) == null) {
            notifyDataSetChanged();
        } else {
            animatableRecyclerView.post(new androidx.activity.b(22, animatableRecyclerView));
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f23732e.size();
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemViewType(int i6) {
        return ((c) this.f23732e.get(i6)).f23707a;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onAttachedToRecyclerView(RecyclerView recyclerView) {
        gi.k.m(recyclerView, "recyclerView");
        if (recyclerView instanceof AnimatableRecyclerView) {
            this.f23736k = (AnimatableRecyclerView) recyclerView;
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        h hVar = (h) t2Var;
        gi.k.m(hVar, "holder");
        s9.b bVar = this.f23734i;
        if (bVar != null) {
            hVar.x(bVar);
        }
        CoroutineScope coroutineScope = this.f23735j;
        if (coroutineScope != null) {
            hVar.t((c) this.f23732e.get(i6), coroutineScope);
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        this.f23733h.getClass();
        Context context = viewGroup.getContext();
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        switch (i6) {
            case 1:
                Configuration configuration = context.getResources().getConfiguration();
                mm.j jVar = f9.o.f10662a;
                gi.k.l(configuration, "configuration");
                if (f9.o.b(configuration) && configuration.orientation == 2) {
                    int i10 = d9.c.f8415k;
                    d9.c cVar = (d9.c) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.apps_card_item_land_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                    gi.k.l(cVar, "inflate(\n               …                        )");
                    return new a(cVar);
                }
                int i11 = d9.e.f8436k;
                d9.e eVar = (d9.e) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.apps_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(eVar, "inflate(\n               …                        )");
                return new a(eVar);
            case 2:
                int i12 = d1.f8432j;
                d1 d1Var = (d1) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.subheader_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(d1Var, "inflate(\n               …lse\n                    )");
                return new a(d1Var);
            case 3:
                int i13 = d9.s.f8569m;
                d9.s sVar = (d9.s) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.chip_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(sVar, "inflate(\n               …lse\n                    )");
                return new a(sVar);
            case 4:
            default:
                int i14 = l0.f8496q;
                l0 l0Var = (l0) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.list_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(l0Var, "inflate(\n               …lse\n                    )");
                return new o(l0Var);
            case 5:
                int i15 = p1.f8549l;
                p1 p1Var = (p1) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.youtube_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(p1Var, "inflate(\n               …lse\n                    )");
                return new a(p1Var);
            case 6:
                int i16 = y.f8608k;
                y yVar = (y) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.directory_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(yVar, "inflate(\n               …lse\n                    )");
                return new a(yVar);
            case 7:
                int i17 = b1.f8405p;
                b1 b1Var = (b1) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.store_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(b1Var, "inflate(\n               …lse\n                    )");
                return new a(b1Var);
            case 8:
                int i18 = n0.f8526l;
                n0 n0Var = (n0) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.list_large_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(n0Var, "inflate(\n               …lse\n                    )");
                return new a(n0Var);
            case 9:
                int i19 = r0.f8563l;
                r0 r0Var = (r0) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.list_small_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(r0Var, "inflate(\n               …lse\n                    )");
                return new r(r0Var, 0);
            case 10:
                int i20 = e0.f8441h;
                e0 e0Var = (e0) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.grid_movie_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(e0Var, "inflate(\n               …lse\n                    )");
                return new a(e0Var);
            case 11:
                int i21 = t0.f8578h;
                t0 t0Var = (t0) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.predict_movie_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(t0Var, "inflate(\n               …lse\n                    )");
                return new a(t0Var);
            case 12:
                int i22 = v0.f8593j;
                v0 v0Var = (v0) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.predict_music_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(v0Var, "inflate(\n               …lse\n                    )");
                return new a(v0Var);
            case 13:
                int i23 = c0.f8420k;
                c0 c0Var = (c0) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.gallery_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(c0Var, "inflate(\n               …lse\n                    )");
                return new a(c0Var);
            case 14:
                int i24 = p0.f8541n;
                p0 p0Var = (p0) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.list_one_line_image_large_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(p0Var, "inflate(\n               …lse\n                    )");
                return new q(p0Var);
            case 15:
                int i25 = g0.f8451j;
                g0 g0Var = (g0) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.hotwords_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(g0Var, "inflate(\n               …lse\n                    )");
                return new a(g0Var);
            case 16:
                int i26 = a0.f8393l;
                a0 a0Var = (a0) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.email_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(a0Var, "inflate(\n               …lse\n                    )");
                return new a(a0Var);
            case 17:
                int i27 = n1.f8532j;
                n1 n1Var = (n1) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.web_search_result_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(n1Var, "inflate(\n               …lse\n                    )");
                return new u(n1Var);
            case 18:
                int i28 = r0.f8563l;
                r0 r0Var2 = (r0) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.list_small_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(r0Var2, "inflate(\n               …lse\n                    )");
                return new r(r0Var2, 1);
            case 19:
                int i29 = d9.u.f8580m;
                d9.u uVar = (d9.u) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.contact_card_item_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                gi.k.l(uVar, "inflate(\n               …lse\n                    )");
                return new a(uVar);
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onDetachedFromRecyclerView(RecyclerView recyclerView) {
        gi.k.m(recyclerView, "recyclerView");
        super.onDetachedFromRecyclerView(recyclerView);
        this.f23736k = null;
    }
}
