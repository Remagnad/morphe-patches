package sc;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends l {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final SparseIntArray f22465l;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f22466k;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f22465l = sparseIntArray;
        sparseIntArray.put(R.id.searchIcon, 2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public n(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, f22465l);
        super(dataBindingComponent, view, (FrameLayout) objArrMapBindings[1]);
        this.f22466k = -1L;
        ((FrameLayout) objArrMapBindings[0]).setTag(null);
        this.f22459e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // sc.l
    public final void c(Boolean bool) {
        this.f22461i = bool;
        synchronized (this) {
            this.f22466k |= 2;
        }
        notifyPropertyChanged(14);
        super.requestRebind();
    }

    @Override // sc.l
    public final void d(Float f10) {
        this.f22462j = f10;
    }

    @Override // sc.l
    public final void e(Integer num) {
        this.f22460h = num;
        synchronized (this) {
            this.f22466k |= 4;
        }
        notifyPropertyChanged(66);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        boolean z2;
        synchronized (this) {
            j10 = this.f22466k;
            this.f22466k = 0L;
        }
        Boolean bool = this.f22461i;
        Integer num = this.f22460h;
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
            this.f22459e.setClickable(z2);
        }
        if ((j10 & 8) != 0 && ViewDataBinding.getBuildSdkInt() >= 4) {
            this.f22459e.setContentDescription(this.f22459e.getResources().getString(R.string.recents_app_search) + this.f22459e.getResources().getString(R.string.accessibility_button));
        }
        if (j12 != 0) {
            this.f22459e.setVisibility(iSafeUnbox);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f22466k != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f22466k = 8L;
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
            this.f22462j = (Float) obj;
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
