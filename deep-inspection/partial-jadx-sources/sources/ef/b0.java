package ef;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.widget.WidgetListData;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 extends a0 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f9719h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f9720i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view);
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        this.f9720i = -1L;
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[0];
        this.f9719h = linearLayout;
        linearLayout.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ef.a0
    public final void c(WidgetListData widgetListData) {
        this.f9716e = widgetListData;
        synchronized (this) {
            this.f9720i |= 2;
        }
        notifyPropertyChanged(17);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int type;
        boolean z2;
        synchronized (this) {
            j10 = this.f9720i;
            this.f9720i = 0L;
        }
        WidgetListData widgetListData = this.f9716e;
        long j11 = j10 & 6;
        int i6 = 0;
        if (j11 != 0) {
            type = widgetListData != null ? widgetListData.getType() : 0;
            z2 = type == 4;
            if (j11 != 0) {
                j10 = z2 ? j10 | 64 : j10 | 32;
            }
        } else {
            type = 0;
            z2 = false;
        }
        boolean z3 = (j10 & 32) != 0 && type == 3;
        long j12 = j10 & 6;
        if (j12 != 0) {
            boolean z9 = z2 ? true : z3;
            if (j12 != 0) {
                j10 |= z9 ? 16L : 8L;
            }
            if (!z9) {
                i6 = 8;
            }
        }
        if ((j10 & 6) != 0) {
            this.f9719h.setVisibility(i6);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9720i != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9720i = 4L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (41 == i6) {
        } else {
            if (17 != i6) {
                return false;
            }
            c((WidgetListData) obj);
        }
        return true;
    }
}
