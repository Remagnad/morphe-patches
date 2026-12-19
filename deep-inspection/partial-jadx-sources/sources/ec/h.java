package ec;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends g {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final SparseIntArray f9685m;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f9686l;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f9685m = sparseIntArray;
        sparseIntArray.put(R.id.background_view, 1);
        sparseIntArray.put(R.id.thumbnail, 2);
        sparseIntArray.put(R.id.close, 3);
        sparseIntArray.put(R.id.title, 4);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public h(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 5, (ViewDataBinding.IncludedLayouts) null, f9685m);
        super(dataBindingComponent, view, (ImageView) objArrMapBindings[3], (ConstraintLayout) objArrMapBindings[0], (ImageView) objArrMapBindings[2], (TextView) objArrMapBindings[4]);
        this.f9686l = -1L;
        this.f9682h.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        synchronized (this) {
            this.f9686l = 0L;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9686l != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9686l = 1L;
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
