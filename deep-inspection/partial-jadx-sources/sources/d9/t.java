package d9;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;

/* JADX INFO: loaded from: classes.dex */
public final class t extends s {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f8577n;

    /* JADX WARN: Illegal instructions before constructor call */
    public t(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 4, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (ImageView) objArrMapBindings[3], (LinearLayout) objArrMapBindings[0], (ImageView) objArrMapBindings[1], (ContrastTextView) objArrMapBindings[2]);
        this.f8577n = -1L;
        this.f8570e.setTag(null);
        this.f8571h.setTag(null);
        this.f8572i.setTag(null);
        this.f8573j.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.s
    public final void c(Boolean bool) {
        this.f8575l = bool;
        synchronized (this) {
            this.f8577n |= 2;
        }
        notifyPropertyChanged(36);
        super.requestRebind();
    }

    @Override // d9.s
    public final void d(u9.c cVar) {
        this.f8574k = cVar;
        synchronized (this) {
            this.f8577n |= 1;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0034 A[PHI: r2
      0x0034: PHI (r2v1 long) = (r2v0 long), (r2v10 long) binds: [B:7:0x0019, B:19:0x0030] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int i10;
        String str;
        String strSubstring;
        synchronized (this) {
            j10 = this.f8577n;
            this.f8577n = 0L;
        }
        u9.c cVar = this.f8574k;
        Boolean bool = this.f8575l;
        long j11 = j10 & 5;
        String str2 = null;
        boolean z2 = false;
        if (j11 == 0) {
            i6 = 0;
        } else {
            boolean z3 = (cVar != null ? cVar.w : null) == null;
            if (j11 != 0) {
                j10 |= z3 ? 16L : 8L;
            }
            if (z3) {
                i6 = 8;
            } else {
                i6 = 0;
            }
        }
        long j12 = j10 & 7;
        if (j12 != 0) {
            boolean zSafeUnbox = ViewDataBinding.safeUnbox(bool);
            if (j12 != 0) {
                j10 = zSafeUnbox ? j10 | 64 : j10 | 32;
            }
            if ((j10 & 6) != 0) {
                j10 |= zSafeUnbox ? 256L : 128L;
            }
            i10 = ((j10 & 6) == 0 || zSafeUnbox) ? 0 : 8;
            z2 = zSafeUnbox;
        } else {
            i10 = 0;
        }
        if ((j10 & 96) != 0) {
            str = cVar != null ? cVar.f23710d : null;
            strSubstring = ((j10 & 64) == 0 || str == null) ? null : str.substring(1);
        } else {
            str = null;
            strSubstring = null;
        }
        long j13 = 7 & j10;
        if (j13 != 0) {
            str2 = z2 ? strSubstring : str;
        }
        if ((j10 & 5) != 0) {
            this.f8570e.setVisibility(i6);
        }
        if ((j10 & 6) != 0) {
            this.f8572i.setVisibility(i10);
        }
        if (j13 != 0) {
            TextViewBindingAdapter.setText(this.f8573j, str2);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8577n != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8577n = 4L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (39 == i6) {
            d((u9.c) obj);
        } else {
            if (36 != i6) {
                return false;
            }
            c((Boolean) obj);
        }
        return true;
    }
}
