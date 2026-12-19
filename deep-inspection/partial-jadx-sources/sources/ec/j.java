package ec;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.RecyclerView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends i {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final SparseIntArray f9689j;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f9690i;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f9689j = sparseIntArray;
        sparseIntArray.put(R.id.preview_window_recycler_view, 1);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public j(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, f9689j);
        super(dataBindingComponent, view, (FrameLayout) objArrMapBindings[0], (RecyclerView) objArrMapBindings[1]);
        this.f9690i = -1L;
        this.f9687e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        synchronized (this) {
            this.f9690i = 0L;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9690i != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9690i = 1L;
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
