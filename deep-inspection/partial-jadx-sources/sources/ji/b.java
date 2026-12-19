package ji;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.recyclerview.widget.RecyclerView;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f15644i;

    public b(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (RecyclerView) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f15644i = -1L;
        this.f15642e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        synchronized (this) {
            j10 = this.f15644i;
            this.f15644i = 0L;
        }
        qi.a aVar = this.f15643h;
        long j11 = j10 & 7;
        int i6 = 0;
        if (j11 != 0) {
            StateFlow stateFlowA = aVar != null ? aVar.a() : null;
            ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlowA);
            boolean zSafeUnbox = ViewDataBinding.safeUnbox(stateFlowA != null ? (Boolean) stateFlowA.getValue() : null);
            if (j11 != 0) {
                j10 |= zSafeUnbox ? 16L : 8L;
            }
            if (!zSafeUnbox) {
                i6 = 8;
            }
        }
        if ((j10 & 7) != 0) {
            this.f15642e.setVisibility(i6);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f15644i != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f15644i = 4L;
        }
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
            this.f15644i |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        this.f15643h = (qi.a) obj;
        synchronized (this) {
            this.f15644i |= 2;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
        return true;
    }
}
