package d9;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class u0 extends t0 {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final SparseIntArray f8587j;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f8588i;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8587j = sparseIntArray;
        sparseIntArray.put(R.id.icon, 1);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public u0(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, f8587j);
        super(dataBindingComponent, view, (ImageView) objArrMapBindings[1]);
        this.f8588i = -1L;
        ((LinearLayout) objArrMapBindings[0]).setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        synchronized (this) {
            this.f8588i = 0L;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8588i != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8588i = 2L;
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
        return true;
    }
}
