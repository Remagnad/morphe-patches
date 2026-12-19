package ga;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistCellLayout;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistCellLayoutContainer;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ApplistCellLayoutContainer f12088j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f12089k;

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (ApplistCellLayout) objArrMapBindings[1]);
        this.f12089k = -1L;
        this.f12086e.setTag(null);
        ApplistCellLayoutContainer applistCellLayoutContainer = (ApplistCellLayoutContainer) objArrMapBindings[0];
        this.f12088j = applistCellLayoutContainer;
        applistCellLayoutContainer.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ga.a
    public final void c(ApplistViewModel applistViewModel) {
        this.f12087h = applistViewModel;
        synchronized (this) {
            this.f12089k |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
        }
        notifyPropertyChanged(65);
        super.requestRebind();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float f10;
        float fSafeUnbox;
        int iSafeUnbox;
        int iSafeUnbox2;
        float f11;
        int iSafeUnbox3;
        int iSafeUnbox4;
        int iSafeUnbox5;
        float fSafeUnbox2;
        float fSafeUnbox3;
        float fSafeUnbox4;
        synchronized (this) {
            j10 = this.f12089k;
            this.f12089k = 0L;
        }
        ApplistViewModel applistViewModel = this.f12087h;
        if ((3583 & j10) != 0) {
            if ((j10 & 3073) != 0) {
                MutableLiveData mutableLiveData = applistViewModel != null ? applistViewModel.P : null;
                updateLiveDataRegistration(0, mutableLiveData);
                fSafeUnbox3 = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
            } else {
                fSafeUnbox3 = 0.0f;
            }
            if ((j10 & 3074) != 0) {
                MutableLiveData mutableLiveData2 = applistViewModel != null ? applistViewModel.Z : null;
                updateLiveDataRegistration(1, mutableLiveData2);
                iSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData2 != null ? (Integer) mutableLiveData2.getValue() : null);
            } else {
                iSafeUnbox2 = 0;
            }
            if ((j10 & 3076) != 0) {
                MutableLiveData mutableLiveData3 = applistViewModel != null ? applistViewModel.u1 : null;
                updateLiveDataRegistration(2, mutableLiveData3);
                fSafeUnbox4 = ViewDataBinding.safeUnbox(mutableLiveData3 != null ? (Float) mutableLiveData3.getValue() : null);
            } else {
                fSafeUnbox4 = 0.0f;
            }
            if ((j10 & 3080) != 0) {
                MutableStateFlow mutableStateFlow = applistViewModel != null ? applistViewModel.X : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 3, mutableStateFlow);
                iSafeUnbox3 = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Integer) mutableStateFlow.getValue() : null);
            } else {
                iSafeUnbox3 = 0;
            }
            if ((j10 & 3088) != 0) {
                MutableLiveData mutableLiveData4 = applistViewModel != null ? applistViewModel.f6704y1 : null;
                updateLiveDataRegistration(4, mutableLiveData4);
                iSafeUnbox4 = ViewDataBinding.safeUnbox(mutableLiveData4 != null ? (Integer) mutableLiveData4.getValue() : null);
            } else {
                iSafeUnbox4 = 0;
            }
            if ((j10 & 3104) != 0) {
                MutableLiveData mutableLiveData5 = applistViewModel != null ? applistViewModel.f6698w1 : null;
                updateLiveDataRegistration(5, mutableLiveData5);
                iSafeUnbox5 = ViewDataBinding.safeUnbox(mutableLiveData5 != null ? (Integer) mutableLiveData5.getValue() : null);
            } else {
                iSafeUnbox5 = 0;
            }
            if ((j10 & 3136) != 0) {
                MutableLiveData mutableLiveData6 = applistViewModel != null ? applistViewModel.V : null;
                updateLiveDataRegistration(6, mutableLiveData6);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData6 != null ? (Float) mutableLiveData6.getValue() : null);
            } else {
                fSafeUnbox2 = 0.0f;
            }
            if ((j10 & 3200) != 0) {
                MutableLiveData mutableLiveData7 = applistViewModel != null ? applistViewModel.T : null;
                updateLiveDataRegistration(7, mutableLiveData7);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData7 != null ? (Float) mutableLiveData7.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 3328) != 0) {
                MutableLiveData mutableLiveData8 = applistViewModel != null ? applistViewModel.B1 : null;
                updateLiveDataRegistration(8, mutableLiveData8);
                iSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData8 != null ? (Integer) mutableLiveData8.getValue() : null);
            } else {
                iSafeUnbox = 0;
            }
            float f12 = fSafeUnbox4;
            f11 = fSafeUnbox3;
            f10 = f12;
        } else {
            f10 = 0.0f;
            fSafeUnbox = 0.0f;
            iSafeUnbox = 0;
            iSafeUnbox2 = 0;
            f11 = 0.0f;
            iSafeUnbox3 = 0;
            iSafeUnbox4 = 0;
            iSafeUnbox5 = 0;
            fSafeUnbox2 = 0.0f;
        }
        if ((j10 & 3074) != 0) {
            BindingAdapters.setEditGuideVisible(this.f12086e, iSafeUnbox2);
        }
        if ((j10 & 3080) != 0) {
            this.f12088j.setGravity(iSafeUnbox3);
        }
        if ((j10 & 3104) != 0) {
            float f13 = iSafeUnbox5;
            ViewBindingAdapter.setPaddingLeft(this.f12088j, f13);
            ViewBindingAdapter.setPaddingRight(this.f12088j, f13);
        }
        if ((3088 & j10) != 0) {
            ViewBindingAdapter.setPaddingTop(this.f12088j, iSafeUnbox4);
        }
        if ((3328 & j10) != 0) {
            ViewBindingAdapter.setPaddingBottom(this.f12088j, iSafeUnbox);
        }
        if ((j10 & 3073) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f12088j.setScaleX(f11);
            this.f12088j.setScaleY(f11);
        }
        if ((3200 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f12088j.setTranslationX(fSafeUnbox);
        }
        if ((3136 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f12088j.setTranslationY(fSafeUnbox2);
        }
        if ((3072 & j10) != 0) {
            this.f12088j.setViewModel(applistViewModel);
        }
        if ((j10 & 3076) != 0) {
            this.f12088j.setBlurProgress(f10);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f12089k != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f12089k = QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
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
                    this.f12089k |= 1;
                    break;
                }
                return true;
            case 1:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12089k |= 2;
                    break;
                }
                return true;
            case 2:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12089k |= 4;
                    break;
                }
                return true;
            case 3:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12089k |= 8;
                    break;
                }
                return true;
            case 4:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12089k |= 16;
                    break;
                }
                return true;
            case 5:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12089k |= 32;
                    break;
                }
                return true;
            case 6:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12089k |= 64;
                    break;
                }
                return true;
            case 7:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12089k |= 128;
                    break;
                }
                return true;
            case 8:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12089k |= 256;
                    break;
                }
                return true;
            default:
                return false;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (10 == i6) {
        } else {
            if (65 != i6) {
                return false;
            }
            c((ApplistViewModel) obj);
        }
        return true;
    }
}
