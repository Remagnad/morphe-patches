package d9;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class g1 extends f1 {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final SparseIntArray f8455j;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f8456i;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8455j = sparseIntArray;
        sparseIntArray.put(R.id.terms_and_conditions_scrollview, 1);
        sparseIntArray.put(R.id.terms_and_conditions_container, 2);
        sparseIntArray.put(R.id.app_content, 3);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public g1(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 4, (ViewDataBinding.IncludedLayouts) null, f8455j);
        TextView textView = (TextView) objArrMapBindings[3];
        super(dataBindingComponent, view, textView);
        this.f8456i = -1L;
        ((LinearLayout) objArrMapBindings[0]).setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        synchronized (this) {
            this.f8456i = 0L;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8456i != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8456i = 1L;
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
