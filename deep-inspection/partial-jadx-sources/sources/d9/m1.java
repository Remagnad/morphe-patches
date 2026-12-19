package d9;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;

/* JADX INFO: loaded from: classes.dex */
public final class m1 extends l1 {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f8522m;

    /* JADX WARN: Illegal instructions before constructor call */
    public m1(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 4, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (LinearLayout) objArrMapBindings[0], (TextView) objArrMapBindings[2], (TextView) objArrMapBindings[3], (TextView) objArrMapBindings[1]);
        this.f8522m = -1L;
        this.f8508e.setTag(null);
        this.f8509h.setTag(null);
        this.f8510i.setTag(null);
        this.f8511j.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.l1
    public final void c(u9.c cVar) {
        this.f8512k = cVar;
        synchronized (this) {
            this.f8522m |= 1;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        String str;
        String str2;
        int i6;
        int i10;
        String str3;
        synchronized (this) {
            j10 = this.f8522m;
            this.f8522m = 0L;
        }
        u9.c cVar = this.f8512k;
        long j11 = j10 & 3;
        String str4 = null;
        int i11 = 0;
        if (j11 != 0) {
            if (cVar != null) {
                str4 = cVar.f23710d;
                str3 = cVar.f23712f;
                str = cVar.f23711e;
            } else {
                str = null;
                str3 = null;
            }
            boolean z2 = str4 != null;
            boolean z3 = str3 != null;
            boolean z9 = str != null;
            if (j11 != 0) {
                j10 |= z2 ? 32L : 16L;
            }
            if ((j10 & 3) != 0) {
                j10 |= z3 ? 8L : 4L;
            }
            if ((j10 & 3) != 0) {
                j10 |= z9 ? 128L : 64L;
            }
            i10 = z2 ? 0 : 8;
            int i12 = z3 ? 0 : 8;
            str2 = str4;
            str4 = str3;
            i6 = z9 ? 0 : 8;
            i11 = i12;
        } else {
            str = null;
            str2 = null;
            i6 = 0;
            i10 = 0;
        }
        if ((j10 & 3) != 0) {
            TextViewBindingAdapter.setText(this.f8509h, str4);
            this.f8509h.setVisibility(i11);
            TextViewBindingAdapter.setText(this.f8510i, str);
            this.f8510i.setVisibility(i6);
            TextViewBindingAdapter.setText(this.f8511j, str2);
            this.f8511j.setVisibility(i10);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8522m != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8522m = 2L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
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
