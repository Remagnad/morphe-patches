package ef;

import android.util.SparseIntArray;
import android.view.View;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends s {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f9818j;

    public t(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (AppCompatTextView) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f9818j = -1L;
        this.f9815e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ef.s
    public final void c(WidgetListData widgetListData) {
        this.f9816h = widgetListData;
        synchronized (this) {
            this.f9818j |= 1;
        }
        notifyPropertyChanged(17);
        super.requestRebind();
    }

    @Override // ef.s
    public final void d(WidgetListViewModel widgetListViewModel) {
        this.f9817i = widgetListViewModel;
        synchronized (this) {
            this.f9818j |= 2;
        }
        notifyPropertyChanged(41);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        synchronized (this) {
            j10 = this.f9818j;
            this.f9818j = 0L;
        }
        WidgetListData widgetListData = this.f9816h;
        WidgetListViewModel widgetListViewModel = this.f9817i;
        String totalCount = ((j10 & 5) == 0 || widgetListData == null) ? null : widgetListData.getTotalCount();
        long j11 = j10 & 6;
        int colorFromResource = 0;
        if (j11 != 0) {
            boolean zD = widgetListViewModel != null ? widgetListViewModel.d() : false;
            if (j11 != 0) {
                j10 |= zD ? 16L : 8L;
            }
            colorFromResource = ViewDataBinding.getColorFromResource(this.f9815e, zD ? R.color.list_header_count_color : R.color.list_theme_color);
        }
        if ((j10 & 5) != 0) {
            TextViewBindingAdapter.setText(this.f9815e, totalCount);
        }
        if ((j10 & 6) != 0) {
            zn.a.Z(colorFromResource, this.f9815e);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9818j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9818j = 4L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (17 == i6) {
            c((WidgetListData) obj);
        } else {
            if (41 != i6) {
                return false;
            }
            d((WidgetListViewModel) obj);
        }
        return true;
    }
}
