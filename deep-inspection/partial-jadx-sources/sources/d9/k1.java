package d9;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.viewpager2.widget.ViewPager2;
import com.google.android.material.tabs.TabLayout;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class k1 extends j1 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final SparseIntArray f8490k;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f8491j;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8490k = sparseIntArray;
        sparseIntArray.put(R.id.viewpager, 1);
        sparseIntArray.put(R.id.tab_layout, 2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public k1(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, f8490k);
        super(dataBindingComponent, view, (TabLayout) objArrMapBindings[2], (ViewPager2) objArrMapBindings[1]);
        this.f8491j = -1L;
        ((LinearLayout) objArrMapBindings[0]).setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        synchronized (this) {
            this.f8491j = 0L;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8491j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8491j = 2L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (9 != i6) {
            return false;
        }
        return true;
    }
}
