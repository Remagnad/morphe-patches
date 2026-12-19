package ef;

import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import androidx.appcompat.widget.AppCompatImageView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends u {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f9822j;

    public v(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (AppCompatImageView) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f9822j = -1L;
        this.f9819e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ef.u
    public final void c(WidgetListData widgetListData) {
        this.f9820h = widgetListData;
        synchronized (this) {
            this.f9822j |= 1;
        }
        notifyPropertyChanged(17);
        super.requestRebind();
    }

    @Override // ef.u
    public final void d(WidgetListViewModel widgetListViewModel) {
        this.f9821i = widgetListViewModel;
        synchronized (this) {
            this.f9822j |= 2;
        }
        notifyPropertyChanged(41);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0034  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int i10;
        synchronized (this) {
            j10 = this.f9822j;
            this.f9822j = 0L;
        }
        WidgetListData widgetListData = this.f9820h;
        WidgetListViewModel widgetListViewModel = this.f9821i;
        long j11 = 5 & j10;
        Drawable icon = (j11 == 0 || widgetListData == null) ? null : widgetListData.getIcon();
        long j12 = j10 & 6;
        if (j12 == 0) {
            i6 = 0;
            i10 = 0;
        } else {
            ff.d dVar = widgetListViewModel != null ? widgetListViewModel.F : null;
            ff.a aVar = dVar != null ? dVar.f11223i : null;
            if (aVar != null) {
                i6 = aVar.f11192i;
                i10 = aVar.f11193j;
            } else {
                i6 = 0;
                i10 = 0;
            }
        }
        if (j11 != 0) {
            this.f9819e.setImageDrawable(icon);
        }
        if (j12 != 0) {
            AppCompatImageView appCompatImageView = this.f9819e;
            gi.k.m(appCompatImageView, "view");
            appCompatImageView.getLayoutParams().height = i6;
            zn.a.e0(this.f9819e, i10);
            AppCompatImageView appCompatImageView2 = this.f9819e;
            gi.k.m(appCompatImageView2, "view");
            appCompatImageView2.getLayoutParams().width = i6;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9822j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9822j = 4L;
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
