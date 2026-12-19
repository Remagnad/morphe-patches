package oa;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends w implements qa.a {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final com.google.android.material.datepicker.s f18845i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f18846j;

    /* JADX WARN: Illegal instructions before constructor call */
    public x(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        int i6 = 1;
        super(dataBindingComponent, view, (ImageButton) objArrMapBindings[1]);
        this.f18846j = -1L;
        ((FrameLayout) objArrMapBindings[0]).setTag(null);
        this.f18843e.setTag(null);
        setRootTag(view);
        this.f18845i = new com.google.android.material.datepicker.s(i6, i6, this);
        invalidateAll();
    }

    @Override // qa.a
    public final void _internalCallbackOnClick(int i6, View view) {
        ra.b bVar = this.f18844h;
        if (bVar != null) {
            um.a aVar = bVar.f21452b;
            if (aVar != null) {
            }
        }
    }

    @Override // oa.w
    public final void c(ra.b bVar) {
        this.f18844h = bVar;
        synchronized (this) {
            this.f18846j |= 1;
        }
        notifyPropertyChanged(5);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        synchronized (this) {
            j10 = this.f18846j;
            this.f18846j = 0L;
        }
        if ((j10 & 2) != 0) {
            this.f18843e.setOnClickListener(this.f18845i);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f18846j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f18846j = 2L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (5 != i6) {
            return false;
        }
        c((ra.b) obj);
        return true;
    }
}
