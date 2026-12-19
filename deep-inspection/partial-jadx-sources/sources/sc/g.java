package sc;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends e {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final SparseIntArray f22439m;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f22440l;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f22439m = sparseIntArray;
        sparseIntArray.put(R.id.moreIcon, 2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public g(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, f22439m);
        super(dataBindingComponent, view, (ImageButton) objArrMapBindings[2], (FrameLayout) objArrMapBindings[1]);
        this.f22440l = -1L;
        ((FrameLayout) objArrMapBindings[0]).setTag(null);
        this.f22433h.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // sc.e
    public final void c(Boolean bool) {
        this.f22435j = bool;
        synchronized (this) {
            this.f22440l |= 2;
        }
        notifyPropertyChanged(14);
        super.requestRebind();
    }

    @Override // sc.e
    public final void d(Float f10) {
        this.f22436k = f10;
    }

    @Override // sc.e
    public final void e(Integer num) {
        this.f22434i = num;
        synchronized (this) {
            this.f22440l |= 4;
        }
        notifyPropertyChanged(66);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        boolean z2;
        synchronized (this) {
            j10 = this.f22440l;
            this.f22440l = 0L;
        }
        Boolean bool = this.f22435j;
        Integer num = this.f22434i;
        long j11 = j10 & 10;
        if (j11 != 0) {
            boolean zSafeUnbox = ViewDataBinding.safeUnbox(bool);
            if (j11 != 0) {
                j10 |= zSafeUnbox ? 32L : 16L;
            }
            z2 = !zSafeUnbox;
        } else {
            z2 = false;
        }
        long j12 = 12 & j10;
        int iSafeUnbox = j12 != 0 ? ViewDataBinding.safeUnbox(num) : 0;
        if ((j10 & 10) != 0) {
            this.f22433h.setClickable(z2);
        }
        if ((j10 & 8) != 0 && ViewDataBinding.getBuildSdkInt() >= 4) {
            this.f22433h.setContentDescription(this.f22433h.getResources().getString(R.string.options_menu) + this.f22433h.getResources().getString(R.string.accessibility_button));
        }
        if (j12 != 0) {
            this.f22433h.setVisibility(iSafeUnbox);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f22440l != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f22440l = 8L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (61 == i6) {
            this.f22436k = (Float) obj;
        } else if (14 == i6) {
            c((Boolean) obj);
        } else {
            if (66 != i6) {
                return false;
            }
            e((Integer) obj);
        }
        return true;
    }
}
