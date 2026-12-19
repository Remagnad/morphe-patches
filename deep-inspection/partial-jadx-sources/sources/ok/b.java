package ok;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.TextViewBindingAdapter;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.google.android.material.datepicker.s;
import com.honeyspace.ui.common.BindingAdapters;
import com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentSearchView;
import com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentTextView;
import com.samsung.app.honeyspace.edge.fromrecent.viewmodel.FromRecentViewModel;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a implements pk.a {

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final SparseIntArray f19477u;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final FrameLayout f19478p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final FrameLayout f19479q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final s f19480r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final s f19481s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f19482t;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f19477u = sparseIntArray;
        sparseIntArray.put(R.id.search_view, 10);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 11, (ViewDataBinding.IncludedLayouts) null, f19477u);
        super(dataBindingComponent, view, (FrameLayout) objArrMapBindings[3], (ImageView) objArrMapBindings[5], (LinearLayout) objArrMapBindings[1], (FrameLayout) objArrMapBindings[6], (ImageView) objArrMapBindings[8], (FrameLayout) objArrMapBindings[9], (FromRecentSearchView) objArrMapBindings[10], (FromRecentTextView) objArrMapBindings[2]);
        this.f19482t = -1L;
        this.f19468e.setTag(null);
        this.f19469h.setTag(null);
        this.f19470i.setTag(null);
        ((FrameLayout) objArrMapBindings[0]).setTag(null);
        FrameLayout frameLayout = (FrameLayout) objArrMapBindings[4];
        this.f19478p = frameLayout;
        frameLayout.setTag(null);
        FrameLayout frameLayout2 = (FrameLayout) objArrMapBindings[7];
        this.f19479q = frameLayout2;
        frameLayout2.setTag(null);
        this.f19471j.setTag(null);
        this.f19472k.setTag(null);
        this.f19473l.setTag(null);
        this.f19475n.setTag(null);
        setRootTag(view);
        int i6 = 9;
        this.f19480r = new s(2, i6, this);
        this.f19481s = new s(1, i6, this);
        invalidateAll();
    }

    @Override // ok.a
    public final void c(FromRecentViewModel fromRecentViewModel) {
        this.f19476o = fromRecentViewModel;
        synchronized (this) {
            this.f19482t |= 256;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int i10;
        int iSafeUnbox;
        int i11;
        int i12;
        int iSafeUnbox2;
        float fSafeUnbox;
        int iSafeUnbox3;
        int iSafeUnbox4;
        int iSafeUnbox5;
        int iSafeUnbox6;
        long j11;
        long j12;
        synchronized (this) {
            j10 = this.f19482t;
            this.f19482t = 0L;
        }
        FromRecentViewModel fromRecentViewModel = this.f19476o;
        if ((1023 & j10) != 0) {
            long j13 = j10 & 769;
            if (j13 != 0) {
                MutableLiveData mutableLiveData = fromRecentViewModel != null ? fromRecentViewModel.w : null;
                updateLiveDataRegistration(0, mutableLiveData);
                boolean zSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Boolean) mutableLiveData.getValue() : null);
                if (j13 != 0) {
                    if (zSafeUnbox) {
                        j11 = j10 | QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                        j12 = QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                    } else {
                        j11 = j10 | QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                        j12 = 4096;
                    }
                    j10 = j11 | j12;
                }
                i10 = 8;
                i11 = zSafeUnbox ? 0 : 8;
                if (!zSafeUnbox) {
                    i10 = 0;
                }
            } else {
                i10 = 0;
                i11 = 0;
            }
            if ((j10 & 770) != 0) {
                StateFlow stateFlow = fromRecentViewModel != null ? fromRecentViewModel.U : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 1, stateFlow);
                iSafeUnbox = ViewDataBinding.safeUnbox(stateFlow != null ? (Integer) stateFlow.getValue() : null);
            } else {
                iSafeUnbox = 0;
            }
            if ((j10 & 772) != 0) {
                StateFlow stateFlow2 = fromRecentViewModel != null ? fromRecentViewModel.Y : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 2, stateFlow2);
                iSafeUnbox5 = ViewDataBinding.safeUnbox(stateFlow2 != null ? (Integer) stateFlow2.getValue() : null);
            } else {
                iSafeUnbox5 = 0;
            }
            if ((j10 & 776) != 0) {
                StateFlow stateFlow3 = fromRecentViewModel != null ? fromRecentViewModel.M : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 3, stateFlow3);
                iSafeUnbox3 = ViewDataBinding.safeUnbox(stateFlow3 != null ? (Integer) stateFlow3.getValue() : null);
            } else {
                iSafeUnbox3 = 0;
            }
            if ((j10 & 784) != 0) {
                StateFlow stateFlow4 = fromRecentViewModel != null ? fromRecentViewModel.W : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 4, stateFlow4);
                iSafeUnbox4 = ViewDataBinding.safeUnbox(stateFlow4 != null ? (Integer) stateFlow4.getValue() : null);
            } else {
                iSafeUnbox4 = 0;
            }
            if ((j10 & 800) != 0) {
                StateFlow stateFlow5 = fromRecentViewModel != null ? fromRecentViewModel.S : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 5, stateFlow5);
                iSafeUnbox6 = ViewDataBinding.safeUnbox(stateFlow5 != null ? (Integer) stateFlow5.getValue() : null);
            } else {
                iSafeUnbox6 = 0;
            }
            if ((j10 & 832) != 0) {
                StateFlow stateFlow6 = fromRecentViewModel != null ? fromRecentViewModel.O : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 6, stateFlow6);
                iSafeUnbox2 = ViewDataBinding.safeUnbox(stateFlow6 != null ? (Integer) stateFlow6.getValue() : null);
            } else {
                iSafeUnbox2 = 0;
            }
            if ((j10 & 896) != 0) {
                StateFlow stateFlow7 = fromRecentViewModel != null ? fromRecentViewModel.Q : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 7, stateFlow7);
                fSafeUnbox = ViewDataBinding.safeUnbox(stateFlow7 != null ? (Float) stateFlow7.getValue() : null);
                i6 = iSafeUnbox5;
                i12 = iSafeUnbox6;
            } else {
                i6 = iSafeUnbox5;
                i12 = iSafeUnbox6;
                fSafeUnbox = 0.0f;
            }
        } else {
            i6 = 0;
            i10 = 0;
            iSafeUnbox = 0;
            i11 = 0;
            i12 = 0;
            iSafeUnbox2 = 0;
            fSafeUnbox = 0.0f;
            iSafeUnbox3 = 0;
            iSafeUnbox4 = 0;
        }
        if ((512 & j10) != 0) {
            this.f19468e.setOnClickListener(this.f19481s);
            this.f19471j.setOnClickListener(this.f19480r);
        }
        if ((j10 & 800) != 0) {
            BindingAdapters.setLayoutWidth(this.f19468e, i12);
            BindingAdapters.setLayoutWidth(this.f19471j, i12);
        }
        if ((784 & j10) != 0) {
            BindingAdapters.setLayoutWidth(this.f19469h, iSafeUnbox4);
            BindingAdapters.setLayoutHeight(this.f19469h, iSafeUnbox4);
            BindingAdapters.setLayoutWidth(this.f19472k, iSafeUnbox4);
            BindingAdapters.setLayoutHeight(this.f19472k, iSafeUnbox4);
        }
        if ((772 & j10) != 0) {
            BindingAdapters.setLayoutMarginStart(this.f19469h, i6);
            BindingAdapters.setLayoutMarginEnd(this.f19469h, i6);
            BindingAdapters.setLayoutMarginStart(this.f19472k, i6);
            BindingAdapters.setLayoutMarginEnd(this.f19472k, i6);
        }
        if ((j10 & 769) != 0) {
            this.f19470i.setVisibility(i10);
            this.f19473l.setVisibility(i11);
        }
        if ((776 & j10) != 0) {
            BindingAdapters.setLayoutHeight(this.f19470i, iSafeUnbox3);
            BindingAdapters.setLayoutHeight(this.f19473l, iSafeUnbox3);
        }
        if ((j10 & 832) != 0) {
            BindingAdapters.setLayoutMarginTop(this.f19470i, iSafeUnbox2);
            BindingAdapters.setLayoutMarginTop(this.f19473l, iSafeUnbox2);
        }
        if ((j10 & 770) != 0) {
            BindingAdapters.setLayoutWidth(this.f19478p, iSafeUnbox);
            BindingAdapters.setLayoutHeight(this.f19478p, iSafeUnbox);
            BindingAdapters.setLayoutWidth(this.f19479q, iSafeUnbox);
            BindingAdapters.setLayoutHeight(this.f19479q, iSafeUnbox);
        }
        if ((j10 & 896) != 0) {
            TextViewBindingAdapter.setTextSize(this.f19475n, fSafeUnbox);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f19482t != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f19482t = 512L;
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
                    this.f19482t |= 1;
                    break;
                }
                return true;
            case 1:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f19482t |= 2;
                    break;
                }
                return true;
            case 2:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f19482t |= 4;
                    break;
                }
                return true;
            case 3:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f19482t |= 8;
                    break;
                }
                return true;
            case 4:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f19482t |= 16;
                    break;
                }
                return true;
            case 5:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f19482t |= 32;
                    break;
                }
                return true;
            case 6:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f19482t |= 64;
                    break;
                }
                return true;
            case 7:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f19482t |= 128;
                    break;
                }
                return true;
            default:
                return false;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((FromRecentViewModel) obj);
        return true;
    }
}
