package ef;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.LifecycleOwner;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListHeaderContainer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f9728m;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ListHeaderContainer f9729k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f9730l;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(4);
        f9728m = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"list_header_icon", "list_header_label", "list_header_count"}, new int[]{1, 2, 3}, new int[]{R.layout.list_header_icon, R.layout.list_header_label, R.layout.list_header_count});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public d(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 4, f9728m, (SparseIntArray) null);
        super(dataBindingComponent, view, (s) objArrMapBindings[3], (u) objArrMapBindings[1], (w) objArrMapBindings[2]);
        this.f9730l = -1L;
        setContainedBinding(this.f9721e);
        setContainedBinding(this.f9722h);
        setContainedBinding(this.f9723i);
        ListHeaderContainer listHeaderContainer = (ListHeaderContainer) objArrMapBindings[0];
        this.f9729k = listHeaderContainer;
        listHeaderContainer.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ef.c
    public final void c(WidgetListViewModel widgetListViewModel) {
        this.f9724j = widgetListViewModel;
        synchronized (this) {
            this.f9730l |= 8;
        }
        notifyPropertyChanged(41);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0023  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int i10;
        synchronized (this) {
            j10 = this.f9730l;
            this.f9730l = 0L;
        }
        WidgetListViewModel widgetListViewModel = this.f9724j;
        long j11 = j10 & 24;
        if (j11 != 0) {
            ff.d dVar = widgetListViewModel != null ? widgetListViewModel.F : null;
            ff.a aVar = dVar != null ? dVar.f11223i : null;
            if (aVar != null) {
                i6 = aVar.f11189f;
                i10 = aVar.f11206x;
            } else {
                i6 = 0;
                i10 = 0;
            }
        } else {
            i6 = 0;
            i10 = 0;
        }
        if (j11 != 0) {
            zn.a.d0(this.f9721e.getRoot(), i10);
            this.f9721e.d(widgetListViewModel);
            this.f9722h.d(widgetListViewModel);
            this.f9723i.d(widgetListViewModel);
            ListHeaderContainer listHeaderContainer = this.f9729k;
            gi.k.m(listHeaderContainer, "view");
            listHeaderContainer.getLayoutParams().height = i6;
        }
        ViewDataBinding.executeBindingsOn(this.f9722h);
        ViewDataBinding.executeBindingsOn(this.f9723i);
        ViewDataBinding.executeBindingsOn(this.f9721e);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f9730l != 0) {
                return true;
            }
            return this.f9722h.hasPendingBindings() || this.f9723i.hasPendingBindings() || this.f9721e.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9730l = 16L;
        }
        this.f9722h.invalidateAll();
        this.f9723i.invalidateAll();
        this.f9721e.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9730l |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9730l |= 2;
            }
            return true;
        }
        if (i6 != 2) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f9730l |= 4;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f9722h.setLifecycleOwner(lifecycleOwner);
        this.f9723i.setLifecycleOwner(lifecycleOwner);
        this.f9721e.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (41 != i6) {
            return false;
        }
        c((WidgetListViewModel) obj);
        return true;
    }
}
