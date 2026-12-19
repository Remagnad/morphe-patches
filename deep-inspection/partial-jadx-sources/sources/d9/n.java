package d9;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.RelativeLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.LifecycleOwner;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.AnimatableRecyclerView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class n extends m {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f8523m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final SparseIntArray f8524n;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f8525l;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(4);
        f8523m = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"card_header_layout", "card_footer_layout"}, new int[]{1, 2}, new int[]{R.layout.card_header_layout, R.layout.card_footer_layout});
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8524n = sparseIntArray;
        sparseIntArray.put(R.id.item_list, 3);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public n(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 4, f8523m, f8524n);
        super(dataBindingComponent, view, (RelativeLayout) objArrMapBindings[0], (i) objArrMapBindings[2], (k) objArrMapBindings[1], (AnimatableRecyclerView) objArrMapBindings[3]);
        this.f8525l = -1L;
        this.f8514e.setTag(null);
        setContainedBinding(this.f8515h);
        setContainedBinding(this.f8516i);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        synchronized (this) {
            this.f8525l = 0L;
        }
        ViewDataBinding.executeBindingsOn(this.f8516i);
        ViewDataBinding.executeBindingsOn(this.f8515h);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f8525l != 0) {
                return true;
            }
            return this.f8516i.hasPendingBindings() || this.f8515h.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8525l = 8L;
        }
        this.f8516i.invalidateAll();
        this.f8515h.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f8525l |= 1;
            }
            return true;
        }
        if (i6 != 1) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f8525l |= 2;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f8516i.setLifecycleOwner(lifecycleOwner);
        this.f8515h.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (9 != i6) {
            return false;
        }
        return true;
    }
}
