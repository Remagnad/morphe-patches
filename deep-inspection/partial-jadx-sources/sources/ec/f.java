package ec;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.hotseat.presentation.MoreTaskRecyclerView;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends e {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final SparseIntArray f9678k;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f9679j;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f9678k = sparseIntArray;
        sparseIntArray.put(R.id.recycler_view, 1);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public f(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, f9678k);
        super(dataBindingComponent, view, (LinearLayout) objArrMapBindings[0], (MoreTaskRecyclerView) objArrMapBindings[1]);
        this.f9679j = -1L;
        this.f9675e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        synchronized (this) {
            this.f9679j = 0L;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9679j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9679j = 2L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (65 != i6) {
            return false;
        }
        this.f9677i = (RunningTaskViewModel) obj;
        return true;
    }
}
