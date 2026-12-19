package ec;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.sdk.source.entity.IconItem;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final SparseIntArray f9673l;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f9674k;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f9673l = sparseIntArray;
        sparseIntArray.put(R.id.icon_container, 1);
        sparseIntArray.put(R.id.icon_label, 2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public d(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, f9673l);
        super(dataBindingComponent, view, (FrameLayout) objArrMapBindings[1], (TextView) objArrMapBindings[2]);
        this.f9674k = -1L;
        ((LinearLayout) objArrMapBindings[0]).setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        synchronized (this) {
            this.f9674k = 0L;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9674k != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9674k = 4L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (39 == i6) {
        } else {
            if (2 != i6) {
                return false;
            }
            this.f9672i = (IconItem) obj;
        }
        return true;
    }
}
