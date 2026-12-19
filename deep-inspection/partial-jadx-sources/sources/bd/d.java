package bd;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.databinding.PageIndicatorBinding;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetContainer;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetFastRecyclerView;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f3760m;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f3761l;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(3);
        f3760m = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"page_indicator"}, new int[]{2}, new int[]{R.layout.page_indicator});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public d(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, f3760m, (SparseIntArray) null);
        super(dataBindingComponent, view, (StackedWidgetContainer) objArrMapBindings[0], (StackedWidgetFastRecyclerView) objArrMapBindings[1], (PageIndicatorBinding) objArrMapBindings[2]);
        this.f3761l = -1L;
        this.f3755e.setTag(null);
        this.f3756h.setTag(null);
        setContainedBinding(this.f3757i);
        setRootTag(view);
        invalidateAll();
    }

    @Override // bd.c
    public final void c(FastRecyclerViewModel fastRecyclerViewModel) {
        this.f3759k = fastRecyclerViewModel;
        synchronized (this) {
            this.f3761l |= 8;
        }
        notifyPropertyChanged(22);
        super.requestRebind();
    }

    @Override // bd.c
    public final void d(StackedWidgetViewModel stackedWidgetViewModel) {
        this.f3758j = stackedWidgetViewModel;
        synchronized (this) {
            this.f3761l |= 4;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0033  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int i10;
        synchronized (this) {
            j10 = this.f3761l;
            this.f3761l = 0L;
        }
        StackedWidgetViewModel stackedWidgetViewModel = this.f3758j;
        FastRecyclerViewModel fastRecyclerViewModel = this.f3759k;
        long j11 = 22 & j10;
        if (j11 != 0) {
            MutableLiveData mutableLiveData = stackedWidgetViewModel != null ? stackedWidgetViewModel.f7149v : null;
            updateLiveDataRegistration(1, mutableLiveData);
            cd.c cVar = mutableLiveData != null ? (cd.c) mutableLiveData.getValue() : null;
            cd.d dVar = cVar != null ? cVar.f4520b : null;
            if (dVar != null) {
                i6 = dVar.f4531n;
                i10 = dVar.f4530m;
            } else {
                i6 = 0;
                i10 = 0;
            }
        } else {
            i6 = 0;
            i10 = 0;
        }
        long j12 = 24 & j10;
        if ((j10 & 20) != 0) {
            this.f3756h.setViewModel(stackedWidgetViewModel);
        }
        if (j11 != 0) {
            BindingAdapters.setLayoutHeight(this.f3757i.getRoot(), i10);
            BindingAdapters.setLayoutMarginBottom(this.f3757i.getRoot(), i6);
        }
        if (j12 != 0) {
            this.f3757i.setVm(fastRecyclerViewModel);
        }
        ViewDataBinding.executeBindingsOn(this.f3757i);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f3761l != 0) {
                return true;
            }
            return this.f3757i.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3761l = 16L;
        }
        this.f3757i.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f3761l |= 1;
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
            this.f3761l |= 2;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f3757i.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 == i6) {
            d((StackedWidgetViewModel) obj);
        } else {
            if (22 != i6) {
                return false;
            }
            c((FastRecyclerViewModel) obj);
        }
        return true;
    }
}
