package o7;

import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;

/* JADX INFO: loaded from: classes.dex */
public final class b extends k1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final k1 f18601e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public View f18602h;

    public b(k1 k1Var) {
        t1.g gVar = new t1.g(2, this);
        this.f18601e = k1Var;
        k1Var.registerAdapterDataObserver(gVar);
        setHasStableIds(k1Var.hasStableIds());
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        int itemCount = this.f18601e.getItemCount();
        return this.f18602h != null ? itemCount + 1 : itemCount;
    }

    @Override // androidx.recyclerview.widget.k1
    public final long getItemId(int i6) {
        if (this.f18602h != null) {
            i6--;
        }
        if (i6 < 0) {
            return Long.MAX_VALUE;
        }
        return this.f18601e.getItemId(i6);
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemViewType(int i6) {
        if (this.f18602h != null) {
            i6--;
        }
        if (i6 < 0) {
            return Integer.MAX_VALUE;
        }
        return this.f18601e.getItemViewType(i6);
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        View view = this.f18602h;
        if (view != null) {
            i6--;
        }
        if (!(t2Var instanceof c)) {
            this.f18601e.onBindViewHolder(t2Var, i6);
        } else {
            if (view == null) {
                throw new IllegalStateException("HeaderViewHolder cannot find mHeader");
            }
            if (view.getParent() != null) {
                ((ViewGroup) this.f18602h.getParent()).removeView(this.f18602h);
            }
            ((FrameLayout) t2Var.itemView).addView(this.f18602h);
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        if (i6 != Integer.MAX_VALUE) {
            return this.f18601e.onCreateViewHolder(viewGroup, i6);
        }
        FrameLayout frameLayout = new FrameLayout(viewGroup.getContext());
        frameLayout.setLayoutParams(new FrameLayout.LayoutParams(-1, -2));
        return new c(frameLayout);
    }
}
