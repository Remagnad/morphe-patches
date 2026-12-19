package ec;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.sdk.source.entity.IconItem;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends k {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f9694j;

    public l(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (FrameLayout) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f9694j = -1L;
        this.f9692e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ec.k
    public final void c(IconItem iconItem) {
        this.f9693h = iconItem;
        synchronized (this) {
            this.f9694j |= 4;
        }
        notifyPropertyChanged(2);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        synchronized (this) {
            j10 = this.f9694j;
            this.f9694j = 0L;
        }
        IconItem iconItem = this.f9693h;
        long j11 = j10 & 13;
        int i6 = 0;
        if (j11 != 0) {
            MutableLiveData<Boolean> drag = iconItem != null ? iconItem.getDrag() : null;
            updateLiveDataRegistration(0, drag);
            boolean zSafeUnbox = ViewDataBinding.safeUnbox(drag != null ? drag.getValue() : null);
            if (j11 != 0) {
                j10 |= zSafeUnbox ? 32L : 16L;
            }
            if (zSafeUnbox) {
                i6 = 4;
            }
        }
        if ((j10 & 13) != 0) {
            this.f9692e.setVisibility(i6);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9694j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9694j = 8L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 != 0) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f9694j |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (39 == i6) {
        } else {
            if (2 != i6) {
                return false;
            }
            c((IconItem) obj);
        }
        return true;
    }
}
