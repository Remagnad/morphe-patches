package d9;

import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.TextViewBindingAdapter;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class z extends y {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f8614l;

    /* JADX WARN: Illegal instructions before constructor call */
    public z(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (ImageView) objArrMapBindings[1], (TextView) objArrMapBindings[2], (LinearLayout) objArrMapBindings[0]);
        this.f8614l = -1L;
        this.f8609e.setTag(null);
        this.f8610h.setTag(null);
        this.f8611i.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.y
    public final void c(u9.c cVar) {
        this.f8612j = cVar;
        synchronized (this) {
            this.f8614l |= 2;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:35:0x005a  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        boolean z2;
        String str;
        boolean z3;
        synchronized (this) {
            j10 = this.f8614l;
            this.f8614l = 0L;
        }
        u9.c cVar = this.f8612j;
        long j11 = j10 & 7;
        int i6 = 0;
        if (j11 != 0) {
            str = ((j10 & 6) == 0 || cVar == null) ? null : cVar.f23710d;
            StateFlow stateFlow = cVar != null ? cVar.f23717k : null;
            ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlow);
            z2 = (stateFlow != null ? (Drawable) stateFlow.getValue() : null) == null;
            if (j11 != 0) {
                j10 = z2 ? j10 | 64 : j10 | 32;
            }
        } else {
            z2 = false;
            str = null;
        }
        if ((64 & j10) == 0) {
            z3 = false;
        } else {
            if ((cVar != null ? cVar.f23718l : null) == null) {
                z3 = true;
            } else {
                z3 = false;
            }
        }
        long j12 = j10 & 7;
        if (j12 != 0) {
            if (!z2) {
                z3 = false;
            }
            if (j12 != 0) {
                j10 |= z3 ? 16L : 8L;
            }
            if (z3) {
                i6 = 8;
            }
        }
        if ((7 & j10) != 0) {
            this.f8609e.setVisibility(i6);
        }
        if ((j10 & 6) != 0) {
            TextViewBindingAdapter.setText(this.f8610h, str);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8614l != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8614l = 4L;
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
            this.f8614l |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (39 != i6) {
            return false;
        }
        c((u9.c) obj);
        return true;
    }
}
