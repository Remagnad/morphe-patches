package kf;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.pagereorder.PageReorder;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayoutContainer;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import lf.r;
import lf.s;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends k {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f16518s;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final WorkspaceCellLayoutContainer f16519p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final FrameLayout f16520q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f16521r;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(4);
        f16518s = includedLayouts;
        includedLayouts.setIncludes(1, new String[]{"delete_page_layout"}, new int[]{3}, new int[]{R.layout.delete_page_layout});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public l(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 4, f16518s, (SparseIntArray) null);
        super(dataBindingComponent, view, (a) objArrMapBindings[3], (WorkspaceCellLayout) objArrMapBindings[2]);
        this.f16521r = -1L;
        setContainedBinding(this.f16510e);
        WorkspaceCellLayoutContainer workspaceCellLayoutContainer = (WorkspaceCellLayoutContainer) objArrMapBindings[0];
        this.f16519p = workspaceCellLayoutContainer;
        workspaceCellLayoutContainer.setTag(null);
        FrameLayout frameLayout = (FrameLayout) objArrMapBindings[1];
        this.f16520q = frameLayout;
        frameLayout.setTag(null);
        this.f16511h.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // kf.k
    public final void c(of.a aVar) {
        this.f16515l = aVar;
        synchronized (this) {
            this.f16521r |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
        }
        notifyPropertyChanged(11);
        super.requestRebind();
    }

    @Override // kf.k
    public final void d(WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel) {
        this.f16513j = workspaceFastRecyclerViewModel;
        synchronized (this) {
            this.f16521r |= 4096;
        }
        notifyPropertyChanged(26);
        super.requestRebind();
    }

    @Override // kf.k
    public final void e(WorkspaceViewModel workspaceViewModel) {
        this.f16512i = workspaceViewModel;
        synchronized (this) {
            this.f16521r |= QuickStepContract.SYSUI_STATE_DIALOG_SHOWING;
        }
        notifyPropertyChanged(65);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:38:0x0094  */
    /* JADX WARN: Code duplicated, block: B:50:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:59:0x00d1  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float fSafeUnbox;
        float fSafeUnbox2;
        float f10;
        int iSafeUnbox;
        int iSafeUnbox2;
        r rVar;
        lf.b bVar;
        mm.f fVar;
        int i6;
        synchronized (this) {
            j10 = this.f16521r;
            this.f16521r = 0L;
        }
        of.a aVar = this.f16515l;
        WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel = this.f16513j;
        WorkspaceViewModel workspaceViewModel = this.f16512i;
        long j11 = 132096 & j10;
        long j12 = 135168 & j10;
        float fSafeUnbox3 = 0.0f;
        if ((164287 & j10) != 0) {
            if ((j10 & 163841) != 0) {
                MutableStateFlow mutableStateFlow = workspaceViewModel != null ? workspaceViewModel.f7616s0 : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 0, mutableStateFlow);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Float) mutableStateFlow.getValue() : null);
            } else {
                fSafeUnbox2 = 0.0f;
            }
            if ((j10 & 163842) != 0) {
                MutableLiveData mutableLiveData = workspaceViewModel != null ? workspaceViewModel.f7579e1 : null;
                updateLiveDataRegistration(1, mutableLiveData);
                iSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Integer) mutableLiveData.getValue() : null);
            } else {
                iSafeUnbox2 = 0;
            }
            if ((j10 & 163848) == 0) {
                rVar = null;
            } else {
                StateFlow stateFlowW = workspaceViewModel != null ? workspaceViewModel.W() : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 3, stateFlowW);
                if (stateFlowW != null) {
                    rVar = (r) stateFlowW.getValue();
                } else {
                    rVar = null;
                }
            }
            if ((j10 & 163844) == 0) {
                bVar = null;
            } else {
                s sVar = workspaceViewModel != null ? workspaceViewModel.X : null;
                StateFlow stateFlow = sVar != null ? sVar.f17051o : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 2, stateFlow);
                if (stateFlow != null) {
                    bVar = (lf.b) stateFlow.getValue();
                } else {
                    bVar = null;
                }
            }
            if ((j10 & 163856) == 0) {
                fVar = null;
            } else {
                MutableLiveData mutableLiveData2 = workspaceViewModel != null ? workspaceViewModel.R0 : null;
                updateLiveDataRegistration(4, mutableLiveData2);
                if (mutableLiveData2 != null) {
                    fVar = (mm.f) mutableLiveData2.getValue();
                } else {
                    fVar = null;
                }
            }
            if ((j10 & 163872) != 0) {
                MutableStateFlow mutableStateFlow2 = workspaceViewModel != null ? workspaceViewModel.f7632y0 : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 5, mutableStateFlow2);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableStateFlow2 != null ? (Float) mutableStateFlow2.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 163968) != 0) {
                MutableStateFlow mutableStateFlow3 = workspaceViewModel != null ? workspaceViewModel.E0 : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 7, mutableStateFlow3);
                fSafeUnbox3 = ViewDataBinding.safeUnbox(mutableStateFlow3 != null ? (Float) mutableStateFlow3.getValue() : null);
            }
            if ((j10 & 164096) != 0) {
                MutableStateFlow mutableStateFlow4 = workspaceViewModel != null ? workspaceViewModel.O0 : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 8, mutableStateFlow4);
                iSafeUnbox = ViewDataBinding.safeUnbox(mutableStateFlow4 != null ? (Integer) mutableStateFlow4.getValue() : null);
                f10 = fSafeUnbox3;
            } else {
                f10 = fSafeUnbox3;
                iSafeUnbox = 0;
            }
        } else {
            fSafeUnbox = 0.0f;
            fSafeUnbox2 = 0.0f;
            f10 = 0.0f;
            iSafeUnbox = 0;
            iSafeUnbox2 = 0;
            rVar = null;
            bVar = null;
            fVar = null;
        }
        int i10 = iSafeUnbox2;
        if ((j10 & 163841) != 0) {
            i6 = iSafeUnbox;
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f16519p.setScaleX(fSafeUnbox2);
                this.f16519p.setScaleY(fSafeUnbox2);
            }
        } else {
            i6 = iSafeUnbox;
        }
        if ((j10 & 163872) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f16519p.setTranslationY(fSafeUnbox);
        }
        if ((j10 & 163968) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f16519p.setTranslationX(f10);
        }
        if (j11 != 0) {
            this.f16519p.setCellType(aVar);
        }
        if ((163840 & j10) != 0) {
            this.f16519p.setViewModel(workspaceViewModel);
        }
        if (j12 != 0) {
            this.f16519p.setFrvModel(workspaceFastRecyclerViewModel);
        }
        if ((j10 & 163848) != 0) {
            this.f16519p.setLayoutInfo(rVar);
        }
        if ((163844 & j10) != 0) {
            this.f16519p.setCellLayoutInfo(bVar);
        }
        if ((163856 & j10) != 0) {
            this.f16519p.setLayoutUpdateProgress(fVar);
        }
        if ((164096 & j10) != 0) {
            BindingAdapters.setLayoutHeight(this.f16520q, i6);
        }
        if ((j10 & 163842) != 0) {
            BindingAdapters.setEditGuideVisible(this.f16511h, i10);
        }
        ViewDataBinding.executeBindingsOn(this.f16510e);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f16521r != 0) {
                return true;
            }
            return this.f16510e.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f16521r = QuickStepContract.SYSUI_STATE_ALLOW_GESTURE_IGNORING_BAR_VISIBILITY;
        }
        this.f16510e.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        switch (i6) {
            case 0:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16521r |= 1;
                    break;
                }
                return true;
            case 1:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16521r |= 2;
                    break;
                }
                return true;
            case 2:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16521r |= 4;
                    break;
                }
                return true;
            case 3:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16521r |= 8;
                    break;
                }
                return true;
            case 4:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16521r |= 16;
                    break;
                }
                return true;
            case 5:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16521r |= 32;
                    break;
                }
                return true;
            case 6:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16521r |= 64;
                    break;
                }
                return true;
            case 7:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16521r |= 128;
                    break;
                }
                return true;
            case 8:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16521r |= 256;
                    break;
                }
                return true;
            default:
                return false;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f16510e.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (10 == i6) {
        } else if (11 == i6) {
            c((of.a) obj);
        } else if (51 == i6) {
            this.f16517n = (HoneyPot) obj;
        } else if (26 == i6) {
            d((WorkspaceFastRecyclerViewModel) obj);
        } else if (68 == i6) {
        } else if (50 == i6) {
            this.f16514k = (PageReorder) obj;
        } else if (65 == i6) {
            e((WorkspaceViewModel) obj);
        } else {
            if (49 != i6) {
                return false;
            }
            this.f16516m = (Integer) obj;
        }
        return true;
    }
}
