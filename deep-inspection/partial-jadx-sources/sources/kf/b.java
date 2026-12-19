package kf;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.workspace.presentation.DeletePageLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import lf.r;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f16474n;

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (DeletePageLayout) objArrMapBindings[0], (View) objArrMapBindings[1], (View) objArrMapBindings[2]);
        this.f16474n = -1L;
        this.f16467e.setTag(null);
        this.f16468h.setTag(null);
        this.f16469i.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // kf.a
    public final void c(WorkspaceViewModel workspaceViewModel) {
        this.f16470j = workspaceViewModel;
        synchronized (this) {
            this.f16474n |= 32;
        }
        notifyPropertyChanged(65);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:19:0x004b  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int iIntValue;
        int iD;
        int iE;
        synchronized (this) {
            j10 = this.f16474n;
            this.f16474n = 0L;
        }
        WorkspaceViewModel workspaceViewModel = this.f16470j;
        int iSafeUnbox = 0;
        if ((99 & j10) != 0) {
            if ((j10 & 97) == 0) {
                iIntValue = 0;
                iD = 0;
                iE = 0;
            } else {
                StateFlow stateFlowW = workspaceViewModel != null ? workspaceViewModel.W() : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlowW);
                r rVar = stateFlowW != null ? (r) stateFlowW.getValue() : null;
                if (rVar != null) {
                    iD = rVar.d();
                    iE = rVar.e();
                    iIntValue = ((Number) rVar.G.getValue()).intValue();
                } else {
                    iIntValue = 0;
                    iD = 0;
                    iE = 0;
                }
            }
            if ((j10 & 98) != 0) {
                MutableStateFlow mutableStateFlow = workspaceViewModel != null ? workspaceViewModel.M0 : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 1, mutableStateFlow);
                iSafeUnbox = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Integer) mutableStateFlow.getValue() : null);
            }
        } else {
            iIntValue = 0;
            iD = 0;
            iE = 0;
        }
        if ((98 & j10) != 0) {
            this.f16467e.setVisibility(iSafeUnbox);
        }
        if ((j10 & 97) != 0) {
            BindingAdapters.setLayoutHeight(this.f16467e, iD);
            BindingAdapters.setLayoutSize(this.f16468h, iE);
            BindingAdapters.setLayoutMarginHorizontal(this.f16469i, iIntValue);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f16474n != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f16474n = 64L;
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
                this.f16474n |= 1;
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
            this.f16474n |= 2;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (64 == i6) {
            this.f16473m = (VibratorUtil) obj;
        } else if (30 == i6) {
            this.f16472l = (HoneySharedData) obj;
        } else if (26 == i6) {
            this.f16471k = (WorkspaceFastRecyclerViewModel) obj;
        } else {
            if (65 != i6) {
                return false;
            }
            c((WorkspaceViewModel) obj);
        }
        return true;
    }
}
