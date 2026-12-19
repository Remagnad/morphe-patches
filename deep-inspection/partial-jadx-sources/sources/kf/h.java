package kf;

import android.graphics.Point;
import android.util.SparseIntArray;
import android.view.View;
import androidx.appcompat.widget.SwitchCompat;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneSwitch;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlinx.coroutines.flow.StateFlow;
import lf.r;
import lf.s;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends g {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f16500j;

    /* JADX WARN: Illegal instructions before constructor call */
    public h(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (SwitchCompat) objArrMapBindings[1], (MinusOneSwitch) objArrMapBindings[0]);
        this.f16500j = -1L;
        this.f16497e.setTag(null);
        this.f16498h.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // kf.g
    public final void c(WorkspaceViewModel workspaceViewModel) {
        this.f16499i = workspaceViewModel;
        synchronized (this) {
            this.f16500j |= 4;
        }
        notifyPropertyChanged(65);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int i10;
        int iD;
        int iP;
        float f10;
        float fFloatValue;
        s sVar;
        StateFlow stateFlowW;
        int iIntValue;
        Point point;
        float fT;
        synchronized (this) {
            j10 = this.f16500j;
            this.f16500j = 0L;
        }
        WorkspaceViewModel workspaceViewModel = this.f16499i;
        long j11 = 15 & j10;
        int iE = 0;
        if (j11 != 0) {
            if (workspaceViewModel != null) {
                stateFlowW = workspaceViewModel.W();
                sVar = workspaceViewModel.X;
            } else {
                sVar = null;
                stateFlowW = null;
            }
            ViewDataBindingKtx.updateStateFlowRegistration(this, 1, stateFlowW);
            r rVar = stateFlowW != null ? (r) stateFlowW.getValue() : null;
            StateFlow stateFlow = sVar != null ? sVar.f17051o : null;
            ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlow);
            if ((j10 & 14) == 0 || rVar == null) {
                iIntValue = 0;
                iD = 0;
                iP = 0;
                fFloatValue = 0.0f;
            } else {
                iD = rVar.d();
                fFloatValue = ((Number) rVar.O.getValue()).floatValue();
                iP = rVar.p();
                iIntValue = ((Number) rVar.N.getValue()).intValue();
            }
            if (rVar != null) {
                Point pointR = rVar.R();
                fT = rVar.t();
                point = pointR;
            } else {
                point = null;
                fT = 0.0f;
            }
            lf.b bVar = stateFlow != null ? (lf.b) stateFlow.getValue() : null;
            int i11 = point != null ? point.x : 0;
            iE = bVar != null ? bVar.e() : 0;
            i10 = iIntValue;
            f10 = fT;
            int i12 = iE;
            iE = i11;
            i6 = i12;
        } else {
            i6 = 0;
            i10 = 0;
            iD = 0;
            iP = 0;
            f10 = 0.0f;
            fFloatValue = 0.0f;
        }
        if ((j10 & 14) != 0) {
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f16497e.setScaleX(fFloatValue);
                this.f16497e.setScaleY(fFloatValue);
            }
            TextViewBindingAdapter.setTextSize(this.f16497e, i10);
            BindingAdapters.setLayoutHeight(this.f16498h, iD);
            BindingAdapters.setLayoutMarginHorizontal(this.f16498h, iP);
        }
        if (j11 != 0) {
            BindingAdapters.setMinusLayoutMarginHorizontal(this.f16497e, iE, f10, i6);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f16500j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f16500j = 8L;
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
                this.f16500j |= 1;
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
            this.f16500j |= 2;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (65 != i6) {
            return false;
        }
        c((WorkspaceViewModel) obj);
        return true;
    }
}
