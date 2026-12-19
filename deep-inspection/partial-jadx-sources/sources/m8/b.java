package m8;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import com.honeyspace.core.background.CapturedBlurView;
import i8.j;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class b extends a {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f17561j;

    public b(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (CapturedBlurView) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f17561j = -1L;
        this.f17559e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // m8.a
    public final void c(j jVar) {
        this.f17560h = jVar;
        synchronized (this) {
            this.f17561j |= 2;
        }
        notifyPropertyChanged(1);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float fSafeUnbox;
        synchronized (this) {
            j10 = this.f17561j;
            this.f17561j = 0L;
        }
        j jVar = this.f17560h;
        long j11 = j10 & 7;
        if (j11 != 0) {
            StateFlow stateFlow = jVar != null ? jVar.f14151h : null;
            ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlow);
            fSafeUnbox = ViewDataBinding.safeUnbox(stateFlow != null ? (Float) stateFlow.getValue() : null);
        } else {
            fSafeUnbox = 0.0f;
        }
        if (j11 == 0 || ViewDataBinding.getBuildSdkInt() < 11) {
            return;
        }
        this.f17559e.setAlpha(fSafeUnbox);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f17561j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f17561j = 4L;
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
            this.f17561j |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (1 != i6) {
            return false;
        }
        c((j) obj);
        return true;
    }
}
