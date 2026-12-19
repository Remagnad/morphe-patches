package ef;

import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends i {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f9777j;

    public j(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (LinearLayout) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f9777j = -1L;
        this.f9769e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ef.i
    public final void c(WidgetListViewModel widgetListViewModel) {
        this.f9771i = widgetListViewModel;
        synchronized (this) {
            this.f9777j |= 2;
        }
        notifyPropertyChanged(41);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        Drawable drawable;
        int i10;
        ff.d dVar;
        synchronized (this) {
            j10 = this.f9777j;
            this.f9777j = 0L;
        }
        WidgetListViewModel widgetListViewModel = this.f9771i;
        long j11 = j10 & 6;
        Drawable drawable2 = null;
        if (j11 == 0) {
            i6 = 0;
            drawable = drawable2;
            i10 = 0;
        } else {
            if (widgetListViewModel != null) {
                drawable = widgetListViewModel.f7426e.getResources().getDrawable(widgetListViewModel.d() ? R.drawable.list_expand_bg : R.drawable.list_expand_theme_bg, null);
                dVar = widgetListViewModel.F;
            } else {
                drawable = null;
                dVar = null;
            }
            ff.a aVar = dVar != null ? dVar.f11223i : null;
            if (aVar != null) {
                i6 = aVar.f11202s;
                i10 = aVar.f11203t;
            } else {
                drawable2 = drawable;
                i6 = 0;
                drawable = drawable2;
                i10 = 0;
            }
        }
        if (j11 != 0) {
            ViewBindingAdapter.setPaddingTop(this.f9769e, i10);
            float f10 = i6;
            ViewBindingAdapter.setPaddingStart(this.f9769e, f10);
            ViewBindingAdapter.setPaddingEnd(this.f9769e, f10);
            ViewBindingAdapter.setBackground(this.f9769e, drawable);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9777j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9777j = 4L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (21 == i6) {
            this.f9770h = (WidgetExpandViewModel) obj;
        } else {
            if (41 != i6) {
                return false;
            }
            c((WidgetListViewModel) obj);
        }
        return true;
    }
}
