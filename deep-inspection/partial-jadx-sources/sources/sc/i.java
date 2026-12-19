package sc;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends h {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final SparseIntArray f22446m;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f22447l;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f22446m = sparseIntArray;
        sparseIntArray.put(R.id.moreIcon, 2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public i(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, f22446m);
        super(dataBindingComponent, view, (ImageButton) objArrMapBindings[2], (FrameLayout) objArrMapBindings[1]);
        this.f22447l = -1L;
        ((FrameLayout) objArrMapBindings[0]).setTag(null);
        this.f22442h.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // sc.h
    public final void c(Boolean bool) {
        this.f22444j = bool;
        synchronized (this) {
            this.f22447l |= 2;
        }
        notifyPropertyChanged(14);
        super.requestRebind();
    }

    @Override // sc.h
    public final void d(Float f10) {
        this.f22445k = f10;
        synchronized (this) {
            this.f22447l |= 1;
        }
        notifyPropertyChanged(61);
        super.requestRebind();
    }

    @Override // sc.h
    public final void e(Integer num) {
        this.f22443i = num;
        synchronized (this) {
            this.f22447l |= 4;
        }
        notifyPropertyChanged(66);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        boolean z2;
        synchronized (this) {
            j10 = this.f22447l;
            this.f22447l = 0L;
        }
        Float f10 = this.f22445k;
        Boolean bool = this.f22444j;
        Integer num = this.f22443i;
        float fSafeUnbox = (j10 & 9) != 0 ? ViewDataBinding.safeUnbox(f10) : 0.0f;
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
        if ((10 & j10) != 0) {
            this.f22442h.setClickable(z2);
        }
        if ((8 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 4) {
            this.f22442h.setContentDescription(this.f22442h.getResources().getString(R.string.options_menu) + this.f22442h.getResources().getString(R.string.accessibility_button));
        }
        if (j12 != 0) {
            this.f22442h.setVisibility(iSafeUnbox);
        }
        if ((j10 & 9) != 0) {
            gi.k.T(this.f22442h, fSafeUnbox);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f22447l != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f22447l = 8L;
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
            d((Float) obj);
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
