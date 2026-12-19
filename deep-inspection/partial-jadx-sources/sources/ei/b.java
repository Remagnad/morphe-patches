package ei;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.Toolbar;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.common.BindingAdapters;
import com.samsung.app.honeyspace.edge.appsedge.app.viewmodel.AppsEdgeSettingViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final SparseIntArray f9846n;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f9847m;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f9846n = sparseIntArray;
        sparseIntArray.put(R.id.toolbar, 2);
        sparseIntArray.put(R.id.available_container_view, 3);
        sparseIntArray.put(R.id.available_view, 4);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 5, (ViewDataBinding.IncludedLayouts) null, f9846n);
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[0];
        super(dataBindingComponent, view, linearLayout, (FrameLayout) objArrMapBindings[4], (LinearLayout) objArrMapBindings[1], (Toolbar) objArrMapBindings[2]);
        this.f9847m = -1L;
        this.f9841e.setTag(null);
        this.f9843i.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ei.a
    public final void c(AppsEdgeSettingViewModel appsEdgeSettingViewModel) {
        this.f9845k = appsEdgeSettingViewModel;
        synchronized (this) {
            this.f9847m |= 2;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        synchronized (this) {
            j10 = this.f9847m;
            this.f9847m = 0L;
        }
        AppsEdgeSettingViewModel appsEdgeSettingViewModel = this.f9845k;
        long j11 = j10 & 7;
        int iSafeUnbox = 0;
        if (j11 != 0) {
            MutableLiveData mutableLiveData = appsEdgeSettingViewModel != null ? appsEdgeSettingViewModel.f7731e : null;
            updateLiveDataRegistration(0, mutableLiveData);
            iSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Integer) mutableLiveData.getValue() : null);
        }
        if (j11 != 0) {
            BindingAdapters.setLayoutWidth(this.f9843i, iSafeUnbox);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9847m != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9847m = 4L;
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
            this.f9847m |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((AppsEdgeSettingViewModel) obj);
        return true;
    }
}
