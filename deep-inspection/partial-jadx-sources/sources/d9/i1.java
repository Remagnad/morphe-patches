package d9;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class i1 extends h1 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final SparseIntArray f8471k;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f8472j;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8471k = sparseIntArray;
        sparseIntArray.put(R.id.third_party_permission_title, 1);
        sparseIntArray.put(R.id.third_party_permission_content, 2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public i1(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, f8471k);
        super(dataBindingComponent, view, (TextView) objArrMapBindings[2], (TextView) objArrMapBindings[1]);
        this.f8472j = -1L;
        ((ScrollView) objArrMapBindings[0]).setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        synchronized (this) {
            this.f8472j = 0L;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8472j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8472j = 1L;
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
