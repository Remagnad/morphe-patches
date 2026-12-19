package da;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class b extends a {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final SparseIntArray f8626m;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f8627l;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8626m = sparseIntArray;
        sparseIntArray.put(R.id.collapsingToolbarLayout, 1);
        sparseIntArray.put(R.id.toolbar, 2);
        sparseIntArray.put(R.id.content_start_pane, 3);
        sparseIntArray.put(R.id.content_new, 4);
        sparseIntArray.put(R.id.content_end_pane, 5);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 6, (ViewDataBinding.IncludedLayouts) null, f8626m);
        super(dataBindingComponent, view, (LinearLayout) objArrMapBindings[5], (RelativeLayout) objArrMapBindings[4], (LinearLayout) objArrMapBindings[3], (CoordinatorLayout) objArrMapBindings[0], (Toolbar) objArrMapBindings[2]);
        this.f8627l = -1L;
        this.f8624j.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        synchronized (this) {
            this.f8627l = 0L;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8627l != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8627l = 1L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        return true;
    }
}
