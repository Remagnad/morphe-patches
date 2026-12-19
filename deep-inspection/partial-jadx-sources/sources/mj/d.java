package mj;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatSpinner;
import androidx.appcompat.widget.SearchView;
import androidx.appcompat.widget.s1;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import com.android.systemui.shared.system.QuickStepContract;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import com.sec.android.app.launcher.R;
import f.o;
import gi.k;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c implements nj.a {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final SparseIntArray f17909p;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final o f17910n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f17911o;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f17909p = sparseIntArray;
        sparseIntArray.put(R.id.search_image_view, 6);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public d(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 7, (ViewDataBinding.IncludedLayouts) null, f17909p);
        FrameLayout frameLayout = (FrameLayout) objArrMapBindings[1];
        super(dataBindingComponent, view, frameLayout, (SearchView) objArrMapBindings[5], (TextView) objArrMapBindings[3], (AppCompatSpinner) objArrMapBindings[4], (LinearLayout) objArrMapBindings[2], (RelativeLayout) objArrMapBindings[0]);
        this.f17911o = -1L;
        this.f17902e.setTag(null);
        this.f17903h.setTag(null);
        this.f17904i.setTag(null);
        this.f17905j.setTag(null);
        this.f17906k.setTag(null);
        this.f17907l.setTag(null);
        setRootTag(view);
        this.f17910n = new o(1, this);
        invalidateAll();
    }

    @Override // mj.c
    public final void c(AvailableListViewModel availableListViewModel) {
        this.f17908m = availableListViewModel;
        synchronized (this) {
            this.f17911o |= 4;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:68:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:71:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:74:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:81:? A[RETURN, SYNTHETIC] */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int i10;
        int i11;
        int i12;
        int i13;
        long j11;
        long j12;
        synchronized (this) {
            j10 = this.f17911o;
            this.f17911o = 0L;
        }
        AvailableListViewModel availableListViewModel = this.f17908m;
        if ((15 & j10) != 0) {
            long j13 = j10 & 13;
            if (j13 != 0) {
                StateFlow stateFlow = availableListViewModel != null ? availableListViewModel.f7803x : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlow);
                boolean zSafeUnbox = ViewDataBinding.safeUnbox(stateFlow != null ? (Boolean) stateFlow.getValue() : null);
                if (j13 != 0) {
                    if (zSafeUnbox) {
                        j11 = j10 | 32;
                        j12 = 128;
                    } else {
                        j11 = j10 | 16;
                        j12 = 64;
                    }
                    j10 = j11 | j12;
                }
                i10 = zSafeUnbox ? 0 : 8;
                i13 = zSafeUnbox ? 8 : 0;
            } else {
                i10 = 0;
                i13 = 0;
            }
            long j14 = j10 & 14;
            if (j14 != 0) {
                StateFlow stateFlow2 = availableListViewModel != null ? availableListViewModel.f7802v : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 1, stateFlow2);
                int iSafeUnbox = ViewDataBinding.safeUnbox(stateFlow2 != null ? (Integer) stateFlow2.getValue() : null);
                boolean z2 = iSafeUnbox == 1;
                boolean z3 = iSafeUnbox == 0;
                if (j14 != 0) {
                    j10 |= z2 ? QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED : QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                }
                if ((j10 & 14) != 0) {
                    j10 |= z3 ? 512L : 256L;
                }
                i6 = z2 ? 0 : 8;
                i12 = z3 ? 0 : 8;
                i11 = i13;
            } else {
                i11 = i13;
                i6 = 0;
            }
            if ((13 & j10) != 0) {
                this.f17902e.setVisibility(i11);
                this.f17903h.setVisibility(i10);
                this.f17906k.setVisibility(i11);
            }
            if ((j10 & 14) != 0) {
                this.f17904i.setVisibility(i6);
                this.f17905j.setVisibility(i12);
            }
            if ((j10 & 8) != 0) {
                AppCompatSpinner appCompatSpinner = this.f17905j;
                o oVar = this.f17910n;
                k.m(appCompatSpinner, "spinner");
                k.m(oVar, "onSelectedItemPosition");
                appCompatSpinner.setOnItemSelectedListener(new s1(3, oVar));
            }
        }
        i6 = 0;
        i10 = 0;
        i11 = 0;
        i12 = 0;
        if ((13 & j10) != 0) {
            this.f17902e.setVisibility(i11);
            this.f17903h.setVisibility(i10);
            this.f17906k.setVisibility(i11);
        }
        if ((j10 & 14) != 0) {
            this.f17904i.setVisibility(i6);
            this.f17905j.setVisibility(i12);
        }
        if ((j10 & 8) != 0) {
            AppCompatSpinner appCompatSpinner2 = this.f17905j;
            o oVar2 = this.f17910n;
            k.m(appCompatSpinner2, "spinner");
            k.m(oVar2, "onSelectedItemPosition");
            appCompatSpinner2.setOnItemSelectedListener(new s1(3, oVar2));
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f17911o != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f17911o = 8L;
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
                this.f17911o |= 1;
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
            this.f17911o |= 2;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((AvailableListViewModel) obj);
        return true;
    }
}
