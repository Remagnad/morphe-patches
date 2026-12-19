package ef;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.LifecycleOwner;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandContainer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends o {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f9801m;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f9802l;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(2);
        f9801m = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"list_expand"}, new int[]{1}, new int[]{R.layout.list_expand});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public p(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, f9801m, (SparseIntArray) null);
        super(dataBindingComponent, view, (i) objArrMapBindings[1], (ListExpandContainer) objArrMapBindings[0]);
        this.f9802l = -1L;
        setContainedBinding(this.f9797e);
        this.f9798h.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ef.o
    public final void c(WidgetListViewModel widgetListViewModel) {
        this.f9800j = widgetListViewModel;
        synchronized (this) {
            this.f9802l |= 4;
        }
        notifyPropertyChanged(41);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0021  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        synchronized (this) {
            j10 = this.f9802l;
            this.f9802l = 0L;
        }
        WidgetListViewModel widgetListViewModel = this.f9800j;
        long j11 = j10 & 12;
        if (j11 != 0) {
            ff.d dVar = widgetListViewModel != null ? widgetListViewModel.F : null;
            ff.a aVar = dVar != null ? dVar.f11223i : null;
            if (aVar != null) {
                i6 = aVar.f11199p;
            } else {
                i6 = 0;
            }
        } else {
            i6 = 0;
        }
        if (j11 != 0) {
            float f10 = i6;
            ViewBindingAdapter.setPaddingLeft(this.f9798h, f10);
            ViewBindingAdapter.setPaddingRight(this.f9798h, f10);
        }
        ViewDataBinding.executeBindingsOn(this.f9797e);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f9802l != 0) {
                return true;
            }
            return this.f9797e.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9802l = 8L;
        }
        this.f9797e.invalidateAll();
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
            this.f9802l |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f9797e.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (21 == i6) {
            this.f9799i = (WidgetExpandViewModel) obj;
        } else {
            if (41 != i6) {
                return false;
            }
            c((WidgetListViewModel) obj);
        }
        return true;
    }
}
