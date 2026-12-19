package ec;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.common.NoScrollRecyclerView;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends m {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final SparseIntArray f9699l;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f9700k;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f9699l = sparseIntArray;
        sparseIntArray.put(R.id.recycler_view, 2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public n(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, f9699l);
        super(dataBindingComponent, view, (ImageView) objArrMapBindings[1], (NoScrollRecyclerView) objArrMapBindings[2], (LinearLayout) objArrMapBindings[0]);
        this.f9700k = -1L;
        this.f9695e.setTag(null);
        this.f9697i.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ec.m
    public final void c(RunningTaskViewModel runningTaskViewModel) {
        this.f9698j = runningTaskViewModel;
        synchronized (this) {
            this.f9700k |= 2;
        }
        notifyPropertyChanged(65);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        synchronized (this) {
            j10 = this.f9700k;
            this.f9700k = 0L;
        }
        RunningTaskViewModel runningTaskViewModel = this.f9698j;
        long j11 = j10 & 7;
        boolean zSafeUnbox = false;
        if (j11 != 0) {
            MutableStateFlow mutableStateFlow = runningTaskViewModel != null ? runningTaskViewModel.f7041z : null;
            ViewDataBindingKtx.updateStateFlowRegistration(this, 0, mutableStateFlow);
            zSafeUnbox = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Boolean) mutableStateFlow.getValue() : null);
        }
        if (j11 != 0) {
            BindingAdapters.setVisibleIf(this.f9695e, zSafeUnbox);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9700k != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9700k = 4L;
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
            this.f9700k |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (65 != i6) {
            return false;
        }
        c((RunningTaskViewModel) obj);
        return true;
    }
}
