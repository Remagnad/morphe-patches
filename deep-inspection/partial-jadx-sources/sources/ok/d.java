package ok;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.ui.common.BindingAdapters;
import com.samsung.app.honeyspace.edge.fromrecent.viewmodel.FromRecentViewModel;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final SparseIntArray f19488m;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f19489l;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f19488m = sparseIntArray;
        sparseIntArray.put(R.id.from_recent_header, 2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public d(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, f19488m);
        super(dataBindingComponent, view, (LinearLayout) objArrMapBindings[0], (FrameLayout) objArrMapBindings[2], (RecyclerView) objArrMapBindings[1]);
        this.f19489l = -1L;
        this.f19484e.setTag(null);
        this.f19486i.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ok.c
    public final void c(FromRecentViewModel fromRecentViewModel) {
        this.f19487j = fromRecentViewModel;
        synchronized (this) {
            this.f19489l |= 2;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        synchronized (this) {
            j10 = this.f19489l;
            this.f19489l = 0L;
        }
        FromRecentViewModel fromRecentViewModel = this.f19487j;
        long j11 = j10 & 7;
        int iSafeUnbox = 0;
        if (j11 != 0) {
            StateFlow stateFlow = fromRecentViewModel != null ? fromRecentViewModel.K : null;
            ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlow);
            iSafeUnbox = ViewDataBinding.safeUnbox(stateFlow != null ? (Integer) stateFlow.getValue() : null);
        }
        if (j11 != 0) {
            BindingAdapters.setLayoutMarginStart(this.f19486i, iSafeUnbox);
            BindingAdapters.setLayoutMarginEnd(this.f19486i, iSafeUnbox);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f19489l != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f19489l = 4L;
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
            this.f19489l |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((FromRecentViewModel) obj);
        return true;
    }
}
