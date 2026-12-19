package oa;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends q implements qa.a {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final SparseIntArray f18833l;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final com.google.android.material.datepicker.s f18834j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f18835k;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f18833l = sparseIntArray;
        sparseIntArray.put(R.id.support_sort_option, 2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public r(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, f18833l);
        FrameLayout frameLayout = (FrameLayout) objArrMapBindings[0];
        ImageButton imageButton = (ImageButton) objArrMapBindings[1];
        super(dataBindingComponent, view, frameLayout, imageButton);
        this.f18835k = -1L;
        this.f18830e.setTag(null);
        this.f18831h.setTag(null);
        setRootTag(view);
        this.f18834j = new com.google.android.material.datepicker.s(1, 1, this);
        invalidateAll();
    }

    @Override // qa.a
    public final void _internalCallbackOnClick(int i6, View view) {
        ra.b bVar = this.f18832i;
        if (bVar != null) {
            um.c cVar = bVar.f21451a;
            if (cVar != null) {
            }
        }
    }

    @Override // oa.q
    public final void c(ra.b bVar) {
        this.f18832i = bVar;
        synchronized (this) {
            this.f18835k |= 1;
        }
        notifyPropertyChanged(5);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        synchronized (this) {
            j10 = this.f18835k;
            this.f18835k = 0L;
        }
        if ((j10 & 2) != 0) {
            this.f18831h.setOnClickListener(this.f18834j);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f18835k != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f18835k = 2L;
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
