package ef;

import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.LifecycleOwner;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListHeaderContainer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends q {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f9813r;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f9814q;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(8);
        f9813r = includedLayouts;
        includedLayouts.setIncludes(1, new String[]{"selected_header_view", "list_header_icon", "list_header_label", "list_header_count", "list_header_toggle"}, new int[]{3, 4, 5, 6, 7}, new int[]{R.layout.selected_header_view, R.layout.list_header_icon, R.layout.list_header_label, R.layout.list_header_count, R.layout.list_header_toggle});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public r(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 8, f9813r, (SparseIntArray) null);
        super(dataBindingComponent, view, (s) objArrMapBindings[6], (ListHeaderContainer) objArrMapBindings[1], (View) objArrMapBindings[2], (u) objArrMapBindings[4], (w) objArrMapBindings[5], (a0) objArrMapBindings[3], (y) objArrMapBindings[7]);
        this.f9814q = -1L;
        setContainedBinding(this.f9804e);
        this.f9805h.setTag(null);
        this.f9806i.setTag(null);
        setContainedBinding(this.f9807j);
        setContainedBinding(this.f9808k);
        ((LinearLayout) objArrMapBindings[0]).setTag(null);
        setContainedBinding(this.f9809l);
        setContainedBinding(this.f9810m);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ef.q
    public final void c(WidgetListData widgetListData) {
        this.f9811n = widgetListData;
        synchronized (this) {
            this.f9814q |= 64;
        }
        notifyPropertyChanged(17);
        super.requestRebind();
    }

    @Override // ef.q
    public final void d(WidgetListViewModel widgetListViewModel) {
        this.f9812o = widgetListViewModel;
        synchronized (this) {
            this.f9814q |= 32;
        }
        notifyPropertyChanged(41);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int colorFromResource;
        ff.d dVar;
        boolean zD;
        boolean z2;
        synchronized (this) {
            j10 = this.f9814q;
            this.f9814q = 0L;
        }
        WidgetListViewModel widgetListViewModel = this.f9812o;
        WidgetListData widgetListData = this.f9811n;
        long j11 = j10 & 160;
        Drawable drawable = null;
        int i6 = 0;
        if (j11 != 0) {
            if (widgetListViewModel != null) {
                zD = widgetListViewModel.d();
                z2 = widgetListViewModel.f7435p;
                dVar = widgetListViewModel.F;
            } else {
                dVar = null;
                zD = false;
                z2 = false;
            }
            if (j11 != 0) {
                j10 |= zD ? QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED : QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
            }
            if ((j10 & 160) != 0) {
                j10 |= z2 ? 512L : 256L;
            }
            colorFromResource = ViewDataBinding.getColorFromResource(this.f9806i, zD ? R.color.list_header_contract_color : R.color.list_theme_color);
            Drawable drawableE = z2 ? null : k9.c.E(this.f9805h.getContext(), R.drawable.ripple_widget_header_bg);
            ff.a aVar = dVar != null ? dVar.f11223i : null;
            i6 = aVar != null ? aVar.f11195l : 0;
            drawable = drawableE;
        } else {
            colorFromResource = 0;
        }
        long j12 = 192 & j10;
        if ((j10 & 160) != 0) {
            zn.a.d0(this.f9804e.getRoot(), i6);
            this.f9804e.d(widgetListViewModel);
            ViewBindingAdapter.setBackground(this.f9805h, drawable);
            zn.a.Z(colorFromResource, this.f9806i);
            this.f9807j.d(widgetListViewModel);
            this.f9808k.d(widgetListViewModel);
            this.f9809l.getClass();
            this.f9810m.d(widgetListViewModel);
        }
        if (j12 != 0) {
            this.f9804e.c(widgetListData);
            this.f9807j.c(widgetListData);
            this.f9808k.c(widgetListData);
        }
        ViewDataBinding.executeBindingsOn(this.f9809l);
        ViewDataBinding.executeBindingsOn(this.f9807j);
        ViewDataBinding.executeBindingsOn(this.f9808k);
        ViewDataBinding.executeBindingsOn(this.f9804e);
        ViewDataBinding.executeBindingsOn(this.f9810m);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f9814q != 0) {
                return true;
            }
            return this.f9809l.hasPendingBindings() || this.f9807j.hasPendingBindings() || this.f9808k.hasPendingBindings() || this.f9804e.hasPendingBindings() || this.f9810m.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9814q = 128L;
        }
        this.f9809l.invalidateAll();
        this.f9807j.invalidateAll();
        this.f9808k.invalidateAll();
        this.f9804e.invalidateAll();
        this.f9810m.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9814q |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9814q |= 2;
            }
            return true;
        }
        if (i6 == 2) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9814q |= 4;
            }
            return true;
        }
        if (i6 == 3) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9814q |= 8;
            }
            return true;
        }
        if (i6 != 4) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f9814q |= 16;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f9809l.setLifecycleOwner(lifecycleOwner);
        this.f9807j.setLifecycleOwner(lifecycleOwner);
        this.f9808k.setLifecycleOwner(lifecycleOwner);
        this.f9804e.setLifecycleOwner(lifecycleOwner);
        this.f9810m.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (41 == i6) {
            d((WidgetListViewModel) obj);
        } else {
            if (17 != i6) {
                return false;
            }
            c((WidgetListData) obj);
        }
        return true;
    }
}
