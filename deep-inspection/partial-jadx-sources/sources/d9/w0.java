package d9;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class w0 extends v0 {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final SparseIntArray f8599l;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f8600k;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8599l = sparseIntArray;
        sparseIntArray.put(R.id.icon, 2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public w0(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, f8599l);
        super(dataBindingComponent, view, (ImageView) objArrMapBindings[2], (ContrastTextView) objArrMapBindings[1]);
        this.f8600k = -1L;
        this.f8595h.setTag(null);
        ((LinearLayout) objArrMapBindings[0]).setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.v0
    public final void c(u9.c cVar) {
        this.f8596i = cVar;
        synchronized (this) {
            this.f8600k |= 1;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        synchronized (this) {
            j10 = this.f8600k;
            this.f8600k = 0L;
        }
        u9.c cVar = this.f8596i;
        long j11 = j10 & 3;
        String str = (j11 == 0 || cVar == null) ? null : cVar.f23710d;
        if (j11 != 0) {
            TextViewBindingAdapter.setText(this.f8595h, str);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8600k != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8600k = 2L;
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
        c((u9.c) obj);
        return true;
    }
}
