package ec;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatContainer;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f9668j;

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (HotseatContainer) objArrMapBindings[0], (HotseatCellLayout) objArrMapBindings[1]);
        this.f9668j = -1L;
        this.f9665e.setTag(null);
        this.f9666h.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ec.a
    public final void c(HotseatViewModel hotseatViewModel) {
        this.f9667i = hotseatViewModel;
        synchronized (this) {
            this.f9668j |= 256;
        }
        notifyPropertyChanged(65);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0146 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:106:0x0153  */
    /* JADX WARN: Code duplicated, block: B:109:0x015b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:110:0x015d  */
    /* JADX WARN: Code duplicated, block: B:111:0x0160  */
    /* JADX WARN: Code duplicated, block: B:113:0x0163 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:114:0x0165  */
    /* JADX WARN: Code duplicated, block: B:115:0x016a  */
    /* JADX WARN: Code duplicated, block: B:116:0x016d  */
    /* JADX WARN: Code duplicated, block: B:119:0x0176 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:120:0x0178  */
    /* JADX WARN: Code duplicated, block: B:121:0x017b  */
    /* JADX WARN: Code duplicated, block: B:124:0x0183  */
    /* JADX WARN: Code duplicated, block: B:126:0x0190  */
    /* JADX WARN: Code duplicated, block: B:78:0x010c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:79:0x010e  */
    /* JADX WARN: Code duplicated, block: B:80:0x0111  */
    /* JADX WARN: Code duplicated, block: B:83:0x0119  */
    /* JADX WARN: Code duplicated, block: B:84:0x0120  */
    /* JADX WARN: Code duplicated, block: B:87:0x012a  */
    /* JADX WARN: Code duplicated, block: B:88:0x012d  */
    /* JADX WARN: Code duplicated, block: B:90:0x0131 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:91:0x0133  */
    /* JADX WARN: Code duplicated, block: B:92:0x0136  */
    /* JADX WARN: Code duplicated, block: B:96:0x013c  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        fc.l lVar;
        FolderStyle folderStyle;
        float fSafeUnbox;
        float fSafeUnbox2;
        int iSafeUnbox;
        boolean z2;
        int iSafeUnbox2;
        int iSafeUnbox3;
        int iSafeUnbox4;
        float fSafeUnbox3;
        int i6;
        int i10;
        long j11;
        long j12;
        MutableStateFlow mutableStateFlow;
        MutableLiveData mutableLiveData;
        Float f10;
        boolean z3;
        long j13;
        synchronized (this) {
            j10 = this.f9668j;
            this.f9668j = 0L;
        }
        HotseatViewModel hotseatViewModel = this.f9667i;
        if ((1023 & j10) != 0) {
            if ((j10 & 769) != 0) {
                MutableStateFlow mutableStateFlow2 = hotseatViewModel != null ? hotseatViewModel.f7016w0 : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 0, mutableStateFlow2);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableStateFlow2 != null ? (Float) mutableStateFlow2.getValue() : null);
            } else {
                fSafeUnbox2 = 0.0f;
            }
            if ((j10 & 942) != 0) {
                StateFlow stateFlowK = hotseatViewModel != null ? hotseatViewModel.K() : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 1, stateFlowK);
                fc.m mVar = stateFlowK != null ? (fc.m) stateFlowK.getValue() : null;
                lVar = mVar != null ? mVar.f11010h : null;
                if ((j10 & 774) != 0) {
                    MutableStateFlow mutableStateFlowC = lVar != null ? lVar.c() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 2, mutableStateFlowC);
                    iSafeUnbox = ViewDataBinding.safeUnbox(mutableStateFlowC != null ? (Integer) mutableStateFlowC.getValue() : null);
                } else {
                    iSafeUnbox = 0;
                }
                if ((j10 & 778) != 0) {
                    MutableStateFlow mutableStateFlowB = lVar != null ? lVar.b() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 3, mutableStateFlowB);
                    iSafeUnbox2 = ViewDataBinding.safeUnbox(mutableStateFlowB != null ? (Integer) mutableStateFlowB.getValue() : null);
                } else {
                    iSafeUnbox2 = 0;
                }
                if ((j10 & 802) != 0) {
                    MutableStateFlow mutableStateFlowE = lVar != null ? lVar.e() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 5, mutableStateFlowE);
                    iSafeUnbox3 = ViewDataBinding.safeUnbox(mutableStateFlowE != null ? (Integer) mutableStateFlowE.getValue() : null);
                } else {
                    iSafeUnbox3 = 0;
                }
                if ((j10 & 898) != 0) {
                    MutableStateFlow mutableStateFlowD = lVar != null ? lVar.d() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 7, mutableStateFlowD);
                    iSafeUnbox4 = ViewDataBinding.safeUnbox(mutableStateFlowD != null ? (Integer) mutableStateFlowD.getValue() : null);
                }
                j11 = j10 & 784;
                if (j11 != 0) {
                    if (hotseatViewModel != null) {
                        mutableLiveData = hotseatViewModel.V;
                    } else {
                        mutableLiveData = null;
                    }
                    i6 = 4;
                    updateLiveDataRegistration(4, mutableLiveData);
                    if (mutableLiveData != null) {
                        f10 = (Float) mutableLiveData.getValue();
                    } else {
                        f10 = null;
                    }
                    fSafeUnbox3 = ViewDataBinding.safeUnbox(f10);
                    if (fSafeUnbox3 == 0.0f) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    if (j11 != 0) {
                        if (z3) {
                            j13 = QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                        } else {
                            j13 = 4096;
                        }
                        j10 |= j13;
                    }
                    if (!z3) {
                    }
                    if ((j10 & 768) != 0 || hotseatViewModel == null) {
                        folderStyle = null;
                    } else {
                        folderStyle = hotseatViewModel.folderStyle;
                        if (folderStyle == null) {
                            gi.k.Z("folderStyle");
                            throw null;
                        }
                    }
                    j12 = j10 & 770;
                    if (j12 != 0) {
                        if (hotseatViewModel != null) {
                            z2 = hotseatViewModel.X;
                        } else {
                            z2 = false;
                        }
                        if (j12 != 0) {
                            if (z2) {
                                j10 |= QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                            } else {
                                j10 |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                            }
                        }
                    } else {
                        z2 = false;
                    }
                    if ((j10 & 832) != 0) {
                        if (hotseatViewModel != null) {
                            mutableStateFlow = hotseatViewModel.f7020y0;
                        } else {
                            mutableStateFlow = null;
                        }
                        ViewDataBindingKtx.updateStateFlowRegistration(this, 6, mutableStateFlow);
                        fSafeUnbox = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Float) mutableStateFlow.getValue() : null);
                    } else {
                        fSafeUnbox = 0.0f;
                    }
                } else {
                    fSafeUnbox3 = 0.0f;
                }
                i6 = 0;
                if ((j10 & 768) != 0) {
                    folderStyle = null;
                } else {
                    folderStyle = null;
                }
                j12 = j10 & 770;
                if (j12 != 0) {
                    if (hotseatViewModel != null) {
                        z2 = hotseatViewModel.X;
                    } else {
                        z2 = false;
                    }
                    if (j12 != 0) {
                        if (z2) {
                            j10 |= QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                        } else {
                            j10 |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                        }
                    }
                } else {
                    z2 = false;
                }
                if ((j10 & 832) != 0) {
                    if (hotseatViewModel != null) {
                        mutableStateFlow = hotseatViewModel.f7020y0;
                    } else {
                        mutableStateFlow = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 6, mutableStateFlow);
                    fSafeUnbox = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Float) mutableStateFlow.getValue() : null);
                } else {
                    fSafeUnbox = 0.0f;
                }
            } else {
                lVar = null;
                iSafeUnbox = 0;
                iSafeUnbox2 = 0;
                iSafeUnbox3 = 0;
            }
            iSafeUnbox4 = 0;
            j11 = j10 & 784;
            if (j11 != 0) {
                if (hotseatViewModel != null) {
                    mutableLiveData = hotseatViewModel.V;
                } else {
                    mutableLiveData = null;
                }
                i6 = 4;
                updateLiveDataRegistration(4, mutableLiveData);
                if (mutableLiveData != null) {
                    f10 = (Float) mutableLiveData.getValue();
                } else {
                    f10 = null;
                }
                fSafeUnbox3 = ViewDataBinding.safeUnbox(f10);
                if (fSafeUnbox3 == 0.0f) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                if (j11 != 0) {
                    if (z3) {
                        j13 = QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                    } else {
                        j13 = 4096;
                    }
                    j10 |= j13;
                }
                if (!z3) {
                }
                if ((j10 & 768) != 0) {
                    folderStyle = null;
                } else {
                    folderStyle = null;
                }
                j12 = j10 & 770;
                if (j12 != 0) {
                    if (hotseatViewModel != null) {
                        z2 = hotseatViewModel.X;
                    } else {
                        z2 = false;
                    }
                    if (j12 != 0) {
                        if (z2) {
                            j10 |= QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                        } else {
                            j10 |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                        }
                    }
                } else {
                    z2 = false;
                }
                if ((j10 & 832) != 0) {
                    if (hotseatViewModel != null) {
                        mutableStateFlow = hotseatViewModel.f7020y0;
                    } else {
                        mutableStateFlow = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 6, mutableStateFlow);
                    fSafeUnbox = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Float) mutableStateFlow.getValue() : null);
                } else {
                    fSafeUnbox = 0.0f;
                }
            } else {
                fSafeUnbox3 = 0.0f;
            }
            i6 = 0;
            if ((j10 & 768) != 0) {
                folderStyle = null;
            } else {
                folderStyle = null;
            }
            j12 = j10 & 770;
            if (j12 != 0) {
                if (hotseatViewModel != null) {
                    z2 = hotseatViewModel.X;
                } else {
                    z2 = false;
                }
                if (j12 != 0) {
                    if (z2) {
                        j10 |= QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                    } else {
                        j10 |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                    }
                }
            } else {
                z2 = false;
            }
            if ((j10 & 832) != 0) {
                if (hotseatViewModel != null) {
                    mutableStateFlow = hotseatViewModel.f7020y0;
                } else {
                    mutableStateFlow = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 6, mutableStateFlow);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Float) mutableStateFlow.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
        } else {
            lVar = null;
            folderStyle = null;
            fSafeUnbox = 0.0f;
            fSafeUnbox2 = 0.0f;
            iSafeUnbox = 0;
            z2 = false;
            iSafeUnbox2 = 0;
            iSafeUnbox3 = 0;
            iSafeUnbox4 = 0;
            fSafeUnbox3 = 0.0f;
            i6 = 0;
        }
        int iIntValue = ((j10 & QuickStepContract.SYSUI_STATE_SEARCH_DISABLED) == 0 || lVar == null) ? 0 : ((Number) lVar.f10999e.getValue()).intValue();
        long j14 = j10 & 770;
        if (j14 != 0) {
            i10 = z2 ? 0 : iIntValue;
        } else {
            i10 = 0;
        }
        if ((j10 & 774) != 0) {
            ViewBindingAdapter.setPaddingLeft(this.f9665e, iSafeUnbox);
        }
        if ((802 & j10) != 0) {
            ViewBindingAdapter.setPaddingTop(this.f9665e, iSafeUnbox3);
        }
        if ((898 & j10) != 0) {
            ViewBindingAdapter.setPaddingRight(this.f9665e, iSafeUnbox4);
        }
        if ((778 & j10) != 0) {
            ViewBindingAdapter.setPaddingBottom(this.f9665e, iSafeUnbox2);
        }
        if ((j10 & 784) != 0) {
            this.f9665e.setVisibility(i6);
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f9666h.setAlpha(fSafeUnbox3);
            }
        }
        if (j14 != 0) {
            BindingAdapters.setLayoutMarginTop(this.f9665e, i10);
        }
        if ((j10 & 769) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f9665e.setScaleX(fSafeUnbox2);
            this.f9665e.setScaleY(fSafeUnbox2);
        }
        if ((832 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f9665e.setTranslationY(fSafeUnbox);
        }
        if ((j10 & 768) != 0) {
            HotseatCellLayout hotseatCellLayout = this.f9666h;
            gi.k.m(hotseatCellLayout, "<this>");
            gi.k.m(folderStyle, "folderStyle");
            hotseatCellLayout.setFolderStyle(folderStyle);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9668j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9668j = 512L;
        }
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
                    this.f9668j |= 1;
                    break;
                }
                return true;
            case 1:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f9668j |= 2;
                    break;
                }
                return true;
            case 2:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f9668j |= 4;
                    break;
                }
                return true;
            case 3:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f9668j |= 8;
                    break;
                }
                return true;
            case 4:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f9668j |= 16;
                    break;
                }
                return true;
            case 5:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f9668j |= 32;
                    break;
                }
                return true;
            case 6:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f9668j |= 64;
                    break;
                }
                return true;
            case 7:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f9668j |= 128;
                    break;
                }
                return true;
            default:
                return false;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (65 != i6) {
            return false;
        }
        c((HotseatViewModel) obj);
        return true;
    }
}
