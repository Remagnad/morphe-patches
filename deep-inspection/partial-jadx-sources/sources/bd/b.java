package bd;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f3753k;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f3754j;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(2);
        f3753k = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"stacked_widget_switch"}, new int[]{1}, new int[]{R.layout.stacked_widget_switch});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, f3753k, (SparseIntArray) null);
        super(dataBindingComponent, view, (FrameLayout) objArrMapBindings[0], (k) objArrMapBindings[1]);
        this.f3754j = -1L;
        this.f3750e.setTag(null);
        setContainedBinding(this.f3751h);
        setRootTag(view);
        invalidateAll();
    }

    @Override // bd.a
    public final void c(StackedWidgetViewModel stackedWidgetViewModel) {
        this.f3752i = stackedWidgetViewModel;
        synchronized (this) {
            this.f3754j |= 4;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        synchronized (this) {
            j10 = this.f3754j;
            this.f3754j = 0L;
        }
        StackedWidgetViewModel stackedWidgetViewModel = this.f3752i;
        int i10 = 0;
        if ((j10 & 14) != 0) {
            MutableLiveData mutableLiveData = stackedWidgetViewModel != null ? stackedWidgetViewModel.f7149v : null;
            updateLiveDataRegistration(1, mutableLiveData);
            cd.c cVar = mutableLiveData != null ? (cd.c) mutableLiveData.getValue() : null;
            cd.d dVar = cVar != null ? cVar.f4520b : null;
            int i11 = dVar != null ? dVar.f4527j : 0;
            long j11 = j10 & 12;
            if (j11 != 0) {
                boolean z2 = stackedWidgetViewModel != null ? stackedWidgetViewModel.f7138l0 : false;
                if (j11 != 0) {
                    j10 |= z2 ? 32L : 16L;
                }
                if (!z2) {
                    i10 = 8;
                }
            }
            int i12 = i10;
            i10 = i11;
            i6 = i12;
        } else {
            i6 = 0;
        }
        if ((14 & j10) != 0) {
            BindingAdapters.setLayoutMarginTop(this.f3750e, i10);
        }
        if ((j10 & 12) != 0) {
            this.f3751h.getRoot().setVisibility(i6);
            this.f3751h.c(stackedWidgetViewModel);
        }
        ViewDataBinding.executeBindingsOn(this.f3751h);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f3754j != 0) {
                return true;
            }
            return this.f3751h.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3754j = 8L;
        }
        this.f3751h.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f3754j |= 1;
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
            this.f3754j |= 2;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f3751h.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((StackedWidgetViewModel) obj);
        return true;
    }
}
