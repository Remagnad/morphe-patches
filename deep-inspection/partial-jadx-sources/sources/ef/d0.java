package ef;

import android.util.SparseIntArray;
import android.view.View;
import androidx.core.widget.NestedScrollView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.LifecycleOwner;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandContainer;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class d0 extends c0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f9731k;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f9732j;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(3);
        f9731k = includedLayouts;
        includedLayouts.setIncludes(1, new String[]{"list_expand"}, new int[]{2}, new int[]{R.layout.list_expand});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public d0(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, f9731k, (SparseIntArray) null);
        super(dataBindingComponent, view, (i) objArrMapBindings[2], (ListExpandContainer) objArrMapBindings[0], (NestedScrollView) objArrMapBindings[1]);
        this.f9732j = -1L;
        setContainedBinding(this.f9725e);
        this.f9726h.setTag(null);
        this.f9727i.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        synchronized (this) {
            this.f9732j = 0L;
        }
        ViewDataBinding.executeBindingsOn(this.f9725e);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f9732j != 0) {
                return true;
            }
            return this.f9725e.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9732j = 2L;
        }
        this.f9725e.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 != 0) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f9732j |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f9725e.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        return true;
    }
}
