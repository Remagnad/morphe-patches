package oa;

import android.graphics.Insets;
import android.graphics.Rect;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.honeypots.appscreen.presentation.AppscreenContainerView;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends e {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f18785l;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f18786k;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(2);
        f18785l = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"search_bar"}, new int[]{1}, new int[]{R.layout.search_bar});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public f(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, f18785l, (SparseIntArray) null);
        super(dataBindingComponent, view, (AppscreenContainerView) objArrMapBindings[0], (u) objArrMapBindings[1]);
        this.f18786k = -1L;
        this.f18782e.setTag(null);
        setContainedBinding(this.f18783h);
        setRootTag(view);
        invalidateAll();
    }

    @Override // oa.e
    public final void c(AppscreenViewModel appscreenViewModel) {
        this.f18784i = appscreenViewModel;
        synchronized (this) {
            this.f18786k |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:87:0x0119 A[PHI: r2
      0x0119: PHI (r2v4 long) = (r2v3 long), (r2v6 long) binds: [B:70:0x00ed, B:84:0x0113] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float f10;
        int iSafeUnbox;
        int i6;
        float fSafeUnbox;
        float fSafeUnbox2;
        int i10;
        boolean zSafeUnbox;
        float fSafeUnbox3;
        int i11;
        int i12;
        int i13;
        float fSafeUnbox4;
        MutableLiveData mutableLiveData;
        MutableLiveData mutableLiveData2;
        int i14;
        int i15;
        int i16;
        int i17;
        synchronized (this) {
            j10 = this.f18786k;
            this.f18786k = 0L;
        }
        AppscreenViewModel appscreenViewModel = this.f18784i;
        if ((4087 & j10) != 0) {
            long j11 = j10 & 3073;
            if (j11 != 0) {
                MutableLiveData mutableLiveData3 = appscreenViewModel != null ? appscreenViewModel.f6729l : null;
                updateLiveDataRegistration(0, mutableLiveData3);
                zSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData3 != null ? (Boolean) mutableLiveData3.getValue() : null);
                if (j11 != 0) {
                    j10 = zSafeUnbox ? j10 | QuickStepContract.SYSUI_STATE_DIALOG_SHOWING : j10 | QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED;
                }
            } else {
                zSafeUnbox = false;
            }
            if ((j10 & 3074) != 0) {
                MutableLiveData mutableLiveData4 = appscreenViewModel != null ? appscreenViewModel.H : null;
                updateLiveDataRegistration(1, mutableLiveData4);
                iSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData4 != null ? (Integer) mutableLiveData4.getValue() : null);
            } else {
                iSafeUnbox = 0;
            }
            if ((j10 & 3076) != 0) {
                MutableLiveData mutableLiveData5 = appscreenViewModel != null ? appscreenViewModel.f6739v : null;
                updateLiveDataRegistration(2, mutableLiveData5);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData5 != null ? (Float) mutableLiveData5.getValue() : null);
            } else {
                fSafeUnbox2 = 0.0f;
            }
            if ((j10 & 3216) != 0) {
                if (appscreenViewModel != null) {
                    mutableLiveData = appscreenViewModel.B;
                    mutableLiveData2 = appscreenViewModel.f6742z;
                } else {
                    mutableLiveData = null;
                    mutableLiveData2 = null;
                }
                updateLiveDataRegistration(4, mutableLiveData);
                updateLiveDataRegistration(7, mutableLiveData2);
                Rect rect = mutableLiveData != null ? (Rect) mutableLiveData.getValue() : null;
                Insets insets = mutableLiveData2 != null ? (Insets) mutableLiveData2.getValue() : null;
                if (rect != null) {
                    i15 = rect.right;
                    i14 = rect.left;
                } else {
                    i14 = 0;
                    i15 = 0;
                }
                if (insets != null) {
                    i16 = insets.left;
                    i17 = insets.right;
                } else {
                    i16 = 0;
                    i17 = 0;
                }
                i11 = i16 + i14;
                i12 = i17 + i15;
                i10 = ((j10 & 3200) == 0 || insets == null) ? 0 : insets.top;
            } else {
                i10 = 0;
                i11 = 0;
                i12 = 0;
            }
            long j12 = j10 & 3104;
            if (j12 == 0) {
                i6 = 0;
            } else {
                MutableLiveData mutableLiveData6 = appscreenViewModel != null ? appscreenViewModel.f6731n : null;
                updateLiveDataRegistration(5, mutableLiveData6);
                boolean zSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData6 != null ? (Boolean) mutableLiveData6.getValue() : null);
                if (j12 != 0) {
                    j10 |= zSafeUnbox2 ? QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED : 4096L;
                }
                if (zSafeUnbox2) {
                    i6 = 0;
                } else {
                    i6 = 8;
                }
            }
            if ((j10 & 3136) != 0) {
                MutableLiveData mutableLiveData7 = appscreenViewModel != null ? appscreenViewModel.f6735r : null;
                updateLiveDataRegistration(6, mutableLiveData7);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData7 != null ? (Float) mutableLiveData7.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 3328) != 0) {
                MutableLiveData mutableLiveData8 = appscreenViewModel != null ? appscreenViewModel.f6733p : null;
                updateLiveDataRegistration(8, mutableLiveData8);
                fSafeUnbox4 = ViewDataBinding.safeUnbox(mutableLiveData8 != null ? (Float) mutableLiveData8.getValue() : null);
            } else {
                fSafeUnbox4 = 0.0f;
            }
            if ((j10 & 3584) != 0) {
                MutableLiveData mutableLiveData9 = appscreenViewModel != null ? appscreenViewModel.f6737t : null;
                updateLiveDataRegistration(9, mutableLiveData9);
                float f11 = fSafeUnbox4;
                fSafeUnbox3 = ViewDataBinding.safeUnbox(mutableLiveData9 != null ? (Float) mutableLiveData9.getValue() : null);
                f10 = f11;
            } else {
                f10 = fSafeUnbox4;
                fSafeUnbox3 = 0.0f;
            }
        } else {
            f10 = 0.0f;
            iSafeUnbox = 0;
            i6 = 0;
            fSafeUnbox = 0.0f;
            fSafeUnbox2 = 0.0f;
            i10 = 0;
            zSafeUnbox = false;
            fSafeUnbox3 = 0.0f;
            i11 = 0;
            i12 = 0;
        }
        if ((j10 & QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED) == 0 || appscreenViewModel == null) {
            i13 = 0;
        } else {
            i13 = appscreenViewModel.O ? 4 : 8;
        }
        long j13 = j10 & 3073;
        if (j13 == 0 || zSafeUnbox) {
            i13 = 0;
        }
        if ((j10 & 3584) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f18782e.setAlpha(fSafeUnbox3);
        }
        if ((j10 & 3328) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f18782e.setScaleX(f10);
        }
        if ((3136 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f18782e.setScaleY(fSafeUnbox);
        }
        if ((j10 & 3074) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f18782e.setTranslationY(iSafeUnbox);
        }
        if (j13 != 0) {
            this.f18782e.setVisibility(i13);
        }
        if ((j10 & 3076) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f18783h.getRoot().setAlpha(fSafeUnbox2);
        }
        if ((3216 & j10) != 0) {
            ViewBindingAdapter.setPaddingLeft(this.f18783h.getRoot(), i11);
            ViewBindingAdapter.setPaddingRight(this.f18783h.getRoot(), i12);
        }
        if ((j10 & 3200) != 0) {
            ViewBindingAdapter.setPaddingTop(this.f18783h.getRoot(), i10);
        }
        if ((j10 & 3104) != 0) {
            this.f18783h.getRoot().setVisibility(i6);
        }
        ViewDataBinding.executeBindingsOn(this.f18783h);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f18786k != 0) {
                return true;
            }
            return this.f18783h.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f18786k = QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
        }
        this.f18783h.invalidateAll();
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
                    this.f18786k |= 1;
                    break;
                }
                return true;
            case 1:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f18786k |= 2;
                    break;
                }
                return true;
            case 2:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f18786k |= 4;
                    break;
                }
                return true;
            case 3:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f18786k |= 8;
                    break;
                }
                return true;
            case 4:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f18786k |= 16;
                    break;
                }
                return true;
            case 5:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f18786k |= 32;
                    break;
                }
                return true;
            case 6:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f18786k |= 64;
                    break;
                }
                return true;
            case 7:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f18786k |= 128;
                    break;
                }
                return true;
            case 8:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f18786k |= 256;
                    break;
                }
                return true;
            case 9:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f18786k |= 512;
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
        this.f18783h.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((AppscreenViewModel) obj);
        return true;
    }
}
