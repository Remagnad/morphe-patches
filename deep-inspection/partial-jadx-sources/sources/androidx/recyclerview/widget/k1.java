package androidx.recyclerview.widget;

import android.view.ViewGroup;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class k1 {
    private final l1 mObservable = new l1();
    private boolean mHasStableIds = false;
    private j1 mStateRestorationPolicy = j1.ALLOW;

    public final void bindViewHolder(t2 t2Var, int i6) {
        boolean z2 = t2Var.mBindingAdapter == null;
        if (z2) {
            t2Var.mPosition = i6;
            if (hasStableIds()) {
                t2Var.mItemId = getItemId(i6);
            }
            t2Var.setFlags(1, 519);
            u0.m.a("RV OnBindView");
        }
        t2Var.mBindingAdapter = this;
        onBindViewHolder(t2Var, i6, t2Var.getUnmodifiedPayloads());
        if (z2) {
            t2Var.clearPayload();
            ViewGroup.LayoutParams layoutParams = t2Var.itemView.getLayoutParams();
            if (layoutParams instanceof y1) {
                ((y1) layoutParams).f3554i = true;
            }
            u0.m.b();
        }
    }

    public boolean canRestoreState() {
        int iOrdinal = this.mStateRestorationPolicy.ordinal();
        if (iOrdinal != 1) {
            return iOrdinal != 2;
        }
        return getItemCount() > 0;
    }

    public final t2 createViewHolder(ViewGroup viewGroup, int i6) {
        try {
            u0.m.a("RV CreateView");
            t2 t2VarOnCreateViewHolder = onCreateViewHolder(viewGroup, i6);
            if (t2VarOnCreateViewHolder.itemView.getParent() != null) {
                throw new IllegalStateException("ViewHolder views must not be attached when created. Ensure that you are not passing 'true' to the attachToRoot parameter of LayoutInflater.inflate(..., boolean attachToRoot)");
            }
            t2VarOnCreateViewHolder.mItemViewType = i6;
            u0.m.b();
            return t2VarOnCreateViewHolder;
        } catch (Throwable th2) {
            u0.m.b();
            throw th2;
        }
    }

    public int findRelativeAdapterPositionIn(k1 k1Var, t2 t2Var, int i6) {
        if (k1Var == this) {
            return i6;
        }
        return -1;
    }

    public abstract int getItemCount();

    public long getItemId(int i6) {
        return -1L;
    }

    public int getItemViewType(int i6) {
        return 0;
    }

    public final j1 getStateRestorationPolicy() {
        return this.mStateRestorationPolicy;
    }

    public final boolean hasObservers() {
        return this.mObservable.a();
    }

    public final boolean hasStableIds() {
        return this.mHasStableIds;
    }

    public final void notifyDataSetChanged() {
        this.mObservable.b();
    }

    public final void notifyItemChanged(int i6) {
        this.mObservable.d(i6, 1, null);
    }

    public final void notifyItemInserted(int i6) {
        this.mObservable.e(i6, 1);
    }

    public final void notifyItemMoved(int i6, int i10) {
        this.mObservable.c(i6, i10);
    }

    public final void notifyItemRangeChanged(int i6, int i10) {
        this.mObservable.d(i6, i10, null);
    }

    public final void notifyItemRangeInserted(int i6, int i10) {
        this.mObservable.e(i6, i10);
    }

    public final void notifyItemRangeRemoved(int i6, int i10) {
        this.mObservable.f(i6, i10);
    }

    public final void notifyItemRemoved(int i6) {
        this.mObservable.f(i6, 1);
    }

    public void onAttachedToRecyclerView(RecyclerView recyclerView) {
    }

    public abstract void onBindViewHolder(t2 t2Var, int i6);

    public void onBindViewHolder(t2 t2Var, int i6, List<Object> list) {
        onBindViewHolder(t2Var, i6);
    }

    public abstract t2 onCreateViewHolder(ViewGroup viewGroup, int i6);

    public void onDetachedFromRecyclerView(RecyclerView recyclerView) {
    }

    public boolean onFailedToRecycleView(t2 t2Var) {
        return false;
    }

    public void onViewAttachedToWindow(t2 t2Var) {
    }

    public void onViewDetachedFromWindow(t2 t2Var) {
    }

    public void onViewRecycled(t2 t2Var) {
    }

    public void registerAdapterDataObserver(m1 m1Var) {
        this.mObservable.registerObserver(m1Var);
    }

    public int seslGetAccessibilityItemCount() {
        return getItemCount();
    }

    public int seslGetAccessibilityItemPosition(int i6) {
        return i6;
    }

    public boolean seslUseCustomAccessibilityPosition() {
        return false;
    }

    public void setHasStableIds(boolean z2) {
        if (hasObservers()) {
            throw new IllegalStateException("Cannot change whether this adapter has stable IDs while the adapter has registered observers.");
        }
        this.mHasStableIds = z2;
    }

    public void setStateRestorationPolicy(j1 j1Var) {
        this.mStateRestorationPolicy = j1Var;
        this.mObservable.g();
    }

    public void unregisterAdapterDataObserver(m1 m1Var) {
        this.mObservable.unregisterObserver(m1Var);
    }

    public final void notifyItemChanged(int i6, Object obj) {
        this.mObservable.d(i6, 1, obj);
    }

    public final void notifyItemRangeChanged(int i6, int i10, Object obj) {
        this.mObservable.d(i6, i10, obj);
    }
}
