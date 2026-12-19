package ga;

import android.graphics.Insets;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.LiveData;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.ui.honeypots.applist.presentation.AppsMonetizeContainer;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import gi.k;
import ha.n;
import ha.q;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends g {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f12107j;

    public h(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (AppsMonetizeContainer) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f12107j = -1L;
        this.f12105e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ga.g
    public final void c(ApplistViewModel applistViewModel) {
        this.f12106h = applistViewModel;
        synchronized (this) {
            this.f12107j |= 4;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0060  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int i10;
        int i11;
        MutableLiveData mutableLiveData;
        LiveData liveDataJ;
        synchronized (this) {
            j10 = this.f12107j;
            this.f12107j = 0L;
        }
        ApplistViewModel applistViewModel = this.f12106h;
        long j11 = 15 & j10;
        int iSafeUnbox = 0;
        if (j11 != 0) {
            if (applistViewModel != null) {
                liveDataJ = applistViewModel.J();
                mutableLiveData = applistViewModel.f6650e1;
            } else {
                mutableLiveData = null;
                liveDataJ = null;
            }
            updateLiveDataRegistration(0, liveDataJ);
            updateLiveDataRegistration(1, mutableLiveData);
            q qVar = liveDataJ != null ? (q) liveDataJ.getValue() : null;
            Integer num = mutableLiveData != null ? (Integer) mutableLiveData.getValue() : null;
            n nVar = qVar != null ? qVar.f12997p : null;
            int iSafeUnbox2 = ViewDataBinding.safeUnbox(num);
            if ((j10 & 13) == 0) {
                i6 = 0;
                i10 = 0;
                i11 = 0;
            } else {
                WindowBounds windowBounds = nVar != null ? nVar.f12959d : null;
                Insets insets = windowBounds != null ? windowBounds.getInsets() : null;
                if (insets != null) {
                    i10 = insets.left;
                    i11 = insets.top;
                    i6 = insets.right;
                } else {
                    i6 = 0;
                    i10 = 0;
                    i11 = 0;
                }
            }
            iSafeUnbox = ViewDataBinding.safeUnbox(Integer.valueOf(iSafeUnbox2 + (nVar != null ? nVar.K() : 0)));
        } else {
            i6 = 0;
            i10 = 0;
            i11 = 0;
        }
        if (j11 != 0) {
            s.e0(this.f12105e, iSafeUnbox);
        }
        if ((j10 & 13) != 0) {
            AppsMonetizeContainer appsMonetizeContainer = this.f12105e;
            k.m(appsMonetizeContainer, "view");
            if (appsMonetizeContainer.getLayoutParams() instanceof FrameLayout.LayoutParams) {
                ViewGroup.LayoutParams layoutParams = appsMonetizeContainer.getLayoutParams();
                k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
                ((FrameLayout.LayoutParams) layoutParams).leftMargin = i10;
            }
            AppsMonetizeContainer appsMonetizeContainer2 = this.f12105e;
            k.m(appsMonetizeContainer2, "view");
            if (appsMonetizeContainer2.getLayoutParams() instanceof FrameLayout.LayoutParams) {
                ViewGroup.LayoutParams layoutParams2 = appsMonetizeContainer2.getLayoutParams();
                k.k(layoutParams2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
                ((FrameLayout.LayoutParams) layoutParams2).rightMargin = i6;
            }
            AppsMonetizeContainer appsMonetizeContainer3 = this.f12105e;
            k.m(appsMonetizeContainer3, "view");
            if (appsMonetizeContainer3.getLayoutParams() instanceof FrameLayout.LayoutParams) {
                ViewGroup.LayoutParams layoutParams3 = appsMonetizeContainer3.getLayoutParams();
                k.k(layoutParams3, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
                ((FrameLayout.LayoutParams) layoutParams3).topMargin = i11;
            }
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f12107j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f12107j = 8L;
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
                this.f12107j |= 1;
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
            this.f12107j |= 2;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((ApplistViewModel) obj);
        return true;
    }
}
