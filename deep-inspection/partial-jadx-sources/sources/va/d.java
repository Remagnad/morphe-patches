package va;

import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.picker.widget.SeslAppPickerSelectLayout;
import com.honeyspace.ui.honeypots.appspicker.viewmodel.AppsPickerViewModel;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f24400j;

    /* JADX WARN: Illegal instructions before constructor call */
    public d(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (SeslAppPickerSelectLayout) objArrMapBindings[1]);
        this.f24400j = -1L;
        this.f24398e.setTag(null);
        ((LinearLayout) objArrMapBindings[0]).setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // va.c
    public final void c(AppsPickerViewModel appsPickerViewModel) {
        this.f24399h = appsPickerViewModel;
        synchronized (this) {
            this.f24400j |= 1;
        }
        notifyPropertyChanged(3);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int iSafeUnbox;
        wa.d dVar;
        wa.c cVar;
        synchronized (this) {
            j10 = this.f24400j;
            this.f24400j = 0L;
        }
        AppsPickerViewModel appsPickerViewModel = this.f24399h;
        long j11 = j10 & 3;
        if (j11 != 0) {
            Integer numValueOf = null;
            if (appsPickerViewModel != null && (dVar = appsPickerViewModel.f6769l) != null && (cVar = dVar.f24972c) != null) {
                numValueOf = Integer.valueOf(cVar.i());
            }
            iSafeUnbox = ViewDataBinding.safeUnbox(numValueOf);
        } else {
            iSafeUnbox = 0;
        }
        if (j11 != 0) {
            SeslAppPickerSelectLayout seslAppPickerSelectLayout = this.f24398e;
            k.m(seslAppPickerSelectLayout, "view");
            ViewGroup.LayoutParams layoutParams = seslAppPickerSelectLayout.getLayoutParams();
            layoutParams.width = iSafeUnbox;
            seslAppPickerSelectLayout.setLayoutParams(layoutParams);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f24400j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f24400j = 2L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (3 != i6) {
            return false;
        }
        c((AppsPickerViewModel) obj);
        return true;
    }
}
