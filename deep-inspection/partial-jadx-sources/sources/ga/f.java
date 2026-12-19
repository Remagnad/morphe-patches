package ga;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.MutableLiveData;
import com.google.android.material.tabs.TabLayout;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import gi.k;
import ha.n;
import ha.q;
import java.util.ArrayList;
import java.util.Iterator;
import z6.i;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends e {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearLayout f12102i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f12103j;

    /* JADX WARN: Illegal instructions before constructor call */
    public f(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (TabLayout) objArrMapBindings[1]);
        this.f12103j = -1L;
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[0];
        this.f12102i = linearLayout;
        linearLayout.setTag(null);
        this.f12100e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ga.e
    public final void c(ApplistViewModel applistViewModel) {
        this.f12101h = applistViewModel;
        synchronized (this) {
            this.f12103j |= 2;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:17:0x002c  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        boolean zSafeUnbox;
        int i6;
        synchronized (this) {
            j10 = this.f12103j;
            this.f12103j = 0L;
        }
        ApplistViewModel applistViewModel = this.f12101h;
        long j11 = 7 & j10;
        if (j11 != 0) {
            if ((j10 & 6) == 0) {
                i6 = 0;
            } else {
                q qVar = applistViewModel != null ? applistViewModel.A : null;
                n nVar = qVar != null ? qVar.f12997p : null;
                if (nVar != null) {
                    i6 = nVar.f12966k;
                } else {
                    i6 = 0;
                }
            }
            MutableLiveData mutableLiveData = applistViewModel != null ? applistViewModel.Z0 : null;
            updateLiveDataRegistration(0, mutableLiveData);
            zSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Boolean) mutableLiveData.getValue() : null);
        } else {
            zSafeUnbox = false;
            i6 = 0;
        }
        if ((j10 & 6) != 0) {
            float f10 = i6;
            ViewBindingAdapter.setPaddingStart(this.f12102i, f10);
            ViewBindingAdapter.setPaddingEnd(this.f12102i, f10);
        }
        if (j11 != 0) {
            TabLayout tabLayout = this.f12100e;
            k.m(tabLayout, "tab");
            an.c cVar = new an.c(0, tabLayout.getTabCount() - 1);
            ArrayList arrayList = new ArrayList();
            an.b it = cVar.iterator();
            while (it.f538i) {
                z6.g gVarL = tabLayout.l(it.a());
                i iVar = gVarL != null ? gVarL.f26226h : null;
                if (iVar != null) {
                    arrayList.add(iVar);
                }
            }
            Iterator it2 = arrayList.iterator();
            while (it2.hasNext()) {
                ((i) it2.next()).setEnabled(zSafeUnbox);
            }
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f12103j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f12103j = 4L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 != 0) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f12103j |= 1;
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
