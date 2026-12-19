package d9;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.honeyspace.search.ui.honeypot.presentation.content.AppLabelTextView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class f extends e {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final SparseIntArray f8444m;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f8445l;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8444m = sparseIntArray;
        sparseIntArray.put(R.id.tray, 2);
        sparseIntArray.put(R.id.icon, 3);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public f(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 4, (ViewDataBinding.IncludedLayouts) null, f8444m);
        super(dataBindingComponent, view, (ImageView) objArrMapBindings[3], (AppLabelTextView) objArrMapBindings[1], (LinearLayout) objArrMapBindings[2]);
        this.f8445l = -1L;
        this.f8438h.setTag(null);
        ((RelativeLayout) objArrMapBindings[0]).setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.e
    public final void c(u9.c cVar) {
        this.f8440j = cVar;
        synchronized (this) {
            this.f8445l |= 1;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        synchronized (this) {
            j10 = this.f8445l;
            this.f8445l = 0L;
        }
        u9.c cVar = this.f8440j;
        long j11 = j10 & 3;
        String str = (j11 == 0 || cVar == null) ? null : cVar.f23710d;
        if (j11 != 0) {
            TextViewBindingAdapter.setText(this.f8438h, str);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8445l != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8445l = 2L;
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
