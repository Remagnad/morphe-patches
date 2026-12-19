package rb;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.homescreen.presentation.HomeView;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomescreenViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f21576i;

    public d(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (HomeView) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f21576i = -1L;
        this.f21574e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // rb.c
    public final void c(HomescreenViewModel homescreenViewModel) {
        this.f21575h = homescreenViewModel;
        synchronized (this) {
            this.f21576i |= 32;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0052 A[PHI: r2
      0x0052: PHI (r2v3 long) = (r2v0 long), (r2v5 long) binds: [B:9:0x0026, B:23:0x004c] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float f10;
        float fSafeUnbox;
        float fSafeUnbox2;
        int i6;
        int iSafeUnbox;
        synchronized (this) {
            j10 = this.f21576i;
            this.f21576i = 0L;
        }
        HomescreenViewModel homescreenViewModel = this.f21575h;
        float fSafeUnbox3 = 0.0f;
        if ((127 & j10) != 0) {
            long j11 = j10 & 97;
            if (j11 == 0) {
                i6 = 0;
            } else {
                MutableLiveData mutableLiveData = homescreenViewModel != null ? homescreenViewModel.f6946p : null;
                updateLiveDataRegistration(0, mutableLiveData);
                boolean zSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Boolean) mutableLiveData.getValue() : null);
                if (j11 != 0) {
                    j10 |= zSafeUnbox ? 256L : 128L;
                }
                if (zSafeUnbox) {
                    i6 = 0;
                } else {
                    i6 = 8;
                }
            }
            if ((j10 & 98) != 0) {
                MutableLiveData mutableLiveData2 = homescreenViewModel != null ? homescreenViewModel.f6950t : null;
                updateLiveDataRegistration(1, mutableLiveData2);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData2 != null ? (Float) mutableLiveData2.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 100) != 0) {
                MutableLiveData mutableLiveData3 = homescreenViewModel != null ? homescreenViewModel.f6948r : null;
                updateLiveDataRegistration(2, mutableLiveData3);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData3 != null ? (Float) mutableLiveData3.getValue() : null);
            } else {
                fSafeUnbox2 = 0.0f;
            }
            if ((j10 & 104) != 0) {
                MutableLiveData mutableLiveData4 = homescreenViewModel != null ? homescreenViewModel.f6953x : null;
                updateLiveDataRegistration(3, mutableLiveData4);
                iSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData4 != null ? (Integer) mutableLiveData4.getValue() : null);
            } else {
                iSafeUnbox = 0;
            }
            if ((j10 & 112) != 0) {
                MutableLiveData mutableLiveData5 = homescreenViewModel != null ? homescreenViewModel.f6952v : null;
                updateLiveDataRegistration(4, mutableLiveData5);
                fSafeUnbox3 = ViewDataBinding.safeUnbox(mutableLiveData5 != null ? (Float) mutableLiveData5.getValue() : null);
            }
            f10 = fSafeUnbox3;
        } else {
            f10 = 0.0f;
            fSafeUnbox = 0.0f;
            fSafeUnbox2 = 0.0f;
            i6 = 0;
            iSafeUnbox = 0;
        }
        if ((j10 & 100) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f21574e.setScaleX(fSafeUnbox2);
        }
        if ((98 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f21574e.setScaleY(fSafeUnbox);
        }
        if ((112 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f21574e.setAlpha(f10);
        }
        if ((104 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f21574e.setTranslationY(iSafeUnbox);
        }
        if ((j10 & 97) != 0) {
            this.f21574e.setVisibility(i6);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f21576i != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f21576i = 64L;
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
                this.f21576i |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f21576i |= 2;
            }
            return true;
        }
        if (i6 == 2) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f21576i |= 4;
            }
            return true;
        }
        if (i6 == 3) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f21576i |= 8;
            }
            return true;
        }
        if (i6 != 4) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f21576i |= 16;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((HomescreenViewModel) obj);
        return true;
    }
}
