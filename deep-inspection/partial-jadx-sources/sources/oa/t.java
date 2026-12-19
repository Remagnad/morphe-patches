package oa;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends s implements qa.a {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final SparseIntArray f18838k;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final com.google.android.material.datepicker.s f18839i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f18840j;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f18838k = sparseIntArray;
        sparseIntArray.put(R.id.support_sort_option_land, 2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public t(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, f18838k);
        int i6 = 1;
        ImageButton imageButton = (ImageButton) objArrMapBindings[1];
        super(dataBindingComponent, view, imageButton);
        this.f18840j = -1L;
        ((FrameLayout) objArrMapBindings[0]).setTag(null);
        this.f18836e.setTag(null);
        setRootTag(view);
        this.f18839i = new com.google.android.material.datepicker.s(i6, i6, this);
        invalidateAll();
    }

    @Override // qa.a
    public final void _internalCallbackOnClick(int i6, View view) {
        ra.b bVar = this.f18837h;
        if (bVar != null) {
            um.c cVar = bVar.f21451a;
            if (cVar != null) {
            }
        }
    }

    @Override // oa.s
    public final void c(ra.b bVar) {
        this.f18837h = bVar;
        synchronized (this) {
            this.f18840j |= 1;
        }
        notifyPropertyChanged(5);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        synchronized (this) {
            j10 = this.f18840j;
            this.f18840j = 0L;
        }
        if ((j10 & 2) != 0) {
            this.f18836e.setOnClickListener(this.f18839i);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f18840j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f18840j = 2L;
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
