package de;

import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.Guideline;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends e {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final SparseIntArray f8767l;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ConstraintLayout f8768j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f8769k;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8767l = sparseIntArray;
        sparseIntArray.put(R.id.guideline_bottom, 2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public f(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, f8767l);
        super(dataBindingComponent, view, (Guideline) objArrMapBindings[1]);
        this.f8769k = -1L;
        this.f8764e.setTag(null);
        ConstraintLayout constraintLayout = (ConstraintLayout) objArrMapBindings[0];
        this.f8768j = constraintLayout;
        constraintLayout.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // de.e
    public final void c(Boolean bool) {
        this.f8765h = bool;
        synchronized (this) {
            this.f8769k |= 1;
        }
        notifyPropertyChanged(20);
        super.requestRebind();
    }

    @Override // de.e
    public final void d(Float f10) {
        this.f8766i = f10;
        synchronized (this) {
            this.f8769k |= 2;
        }
        notifyPropertyChanged(62);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        synchronized (this) {
            j10 = this.f8769k;
            this.f8769k = 0L;
        }
        Boolean bool = this.f8765h;
        Float f10 = this.f8766i;
        long j11 = j10 & 5;
        int i6 = 0;
        if (j11 != 0) {
            boolean zSafeUnbox = ViewDataBinding.safeUnbox(bool);
            if (j11 != 0) {
                j10 |= zSafeUnbox ? 16L : 8L;
            }
            if (!zSafeUnbox) {
                i6 = 8;
            }
        }
        long j12 = 6 & j10;
        float fSafeUnbox = j12 != 0 ? ViewDataBinding.safeUnbox(f10) : 0.0f;
        if (j12 != 0) {
            Guideline guideline = this.f8764e;
            gi.k.m(guideline, "guideline");
            ViewGroup.LayoutParams layoutParams = guideline.getLayoutParams();
            gi.k.k(layoutParams, "null cannot be cast to non-null type androidx.constraintlayout.widget.ConstraintLayout.LayoutParams");
            androidx.constraintlayout.widget.d dVar = (androidx.constraintlayout.widget.d) layoutParams;
            dVar.f1484c = fSafeUnbox;
            guideline.setLayoutParams(dVar);
        }
        if ((j10 & 5) != 0) {
            this.f8768j.setVisibility(i6);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8769k != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8769k = 4L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (20 == i6) {
            c((Boolean) obj);
        } else {
            if (62 != i6) {
                return false;
            }
            d((Float) obj);
        }
        return true;
    }
}
