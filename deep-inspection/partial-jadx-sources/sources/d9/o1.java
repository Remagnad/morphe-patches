package d9;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import androidx.cardview.widget.CardView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class o1 extends n1 {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final SparseIntArray f8538l;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f8539k;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8538l = sparseIntArray;
        sparseIntArray.put(R.id.web_search_frame, 1);
        sparseIntArray.put(R.id.web_container, 2);
        sparseIntArray.put(R.id.web_search_progress, 3);
        sparseIntArray.put(R.id.web_search_progress_bottom, 4);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public o1(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 5, (ViewDataBinding.IncludedLayouts) null, f8538l);
        CardView cardView = (CardView) objArrMapBindings[2];
        super(dataBindingComponent, view, cardView, (ProgressBar) objArrMapBindings[3], (View) objArrMapBindings[4]);
        this.f8539k = -1L;
        ((RelativeLayout) objArrMapBindings[0]).setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        synchronized (this) {
            this.f8539k = 0L;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8539k != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8539k = 2L;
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
