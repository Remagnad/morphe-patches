package de;

import android.content.res.Resources;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends o {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final LinearLayout f8809j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f8810k;

    /* JADX WARN: Illegal instructions before constructor call */
    public p(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (TextView) objArrMapBindings[1]);
        this.f8810k = -1L;
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[0];
        this.f8809j = linearLayout;
        linearLayout.setTag(null);
        this.f8807e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // de.o
    public final void c(pe.g gVar) {
        this.f8808h = gVar;
        synchronized (this) {
            this.f8810k |= 1;
        }
        notifyPropertyChanged(58);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:45:0x0088  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        String str;
        boolean zF;
        boolean zE;
        float f10;
        synchronized (this) {
            j10 = this.f8810k;
            this.f8810k = 0L;
        }
        pe.g gVar = this.f8808h;
        long j11 = j10 & 3;
        Resources resources = null;
        String strC = null;
        if (j11 != 0) {
            Resources resources2 = getRoot().getContext().getResources();
            if (gVar != null) {
                strC = gVar.c();
                zE = gVar.e();
                zF = gVar.f();
            } else {
                zF = false;
                zE = false;
            }
            if (j11 != 0) {
                j10 = zE ? j10 | 8 : j10 | 4;
            }
            str = strC;
            resources = resources2;
        } else {
            str = null;
            zF = false;
            zE = false;
        }
        boolean z2 = (4 & j10) != 0 ? !zF : false;
        long j12 = j10 & 3;
        if (j12 != 0) {
            if (zE) {
                z2 = true;
            }
            if (j12 != 0) {
                j10 = z2 ? j10 | 32 : j10 | 16;
            }
        } else {
            z2 = false;
        }
        int i6 = (j10 & 32) != 0 ? R.integer.task_menu_dimmed_alpha : 0;
        int i10 = (j10 & 16) != 0 ? R.integer.task_menu_alpha : 0;
        long j13 = j10 & 3;
        if (j13 == 0) {
            f10 = 0.0f;
        } else {
            if (!z2) {
                i6 = i10;
            }
            if (resources != null) {
                f10 = resources.getFloat(i6);
            } else {
                f10 = 0.0f;
            }
        }
        if (j13 != 0) {
            this.f8809j.setEnabled(zF);
            TextViewBindingAdapter.setText(this.f8807e, str);
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f8807e.setAlpha(f10);
            }
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8810k != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8810k = 2L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (58 != i6) {
            return false;
        }
        c((pe.g) obj);
        return true;
    }
}
