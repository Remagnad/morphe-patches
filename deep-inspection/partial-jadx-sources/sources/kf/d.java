package kf;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.google.android.material.datepicker.s;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneEditPage;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayoutContainer;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import lf.r;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c implements nf.a {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f16481p;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final WorkspaceCellLayoutContainer f16482m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final s f16483n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f16484o;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(3);
        f16481p = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"minus_one_switch"}, new int[]{2}, new int[]{R.layout.minus_one_switch});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public d(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, f16481p, (SparseIntArray) null);
        super(dataBindingComponent, view, (MinusOneEditPage) objArrMapBindings[1], (g) objArrMapBindings[2]);
        this.f16484o = -1L;
        WorkspaceCellLayoutContainer workspaceCellLayoutContainer = (WorkspaceCellLayoutContainer) objArrMapBindings[0];
        this.f16482m = workspaceCellLayoutContainer;
        workspaceCellLayoutContainer.setTag(null);
        this.f16476e.setTag(null);
        setContainedBinding(this.f16477h);
        setRootTag(view);
        this.f16483n = new s(1, 7, this);
        invalidateAll();
    }

    @Override // nf.a
    public final void _internalCallbackOnClick(int i6, View view) {
        WorkspaceViewModel workspaceViewModel = this.f16478i;
        if (workspaceViewModel != null) {
            workspaceViewModel.O0();
        }
    }

    @Override // kf.c
    public final void c(of.a aVar) {
        this.f16480k = aVar;
        synchronized (this) {
            this.f16484o |= 256;
        }
        notifyPropertyChanged(11);
        super.requestRebind();
    }

    @Override // kf.c
    public final void d(WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel) {
        this.f16479j = workspaceFastRecyclerViewModel;
        synchronized (this) {
            this.f16484o |= 512;
        }
        notifyPropertyChanged(26);
        super.requestRebind();
    }

    @Override // kf.c
    public final void e(WorkspaceViewModel workspaceViewModel) {
        this.f16478i = workspaceViewModel;
        synchronized (this) {
            this.f16484o |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
        }
        notifyPropertyChanged(65);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:34:0x008f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:35:0x0091  */
    /* JADX WARN: Code duplicated, block: B:36:0x0094  */
    /* JADX WARN: Code duplicated, block: B:38:0x0098  */
    /* JADX WARN: Code duplicated, block: B:39:0x009b  */
    /* JADX WARN: Code duplicated, block: B:42:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:43:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:46:0x00b2 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:47:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:48:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:51:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:52:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:55:0x00d0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:56:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:57:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:60:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:61:0x00e4  */
    /* JADX WARN: Code duplicated, block: B:63:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:66:0x00f4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:67:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:68:0x00f9  */
    /* JADX WARN: Code duplicated, block: B:71:0x0101  */
    /* JADX WARN: Code duplicated, block: B:72:0x0108  */
    /* JADX WARN: Code duplicated, block: B:74:0x010f  */
    /* JADX WARN: Code duplicated, block: B:77:0x0118 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:78:0x011a  */
    /* JADX WARN: Code duplicated, block: B:79:0x011f  */
    /* JADX WARN: Code duplicated, block: B:82:0x0129  */
    /* JADX WARN: Code duplicated, block: B:84:0x0136  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        r rVar;
        lf.b bVar;
        mm.f fVar;
        int i6;
        float fSafeUnbox;
        float f10;
        int i10;
        float f11;
        float fSafeUnbox2;
        int i11;
        float fSafeUnbox3;
        r rVar2;
        r rVar3;
        int iO;
        int i12;
        lf.b bVar2;
        mm.f fVar2;
        float fSafeUnbox4;
        MutableStateFlow mutableStateFlow;
        MutableStateFlow mutableStateFlow2;
        Float f12;
        MutableStateFlow mutableStateFlow3;
        Float f13;
        MutableLiveData mutableLiveData;
        lf.s sVar;
        StateFlow stateFlow;
        synchronized (this) {
            j10 = this.f16484o;
            this.f16484o = 0L;
        }
        of.a aVar = this.f16480k;
        WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel = this.f16479j;
        WorkspaceViewModel workspaceViewModel = this.f16478i;
        long j11 = 2304 & j10;
        long j12 = 2560 & j10;
        if ((3295 & j10) != 0) {
            if ((j10 & 3073) != 0) {
                MutableStateFlow mutableStateFlow4 = workspaceViewModel != null ? workspaceViewModel.f7616s0 : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 0, mutableStateFlow4);
                fSafeUnbox3 = ViewDataBinding.safeUnbox(mutableStateFlow4 != null ? (Float) mutableStateFlow4.getValue() : null);
            } else {
                fSafeUnbox3 = 0.0f;
            }
            if ((j10 & 3076) != 0) {
                StateFlow stateFlowW = workspaceViewModel != null ? workspaceViewModel.W() : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 2, stateFlowW);
                rVar2 = stateFlowW != null ? (r) stateFlowW.getValue() : null;
                if (rVar2 != null) {
                    int iP = rVar2.p();
                    rVar3 = rVar2;
                    iO = rVar2.o();
                    i12 = iP;
                }
                if ((j10 & 3074) == 0) {
                    bVar2 = null;
                } else {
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
                    } else {
                        bVar2 = null;
                    }
                }
                if ((j10 & 3080) == 0) {
                    fVar2 = null;
                } else {
                    if (workspaceViewModel != null) {
                        mutableLiveData = workspaceViewModel.R0;
                    } else {
                        mutableLiveData = null;
                    }
                    updateLiveDataRegistration(3, mutableLiveData);
                    if (mutableLiveData != null) {
                        fVar2 = (mm.f) mutableLiveData.getValue();
                    } else {
                        fVar2 = null;
                    }
                }
                if ((j10 & 3088) != 0) {
                    if (workspaceViewModel != null) {
                        mutableStateFlow3 = workspaceViewModel.I0;
                    } else {
                        mutableStateFlow3 = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 4, mutableStateFlow3);
                    if (mutableStateFlow3 != null) {
                        f13 = (Float) mutableStateFlow3.getValue();
                    } else {
                        f13 = null;
                    }
                    fSafeUnbox2 = ViewDataBinding.safeUnbox(f13);
                } else {
                    fSafeUnbox2 = 0.0f;
                }
                if ((j10 & 3136) != 0) {
                    if (workspaceViewModel != null) {
                        mutableStateFlow2 = workspaceViewModel.f7632y0;
                    } else {
                        mutableStateFlow2 = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 6, mutableStateFlow2);
                    if (mutableStateFlow2 != null) {
                        f12 = (Float) mutableStateFlow2.getValue();
                    } else {
                        f12 = null;
                    }
                    fSafeUnbox = ViewDataBinding.safeUnbox(f12);
                } else {
                    fSafeUnbox = 0.0f;
                }
                if ((j10 & 3200) != 0) {
                    if (workspaceViewModel != null) {
                        mutableStateFlow = workspaceViewModel.E0;
                    } else {
                        mutableStateFlow = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 7, mutableStateFlow);
                    fSafeUnbox4 = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Float) mutableStateFlow.getValue() : null);
                } else {
                    fSafeUnbox2 = fSafeUnbox2;
                    fSafeUnbox4 = 0.0f;
                }
                fVar = fVar2;
                bVar = bVar2;
                rVar = rVar3;
                f11 = fSafeUnbox3;
                f10 = fSafeUnbox4;
                i6 = iO;
                i10 = i12;
            } else {
                rVar2 = null;
            }
            rVar3 = rVar2;
            iO = 0;
            i12 = 0;
            if ((j10 & 3074) == 0) {
                bVar2 = null;
            } else {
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
                } else {
                    bVar2 = null;
                }
            }
            if ((j10 & 3080) == 0) {
                fVar2 = null;
            } else {
                if (workspaceViewModel != null) {
                    mutableLiveData = workspaceViewModel.R0;
                } else {
                    mutableLiveData = null;
                }
                updateLiveDataRegistration(3, mutableLiveData);
                if (mutableLiveData != null) {
                    fVar2 = (mm.f) mutableLiveData.getValue();
                } else {
                    fVar2 = null;
                }
            }
            if ((j10 & 3088) != 0) {
                if (workspaceViewModel != null) {
                    mutableStateFlow3 = workspaceViewModel.I0;
                } else {
                    mutableStateFlow3 = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 4, mutableStateFlow3);
                if (mutableStateFlow3 != null) {
                    f13 = (Float) mutableStateFlow3.getValue();
                } else {
                    f13 = null;
                }
                fSafeUnbox2 = ViewDataBinding.safeUnbox(f13);
            } else {
                fSafeUnbox2 = 0.0f;
            }
            if ((j10 & 3136) != 0) {
                if (workspaceViewModel != null) {
                    mutableStateFlow2 = workspaceViewModel.f7632y0;
                } else {
                    mutableStateFlow2 = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 6, mutableStateFlow2);
                if (mutableStateFlow2 != null) {
                    f12 = (Float) mutableStateFlow2.getValue();
                } else {
                    f12 = null;
                }
                fSafeUnbox = ViewDataBinding.safeUnbox(f12);
            } else {
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 3200) != 0) {
                if (workspaceViewModel != null) {
                    mutableStateFlow = workspaceViewModel.E0;
                } else {
                    mutableStateFlow = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 7, mutableStateFlow);
                fSafeUnbox4 = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Float) mutableStateFlow.getValue() : null);
            } else {
                fSafeUnbox2 = fSafeUnbox2;
                fSafeUnbox4 = 0.0f;
            }
            fVar = fVar2;
            bVar = bVar2;
            rVar = rVar3;
            f11 = fSafeUnbox3;
            f10 = fSafeUnbox4;
            i6 = iO;
            i10 = i12;
        } else {
            rVar = null;
            bVar = null;
            fVar = null;
            i6 = 0;
            fSafeUnbox = 0.0f;
            f10 = 0.0f;
            i10 = 0;
            f11 = 0.0f;
            fSafeUnbox2 = 0.0f;
        }
        lf.b bVar3 = bVar;
        if ((j10 & 3073) != 0) {
            i11 = i10;
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f16482m.setScaleX(f11);
                this.f16482m.setScaleY(f11);
            }
        } else {
            i11 = i10;
        }
        if ((j10 & 3136) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f16482m.setTranslationY(fSafeUnbox);
        }
        if ((j10 & 3200) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f16482m.setTranslationX(f10);
        }
        if (j11 != 0) {
            this.f16482m.setCellType(aVar);
        }
        if ((3072 & j10) != 0) {
            this.f16482m.setViewModel(workspaceViewModel);
            this.f16477h.c(workspaceViewModel);
        }
        if (j12 != 0) {
            this.f16482m.setFrvModel(workspaceFastRecyclerViewModel);
        }
        if ((3080 & j10) != 0) {
            this.f16482m.setLayoutUpdateProgress(fVar);
        }
        if ((j10 & 3076) != 0) {
            this.f16482m.setLayoutInfo(rVar);
            this.f16476e.setOrientation(i6);
            BindingAdapters.setLayoutMarginHorizontal(this.f16476e, i11);
        }
        if ((3074 & j10) != 0) {
            this.f16482m.setCellLayoutInfo(bVar3);
        }
        if ((QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED & j10) != 0) {
            this.f16476e.setOnClickListener(this.f16483n);
        }
        if ((j10 & 3088) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f16477h.getRoot().setAlpha(fSafeUnbox2);
        }
        ViewDataBinding.executeBindingsOn(this.f16477h);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f16484o != 0) {
                return true;
            }
            return this.f16477h.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f16484o = QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
        }
        this.f16477h.invalidateAll();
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
                    this.f16484o |= 1;
                    break;
                }
                return true;
            case 1:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16484o |= 2;
                    break;
                }
                return true;
            case 2:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16484o |= 4;
                    break;
                }
                return true;
            case 3:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16484o |= 8;
                    break;
                }
                return true;
            case 4:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16484o |= 16;
                    break;
                }
                return true;
            case 5:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16484o |= 32;
                    break;
                }
                return true;
            case 6:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16484o |= 64;
                    break;
                }
                return true;
            case 7:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16484o |= 128;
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
        this.f16477h.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (11 == i6) {
            c((of.a) obj);
        } else if (26 == i6) {
            d((WorkspaceFastRecyclerViewModel) obj);
        } else {
            if (65 != i6) {
                return false;
            }
            e((WorkspaceViewModel) obj);
        }
        return true;
    }
}
