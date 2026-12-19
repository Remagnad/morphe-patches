package d9;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;

/* JADX INFO: loaded from: classes.dex */
public final class h0 extends g0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f8458k;

    /* JADX WARN: Illegal instructions before constructor call */
    public h0(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (LinearLayout) objArrMapBindings[0], (TextView) objArrMapBindings[1]);
        this.f8458k = -1L;
        this.f8452e.setTag(null);
        this.f8453h.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.g0
    public final void c(u9.c cVar) {
        this.f8454i = cVar;
        synchronized (this) {
            this.f8458k |= 1;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        synchronized (this) {
            j10 = this.f8458k;
            this.f8458k = 0L;
        }
        u9.c cVar = this.f8454i;
        long j11 = j10 & 3;
        String str = (j11 == 0 || cVar == null) ? null : cVar.f23710d;
        if (j11 != 0) {
            TextViewBindingAdapter.setText(this.f8453h, str);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8458k != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8458k = 2L;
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
