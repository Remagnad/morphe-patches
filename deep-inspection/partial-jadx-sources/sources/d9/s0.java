package d9;

import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class s0 extends r0 {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f8576m;

    /* JADX WARN: Illegal instructions before constructor call */
    public s0(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 4, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (ImageView) objArrMapBindings[1], (LinearLayout) objArrMapBindings[0], (ContrastTextView) objArrMapBindings[2], (ContrastTextView) objArrMapBindings[3]);
        this.f8576m = -1L;
        this.f8564e.setTag(null);
        this.f8565h.setTag(null);
        this.f8566i.setTag(null);
        this.f8567j.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.r0
    public final void c(u9.c cVar) {
        this.f8568k = cVar;
        synchronized (this) {
            this.f8576m |= 2;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:46:0x007d  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        boolean z2;
        String str;
        String str2;
        boolean z3;
        synchronized (this) {
            j10 = this.f8576m;
            this.f8576m = 0L;
        }
        u9.c cVar = this.f8568k;
        int i10 = 0;
        if ((j10 & 7) != 0) {
            long j11 = j10 & 6;
            if (j11 != 0) {
                if (cVar != null) {
                    str = cVar.f23710d;
                    str2 = cVar.f23711e;
                } else {
                    str = null;
                    str2 = null;
                }
                boolean zIsEmpty = TextUtils.isEmpty(str2);
                if (j11 != 0) {
                    j10 |= zIsEmpty ? 64L : 32L;
                }
                i6 = zIsEmpty ? 8 : 0;
            } else {
                i6 = 0;
                str = null;
                str2 = null;
            }
            StateFlow stateFlow = cVar != null ? cVar.f23717k : null;
            ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlow);
            z2 = (stateFlow != null ? (Drawable) stateFlow.getValue() : null) == null;
            if ((j10 & 7) != 0) {
                j10 = z2 ? j10 | 256 : j10 | 128;
            }
        } else {
            i6 = 0;
            z2 = false;
            str = null;
            str2 = null;
        }
        if ((j10 & 256) == 0) {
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
                i10 = 8;
            }
        }
        if ((7 & j10) != 0) {
            this.f8564e.setVisibility(i10);
        }
        if ((j10 & 6) != 0) {
            TextViewBindingAdapter.setText(this.f8566i, str);
            TextViewBindingAdapter.setText(this.f8567j, str2);
            this.f8567j.setVisibility(i6);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8576m != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8576m = 4L;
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
            this.f8576m |= 1;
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
