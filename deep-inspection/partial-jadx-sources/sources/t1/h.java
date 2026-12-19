package t1;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Filter;
import android.widget.Filterable;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import com.android.systemui.plugins.subscreen.PluginSubScreen;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import v1.m;

/* JADX INFO: loaded from: classes.dex */
public final class h extends k1 implements Filterable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f22714e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f22715h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList f22716i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final g f22717j;

    public h(c cVar) {
        k.m(cVar, "wrappedAdapter");
        this.f22714e = cVar;
        this.f22715h = new ArrayList();
        this.f22716i = new ArrayList();
        this.f22717j = new g(0, this);
        setHasStableIds(cVar.hasStableIds());
    }

    public final int a() {
        return this.f22716i.size();
    }

    public final int b() {
        return this.f22715h.size();
    }

    public final p2.h c(int i6) {
        if (getItemCount() <= i6) {
            return null;
        }
        int itemViewType = getItemViewType(i6);
        if (itemViewType == 1000) {
            return (p2.h) this.f22715h.get(i6);
        }
        if (itemViewType != 1001) {
            return (p2.h) this.f22714e.f22700h.get(i6 - b());
        }
        return (p2.h) this.f22716i.get(a() + (i6 - getItemCount()));
    }

    @Override // androidx.recyclerview.widget.k1
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public final m onCreateViewHolder(ViewGroup viewGroup, int i6) {
        k.m(viewGroup, "parent");
        if (i6 == 1000) {
            View viewInflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.picker_app_frame, viewGroup, false);
            k.l(viewInflate, "inflate(parent, R.layout.picker_app_frame)");
            return new v1.c(viewInflate);
        }
        if (i6 != 1001) {
            t2 t2VarOnCreateViewHolder = this.f22714e.onCreateViewHolder(viewGroup, i6);
            k.l(t2VarOnCreateViewHolder, "wrappedAdapter.onCreateV…wHolder(parent, viewType)");
            return (m) t2VarOnCreateViewHolder;
        }
        View viewInflate2 = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.picker_app_frame, viewGroup, false);
        k.l(viewInflate2, "inflate(parent, R.layout.picker_app_frame)");
        return new v1.c(viewInflate2);
    }

    @Override // android.widget.Filterable
    public final Filter getFilter() {
        return this.f22714e.getFilter();
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return a() + b() + this.f22714e.getItemCount();
    }

    @Override // androidx.recyclerview.widget.k1
    public final long getItemId(int i6) {
        if (getItemCount() <= i6) {
            return -1L;
        }
        int itemViewType = getItemViewType(i6);
        if (itemViewType == 1000) {
            android.support.v4.media.e.w(this.f22715h.get(i6));
            throw null;
        }
        if (itemViewType != 1001) {
            return this.f22714e.getItemId(i6 - b());
        }
        android.support.v4.media.e.w(this.f22716i.get(a() + (i6 - getItemCount())));
        throw null;
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemViewType(int i6) {
        int iB = b();
        if (i6 < iB) {
            return 1000;
        }
        if (i6 >= getItemCount() - a()) {
            return PluginSubScreen.BIOMETRIC_TYPE_FACE;
        }
        return this.f22714e.getItemViewType(i6 - iB);
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onAttachedToRecyclerView(RecyclerView recyclerView) {
        k.m(recyclerView, "recyclerView");
        this.f22714e.registerAdapterDataObserver(this.f22717j);
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        m mVar = (m) t2Var;
        k.m(mVar, "holder");
        int itemViewType = getItemViewType(i6);
        if (itemViewType == 1000) {
            View view = mVar.itemView;
            k.k(view, "null cannot be cast to non-null type android.view.ViewGroup");
            ((ViewGroup) view).removeAllViews();
            android.support.v4.media.e.w(this.f22715h.get(i6));
            throw null;
        }
        if (itemViewType != 1001) {
            this.f22714e.onBindViewHolder(mVar, i6 - b());
            return;
        }
        int iA = a() + (i6 - getItemCount());
        View view2 = mVar.itemView;
        k.k(view2, "null cannot be cast to non-null type android.view.ViewGroup");
        ((ViewGroup) view2).removeAllViews();
        android.support.v4.media.e.w(this.f22716i.get(iA));
        throw null;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onDetachedFromRecyclerView(RecyclerView recyclerView) {
        k.m(recyclerView, "recyclerView");
        super.onDetachedFromRecyclerView(recyclerView);
        this.f22714e.unregisterAdapterDataObserver(this.f22717j);
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6, List list) {
        m mVar = (m) t2Var;
        k.m(mVar, "holder");
        k.m(list, "payloads");
        boolean z2 = true;
        if (!list.isEmpty()) {
            int itemViewType = getItemViewType(i6);
            if (itemViewType != 1000 && itemViewType != 1001) {
                z2 = false;
            }
            if (!z2) {
                this.f22714e.onBindViewHolder(mVar, i6 - b(), list);
                return;
            }
        }
        super.onBindViewHolder(mVar, i6, list);
    }
}
