package bb;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderTitle;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends o {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f3713i;

    public p(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (OpenFolderTitle) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f3713i = -1L;
        this.f3711e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // bb.o
    public final void c(i0 i0Var) {
        this.f3712h = i0Var;
        synchronized (this) {
            this.f3713i |= 2;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int iA;
        int iD;
        boolean z2;
        boolean z3;
        int i6;
        int i10;
        String str;
        cb.h hVar;
        int i11;
        int iB;
        int iC;
        int iE;
        boolean zS0;
        cb.i iVar;
        synchronized (this) {
            j10 = this.f3713i;
            this.f3713i = 0L;
        }
        i0 i0Var = this.f3712h;
        int i12 = 0;
        if ((j10 & 7) != 0) {
            long j11 = j10 & 6;
            if (j11 != 0) {
                if (i0Var != null) {
                    zS0 = i0Var.S0();
                    hVar = i0Var.H;
                } else {
                    zS0 = false;
                    hVar = null;
                }
                if (j11 != 0) {
                    j10 |= zS0 ? 16L : 8L;
                }
                z2 = !zS0;
                if (hVar != null) {
                    z3 = hVar.f4420n;
                    iVar = hVar.f4426t;
                } else {
                    z3 = false;
                    iVar = null;
                }
                if ((j10 & 6) != 0) {
                    j10 = z3 ? j10 | 256 : j10 | 128;
                }
                if (iVar != null) {
                    iD = iVar.D();
                    iB = iVar.B();
                    iC = iVar.C();
                    iE = iVar.E();
                    iA = iVar.A();
                } else {
                    iA = 0;
                    iD = 0;
                    iB = 0;
                    iC = 0;
                    iE = 0;
                }
            } else {
                iA = 0;
                iD = 0;
                z2 = false;
                z3 = false;
                iB = 0;
                iC = 0;
                iE = 0;
                hVar = null;
            }
            MutableLiveData mutableLiveData = i0Var != null ? i0Var.f13095v : null;
            updateLiveDataRegistration(0, mutableLiveData);
            if (mutableLiveData != null) {
                str = (String) mutableLiveData.getValue();
                i12 = iB;
                i6 = iC;
                i10 = iE;
            } else {
                i12 = iB;
                i6 = iC;
                i10 = iE;
                str = null;
            }
        } else {
            iA = 0;
            iD = 0;
            z2 = false;
            z3 = false;
            i6 = 0;
            i10 = 0;
            str = null;
            hVar = null;
        }
        long j12 = 256 & j10;
        if (j12 != 0) {
            boolean z9 = hVar != null ? hVar.f4421o : false;
            if (j12 != 0) {
                j10 |= z9 ? 64L : 32L;
            }
            i11 = z9 ? 8388613 : 8388611;
        } else {
            i11 = 0;
        }
        long j13 = j10 & 6;
        if (j13 == 0) {
            i11 = 0;
        } else if (!z3) {
            i11 = 17;
        }
        if (j13 != 0) {
            this.f3711e.setEnabled(z2);
            this.f3711e.setFocusable(z2);
            this.f3711e.setGravity(i11);
            float f10 = i12;
            ViewBindingAdapter.setPaddingLeft(this.f3711e, f10);
            ViewBindingAdapter.setPaddingRight(this.f3711e, f10);
            zl.b.R(iA, this.f3711e);
            zl.b.S(this.f3711e, i6);
            zl.b.T(this.f3711e, iD);
            zl.b.V(i10, this.f3711e);
        }
        if ((j10 & 7) != 0) {
            TextViewBindingAdapter.setText(this.f3711e, str);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f3713i != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3713i = 4L;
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
            this.f3713i |= 1;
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
