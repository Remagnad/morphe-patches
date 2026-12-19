package d9;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;

/* JADX INFO: loaded from: classes.dex */
public final class e1 extends d1 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f8443k;

    /* JADX WARN: Illegal instructions before constructor call */
    public e1(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (RelativeLayout) objArrMapBindings[0], (TextView) objArrMapBindings[1]);
        this.f8443k = -1L;
        this.f8433e.setTag(null);
        this.f8434h.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.d1
    public final void c(u9.c cVar) {
        this.f8435i = cVar;
        synchronized (this) {
            this.f8443k |= 1;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        synchronized (this) {
            j10 = this.f8443k;
            this.f8443k = 0L;
        }
        u9.c cVar = this.f8435i;
        long j11 = j10 & 3;
        String str = (j11 == 0 || cVar == null) ? null : cVar.f23710d;
        if (j11 != 0) {
            TextViewBindingAdapter.setText(this.f8434h, str);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8443k != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8443k = 2L;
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
