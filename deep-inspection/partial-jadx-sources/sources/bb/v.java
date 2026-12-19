package bb;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.folder.presentation.OpenPopupFolderTitle;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends u {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f3747i;

    public v(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (OpenPopupFolderTitle) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f3747i = -1L;
        this.f3745e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // bb.u
    public final void c(i0 i0Var) {
        this.f3746h = i0Var;
        synchronized (this) {
            this.f3747i |= 2;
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
        int iC;
        int i11;
        int iD;
        boolean z2;
        int iE;
        int iA;
        cb.h hVar;
        boolean zS0;
        cb.i iVar;
        boolean z3;
        synchronized (this) {
            j10 = this.f3747i;
            this.f3747i = 0L;
        }
        i0 i0Var = this.f3746h;
        String str = null;
        boolean z9 = false;
        if ((j10 & 7) != 0) {
            long j11 = j10 & 6;
            if (j11 != 0) {
                if (i0Var != null) {
                    zS0 = i0Var.S0();
                    hVar = i0Var.H;
                } else {
                    hVar = null;
                    zS0 = false;
                }
                if (j11 != 0) {
                    j10 |= zS0 ? 16L : 8L;
                }
                z2 = !zS0;
                if (hVar != null) {
                    iVar = hVar.f4426t;
                    z3 = hVar.f4421o;
                } else {
                    iVar = null;
                    z3 = false;
                }
                if ((j10 & 6) != 0) {
                    j10 |= z3 ? 64L : 32L;
                }
                if (iVar != null) {
                    iD = iVar.D();
                    iE = iVar.E();
                    iA = iVar.A();
                    iC = iVar.C();
                } else {
                    iC = 0;
                    iD = 0;
                    iE = 0;
                    iA = 0;
                }
                i11 = z3 ? 8388629 : 8388627;
            } else {
                z2 = false;
                iC = 0;
                i11 = 0;
                iD = 0;
                iE = 0;
                iA = 0;
            }
            MutableLiveData mutableLiveData = i0Var != null ? i0Var.f13095v : null;
            updateLiveDataRegistration(0, mutableLiveData);
            str = mutableLiveData != null ? (String) mutableLiveData.getValue() : null;
            z9 = z2;
            i10 = iE;
            i6 = iA;
        } else {
            i6 = 0;
            i10 = 0;
            iC = 0;
            i11 = 0;
            iD = 0;
        }
        if ((6 & j10) != 0) {
            this.f3745e.setEnabled(z9);
            this.f3745e.setGravity(i11);
            zl.b.R(i6, this.f3745e);
            zl.b.S(this.f3745e, iC);
            zl.b.T(this.f3745e, iD);
            zl.b.V(i10, this.f3745e);
        }
        if ((j10 & 7) != 0) {
            TextViewBindingAdapter.setText(this.f3745e, str);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f3747i != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3747i = 4L;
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
            this.f3747i |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((i0) obj);
        return true;
    }
}
