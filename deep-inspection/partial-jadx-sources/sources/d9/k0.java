package d9;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.search.ui.honeypot.presentation.input.InputViewModel;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class k0 extends i0 implements m9.a {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final SparseIntArray f8486p;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final m9.b f8487m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j0 f8488n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f8489o;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8486p = sparseIntArray;
        sparseIntArray.put(R.id.more_menu_image, 5);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public k0(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 6, (ViewDataBinding.IncludedLayouts) null, f8486p);
        super(dataBindingComponent, view, (ImageView) objArrMapBindings[4], (EditText) objArrMapBindings[1], (FrameLayout) objArrMapBindings[3], (ImageView) objArrMapBindings[5], (ImageView) objArrMapBindings[2]);
        this.f8488n = new j0(this, 0);
        this.f8489o = -1L;
        this.f8465e.setTag(null);
        this.f8466h.setTag(null);
        ((RelativeLayout) objArrMapBindings[0]).setTag(null);
        this.f8467i.setTag(null);
        this.f8469k.setTag(null);
        setRootTag(view);
        this.f8487m = new m9.b(this);
        invalidateAll();
    }

    @Override // d9.i0
    public final void c(InputViewModel inputViewModel) {
        this.f8470l = inputViewModel;
        synchronized (this) {
            this.f8489o |= 16;
        }
        notifyPropertyChanged(32);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0033  */
    /* JADX WARN: Code duplicated, block: B:35:0x0064 A[PHI: r2
      0x0064: PHI (r2v3 long) = (r2v0 long), (r2v11 long) binds: [B:18:0x003a, B:32:0x005e] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:54:0x0094 A[PHI: r2
      0x0094: PHI (r2v5 long) = (r2v4 long), (r2v9 long) binds: [B:37:0x0069, B:51:0x008e] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        String str;
        int i6;
        int i10;
        int i11;
        int i12;
        synchronized (this) {
            j10 = this.f8489o;
            this.f8489o = 0L;
        }
        InputViewModel inputViewModel = this.f8470l;
        if ((63 & j10) != 0) {
            if ((j10 & 49) == 0) {
                str = null;
            } else {
                MutableStateFlow mutableStateFlow = inputViewModel != null ? inputViewModel.f6353o : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 0, mutableStateFlow);
                if (mutableStateFlow != null) {
                    str = (String) mutableStateFlow.getValue();
                } else {
                    str = null;
                }
            }
            long j11 = j10 & 50;
            if (j11 == 0) {
                i10 = 0;
            } else {
                MutableStateFlow mutableStateFlow2 = inputViewModel != null ? inputViewModel.f6350l : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 1, mutableStateFlow2);
                boolean zSafeUnbox = ViewDataBinding.safeUnbox(mutableStateFlow2 != null ? (Boolean) mutableStateFlow2.getValue() : null);
                if (j11 != 0) {
                    j10 |= zSafeUnbox ? 128L : 64L;
                }
                if (zSafeUnbox) {
                    i10 = 0;
                } else {
                    i10 = 8;
                }
            }
            long j12 = j10 & 52;
            if (j12 == 0) {
                i12 = 0;
            } else {
                MutableStateFlow mutableStateFlow3 = inputViewModel != null ? inputViewModel.f6351m : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 2, mutableStateFlow3);
                boolean zSafeUnbox2 = ViewDataBinding.safeUnbox(mutableStateFlow3 != null ? (Boolean) mutableStateFlow3.getValue() : null);
                if (j12 != 0) {
                    j10 |= zSafeUnbox2 ? 512L : 256L;
                }
                if (zSafeUnbox2) {
                    i12 = 0;
                } else {
                    i12 = 8;
                }
            }
            long j13 = j10 & 56;
            if (j13 != 0) {
                MutableStateFlow mutableStateFlow4 = inputViewModel != null ? inputViewModel.f6352n : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 3, mutableStateFlow4);
                boolean zSafeUnbox3 = ViewDataBinding.safeUnbox(mutableStateFlow4 != null ? (Boolean) mutableStateFlow4.getValue() : null);
                if (j13 != 0) {
                    j10 |= zSafeUnbox3 ? QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED : QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                }
                i6 = zSafeUnbox3 ? 0 : 8;
                i11 = i12;
            } else {
                i11 = i12;
                i6 = 0;
            }
        } else {
            str = null;
            i6 = 0;
            i10 = 0;
            i11 = 0;
        }
        if ((j10 & 52) != 0) {
            this.f8465e.setVisibility(i11);
        }
        if ((j10 & 49) != 0) {
            TextViewBindingAdapter.setText(this.f8466h, str);
        }
        if ((32 & j10) != 0) {
            TextViewBindingAdapter.setTextWatcher(this.f8466h, null, this.f8487m, null, this.f8488n);
        }
        if ((56 & j10) != 0) {
            this.f8467i.setVisibility(i6);
        }
        if ((j10 & 50) != 0) {
            this.f8469k.setVisibility(i10);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8489o != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8489o = 32L;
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
                this.f8489o |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f8489o |= 2;
            }
            return true;
        }
        if (i6 == 2) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f8489o |= 4;
            }
            return true;
        }
        if (i6 != 3) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f8489o |= 8;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (32 != i6) {
            return false;
        }
        c((InputViewModel) obj);
        return true;
    }
}
