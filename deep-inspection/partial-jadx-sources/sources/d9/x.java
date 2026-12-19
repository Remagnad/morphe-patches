package d9;

import android.util.SparseIntArray;
import android.view.View;
import androidx.cardview.widget.CardView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.EnterAnimateRecyclerView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class x extends w {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final SparseIntArray f8601j;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f8602i;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8601j = sparseIntArray;
        sparseIntArray.put(R.id.card_list, 1);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public x(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, f8601j);
        super(dataBindingComponent, view, (EnterAnimateRecyclerView) objArrMapBindings[1], (CardView) objArrMapBindings[0]);
        this.f8602i = -1L;
        this.f8598h.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        synchronized (this) {
            this.f8602i = 0L;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8602i != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8602i = 2L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (16 != i6) {
            return false;
        }
        return true;
    }
}
