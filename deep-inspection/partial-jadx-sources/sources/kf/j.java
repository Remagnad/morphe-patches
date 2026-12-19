package kf;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayoutContainer;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import lf.r;
import lf.s;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends i {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final WorkspaceCellLayoutContainer f16507m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f16508n;

    /* JADX WARN: Illegal instructions before constructor call */
    public j(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (ImageView) objArrMapBindings[1]);
        this.f16508n = -1L;
        WorkspaceCellLayoutContainer workspaceCellLayoutContainer = (WorkspaceCellLayoutContainer) objArrMapBindings[0];
        this.f16507m = workspaceCellLayoutContainer;
        workspaceCellLayoutContainer.setTag(null);
        this.f16502e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // kf.i
    public final void c(of.a aVar) {
        this.f16505j = aVar;
        synchronized (this) {
            this.f16508n |= 64;
        }
        notifyPropertyChanged(11);
        super.requestRebind();
    }

    @Override // kf.i
    public final void d(WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel) {
        this.f16504i = workspaceFastRecyclerViewModel;
        synchronized (this) {
            this.f16508n |= 128;
        }
        notifyPropertyChanged(26);
        super.requestRebind();
    }

    @Override // kf.i
    public final void e(View.OnClickListener onClickListener) {
        this.f16506k = onClickListener;
        synchronized (this) {
            this.f16508n |= 256;
        }
        notifyPropertyChanged(46);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:56:0x00ca A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:57:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:58:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:60:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:61:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:64:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:65:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:69:0x00f7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:70:0x00f9  */
    /* JADX WARN: Code duplicated, block: B:71:0x00fe  */
    /* JADX WARN: Code duplicated, block: B:74:0x0108  */
    /* JADX WARN: Code duplicated, block: B:75:0x0111  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        lf.b bVar;
        mm.f fVar;
        r rVar;
        float f10;
        float f11;
        int i6;
        float f12;
        mm.f fVar2;
        float fSafeUnbox;
        float fSafeUnbox2;
        float fSafeUnbox3;
        r rVar2;
        lf.b bVar2;
        MutableLiveData mutableLiveData;
        s sVar;
        StateFlow stateFlow;
        synchronized (this) {
            j10 = this.f16508n;
            this.f16508n = 0L;
        }
        of.a aVar = this.f16505j;
        WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel = this.f16504i;
        View.OnClickListener onClickListener = this.f16506k;
        WorkspaceViewModel workspaceViewModel = this.f16503h;
        long j11 = 1088 & j10;
        long j12 = 1152 & j10;
        long j13 = 1280 & j10;
        mm.f fVar3 = null;
        if ((1599 & j10) != 0) {
            if ((j10 & 1537) != 0) {
                MutableStateFlow mutableStateFlow = workspaceViewModel != null ? workspaceViewModel.f7616s0 : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 0, mutableStateFlow);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Float) mutableStateFlow.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 1540) != 0) {
                MutableStateFlow mutableStateFlow2 = workspaceViewModel != null ? workspaceViewModel.f7632y0 : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 2, mutableStateFlow2);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableStateFlow2 != null ? (Float) mutableStateFlow2.getValue() : null);
            } else {
                fSafeUnbox2 = 0.0f;
            }
            if ((j10 & 1544) != 0) {
                MutableStateFlow mutableStateFlow3 = workspaceViewModel != null ? workspaceViewModel.E0 : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 3, mutableStateFlow3);
                fSafeUnbox3 = ViewDataBinding.safeUnbox(mutableStateFlow3 != null ? (Float) mutableStateFlow3.getValue() : null);
            } else {
                fSafeUnbox3 = 0.0f;
            }
            if ((j10 & 1552) != 0) {
                StateFlow stateFlowW = workspaceViewModel != null ? workspaceViewModel.W() : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 4, stateFlowW);
                rVar2 = stateFlowW != null ? (r) stateFlowW.getValue() : null;
                int iF = rVar2 != null ? rVar2.F() : 0;
                if ((j10 & 1538) != 0) {
                    if (workspaceViewModel != null) {
                        sVar = workspaceViewModel.X;
                    } else {
                        sVar = null;
                    }
                    if (sVar != null) {
                        stateFlow = sVar.f17051o;
                    } else {
                        stateFlow = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 1, stateFlow);
                    if (stateFlow != null) {
                        bVar2 = (lf.b) stateFlow.getValue();
                    }
                    if ((j10 & 1568) != 0) {
                        if (workspaceViewModel != null) {
                            mutableLiveData = workspaceViewModel.R0;
                        } else {
                            mutableLiveData = null;
                        }
                        updateLiveDataRegistration(5, mutableLiveData);
                        if (mutableLiveData != null) {
                            fVar3 = (mm.f) mutableLiveData.getValue();
                        }
                    } else {
                        bVar2 = bVar2;
                    }
                    f10 = fSafeUnbox2;
                    rVar = rVar2;
                    i6 = iF;
                    f11 = fSafeUnbox3;
                    bVar = bVar2;
                    f12 = fSafeUnbox;
                    fVar = fVar3;
                } else {
                    rVar2 = rVar2;
                }
                bVar2 = null;
                if ((j10 & 1568) != 0) {
                    if (workspaceViewModel != null) {
                        mutableLiveData = workspaceViewModel.R0;
                    } else {
                        mutableLiveData = null;
                    }
                    updateLiveDataRegistration(5, mutableLiveData);
                    if (mutableLiveData != null) {
                        fVar3 = (mm.f) mutableLiveData.getValue();
                    }
                } else {
                    bVar2 = bVar2;
                }
                f10 = fSafeUnbox2;
                rVar = rVar2;
                i6 = iF;
                f11 = fSafeUnbox3;
                bVar = bVar2;
                f12 = fSafeUnbox;
                fVar = fVar3;
            } else {
                rVar2 = null;
            }
            if ((j10 & 1538) != 0) {
                if (workspaceViewModel != null) {
                    sVar = workspaceViewModel.X;
                } else {
                    sVar = null;
                }
                if (sVar != null) {
                    stateFlow = sVar.f17051o;
                } else {
                    stateFlow = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 1, stateFlow);
                if (stateFlow != null) {
                    bVar2 = (lf.b) stateFlow.getValue();
                }
                if ((j10 & 1568) != 0) {
                    if (workspaceViewModel != null) {
                        mutableLiveData = workspaceViewModel.R0;
                    } else {
                        mutableLiveData = null;
                    }
                    updateLiveDataRegistration(5, mutableLiveData);
                    if (mutableLiveData != null) {
                        fVar3 = (mm.f) mutableLiveData.getValue();
                    }
                } else {
                    bVar2 = bVar2;
                }
                f10 = fSafeUnbox2;
                rVar = rVar2;
                i6 = iF;
                f11 = fSafeUnbox3;
                bVar = bVar2;
                f12 = fSafeUnbox;
                fVar = fVar3;
            } else {
                rVar2 = rVar2;
            }
            bVar2 = null;
            if ((j10 & 1568) != 0) {
                if (workspaceViewModel != null) {
                    mutableLiveData = workspaceViewModel.R0;
                } else {
                    mutableLiveData = null;
                }
                updateLiveDataRegistration(5, mutableLiveData);
                if (mutableLiveData != null) {
                    fVar3 = (mm.f) mutableLiveData.getValue();
                }
            } else {
                bVar2 = bVar2;
            }
            f10 = fSafeUnbox2;
            rVar = rVar2;
            i6 = iF;
            f11 = fSafeUnbox3;
            bVar = bVar2;
            f12 = fSafeUnbox;
            fVar = fVar3;
        } else {
            bVar = null;
            fVar = null;
            rVar = null;
            f10 = 0.0f;
            f11 = 0.0f;
            i6 = 0;
            f12 = 0.0f;
        }
        if ((j10 & 1537) != 0) {
            fVar2 = fVar;
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f16507m.setScaleX(f12);
                this.f16507m.setScaleY(f12);
            }
        } else {
            fVar2 = fVar;
        }
        if ((j10 & 1540) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f16507m.setTranslationY(f10);
        }
        if ((j10 & 1544) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f16507m.setTranslationX(f11);
        }
        if (j11 != 0) {
            this.f16507m.setCellType(aVar);
        }
        if ((1536 & j10) != 0) {
            this.f16507m.setViewModel(workspaceViewModel);
        }
        if (j12 != 0) {
            this.f16507m.setFrvModel(workspaceFastRecyclerViewModel);
        }
        if ((j10 & 1552) != 0) {
            this.f16507m.setLayoutInfo(rVar);
            BindingAdapters.setLayoutSize(this.f16502e, i6);
        }
        if ((1538 & j10) != 0) {
            this.f16507m.setCellLayoutInfo(bVar);
        }
        if ((j10 & 1568) != 0) {
            this.f16507m.setLayoutUpdateProgress(fVar2);
        }
        if (j13 != 0) {
            this.f16507m.setOnCellLayoutClickListener(onClickListener);
        }
    }

    @Override // kf.i
    public final void f(WorkspaceViewModel workspaceViewModel) {
        this.f16503h = workspaceViewModel;
        synchronized (this) {
            this.f16508n |= 512;
        }
        notifyPropertyChanged(65);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f16508n != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f16508n = QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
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
                this.f16508n |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f16508n |= 2;
            }
            return true;
        }
        if (i6 == 2) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f16508n |= 4;
            }
            return true;
        }
        if (i6 == 3) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f16508n |= 8;
            }
            return true;
        }
        if (i6 == 4) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f16508n |= 16;
            }
            return true;
        }
        if (i6 != 5) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f16508n |= 32;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (11 == i6) {
            c((of.a) obj);
        } else if (26 == i6) {
            d((WorkspaceFastRecyclerViewModel) obj);
        } else if (46 == i6) {
            e((View.OnClickListener) obj);
        } else {
            if (65 != i6) {
                return false;
            }
            f((WorkspaceViewModel) obj);
        }
        return true;
    }
}
