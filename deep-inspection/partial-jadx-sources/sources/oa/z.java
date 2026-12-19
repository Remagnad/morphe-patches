package oa;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TableRow;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class z extends y {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final SparseIntArray f18854o;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f18855n;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f18854o = sparseIntArray;
        sparseIntArray.put(R.id.row_sort_custom_wrapper, 1);
        sparseIntArray.put(R.id.sort_custom_textview, 2);
        sparseIntArray.put(R.id.sort_custom_icon, 3);
        sparseIntArray.put(R.id.row_sort_alphabet_wrapper, 4);
        sparseIntArray.put(R.id.sort_alphabet_textview, 5);
        sparseIntArray.put(R.id.sort_alphabet_icon, 6);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public z(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 7, (ViewDataBinding.IncludedLayouts) null, f18854o);
        super(dataBindingComponent, view, (TableRow) objArrMapBindings[4], (TableRow) objArrMapBindings[1], (ImageView) objArrMapBindings[6], (TextView) objArrMapBindings[5], (ImageView) objArrMapBindings[3], (TextView) objArrMapBindings[2]);
        this.f18855n = -1L;
        ((RelativeLayout) objArrMapBindings[0]).setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        synchronized (this) {
            this.f18855n = 0L;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f18855n != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f18855n = 1L;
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
