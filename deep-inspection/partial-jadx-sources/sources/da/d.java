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
public final class d extends c {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final SparseIntArray f8633m;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f8634l;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8633m = sparseIntArray;
        sparseIntArray.put(R.id.toolbar, 1);
        sparseIntArray.put(R.id.content_start_pane, 2);
        sparseIntArray.put(R.id.content_new, 3);
        sparseIntArray.put(android.R.id.list, 4);
        sparseIntArray.put(R.id.content_end_pane, 5);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public d(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 6, (ViewDataBinding.IncludedLayouts) null, f8633m);
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[5];
        RelativeLayout relativeLayout = (RelativeLayout) objArrMapBindings[3];
        LinearLayout linearLayout2 = (LinearLayout) objArrMapBindings[2];
        super(dataBindingComponent, view, linearLayout, relativeLayout, linearLayout2, (CoordinatorLayout) objArrMapBindings[0], (Toolbar) objArrMapBindings[1]);
        this.f8634l = -1L;
        this.f8631j.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        synchronized (this) {
            this.f8634l = 0L;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8634l != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8634l = 1L;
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
