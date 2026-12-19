package mj;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.lifecycle.MutableLiveData;
import androidx.recyclerview.widget.RecyclerView;
import com.android.systemui.shared.system.QuickStepContract;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final SparseIntArray f17900n;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f17901m;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f17900n = sparseIntArray;
        sparseIntArray.put(R.id.available_sub_tool_bar, 4);
        sparseIntArray.put(R.id.available_list_container, 5);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 6, (ViewDataBinding.IncludedLayouts) null, f17900n);
        super(dataBindingComponent, view, (RelativeLayout) objArrMapBindings[5], (FrameLayout) objArrMapBindings[4], (RecyclerView) objArrMapBindings[1], (TextView) objArrMapBindings[3], (ProgressBar) objArrMapBindings[2]);
        this.f17901m = -1L;
        this.f17896i.setTag(null);
        ((LinearLayout) objArrMapBindings[0]).setTag(null);
        this.f17897j.setTag(null);
        this.f17898k.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // mj.a
    public final void c(AvailableListViewModel availableListViewModel) {
        this.f17899l = availableListViewModel;
        synchronized (this) {
            this.f17901m |= 8;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0048 A[PHI: r2
      0x0048: PHI (r2v3 long) = (r2v0 long), (r2v11 long) binds: [B:9:0x001e, B:23:0x0042] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:45:0x0077 A[PHI: r2
      0x0077: PHI (r2v5 long) = (r2v4 long), (r2v9 long) binds: [B:28:0x004d, B:42:0x0071] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int i10;
        int i11;
        synchronized (this) {
            j10 = this.f17901m;
            this.f17901m = 0L;
        }
        AvailableListViewModel availableListViewModel = this.f17899l;
        if ((31 & j10) != 0) {
            long j11 = j10 & 25;
            if (j11 == 0) {
                i10 = 0;
            } else {
                MutableLiveData mutableLiveData = availableListViewModel != null ? availableListViewModel.f7805z : null;
                updateLiveDataRegistration(0, mutableLiveData);
                boolean zSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Boolean) mutableLiveData.getValue() : null);
                if (j11 != 0) {
                    j10 |= zSafeUnbox ? 64L : 32L;
                }
                if (zSafeUnbox) {
                    i10 = 0;
                } else {
                    i10 = 8;
                }
            }
            long j12 = j10 & 26;
            if (j12 == 0) {
                i11 = 0;
            } else {
                StateFlow stateFlow = availableListViewModel != null ? availableListViewModel.f7794n : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 1, stateFlow);
                boolean zSafeUnbox2 = ViewDataBinding.safeUnbox(stateFlow != null ? (Boolean) stateFlow.getValue() : null);
                if (j12 != 0) {
                    j10 |= zSafeUnbox2 ? 256L : 128L;
                }
                if (zSafeUnbox2) {
                    i11 = 0;
                } else {
                    i11 = 8;
                }
            }
            long j13 = j10 & 28;
            if (j13 != 0) {
                MutableLiveData mutableLiveData2 = availableListViewModel != null ? availableListViewModel.B : null;
                updateLiveDataRegistration(2, mutableLiveData2);
                boolean zSafeUnbox3 = ViewDataBinding.safeUnbox(mutableLiveData2 != null ? (Boolean) mutableLiveData2.getValue() : null);
                if (j13 != 0) {
                    j10 |= zSafeUnbox3 ? QuickStepContract.SYSUI_STATE_SEARCH_DISABLED : 512L;
                }
                i6 = zSafeUnbox3 ? 0 : 8;
            } else {
                i6 = 0;
            }
        } else {
            i6 = 0;
            i10 = 0;
            i11 = 0;
        }
        if ((26 & j10) != 0) {
            this.f17896i.setVisibility(i11);
        }
        if ((28 & j10) != 0) {
            this.f17897j.setVisibility(i6);
        }
        if ((j10 & 25) != 0) {
            this.f17898k.setVisibility(i10);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f17901m != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f17901m = 16L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f17901m |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f17901m |= 2;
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
            this.f17901m |= 4;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((AvailableListViewModel) obj);
        return true;
    }
}
