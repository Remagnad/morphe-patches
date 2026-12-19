package ef;

import android.content.res.Resources;
import android.graphics.LightingColorFilter;
import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import androidx.appcompat.widget.AppCompatCheckBox;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.CompoundButtonBindingAdapter;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class z extends y {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f9832j;

    public z(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (AppCompatCheckBox) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f9832j = -1L;
        this.f9829e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ef.y
    public final void c(WidgetListData widgetListData) {
        this.f9830h = widgetListData;
        synchronized (this) {
            this.f9832j |= 2;
        }
        notifyPropertyChanged(17);
        super.requestRebind();
    }

    @Override // ef.y
    public final void d(WidgetListViewModel widgetListViewModel) {
        this.f9831i = widgetListViewModel;
        synchronized (this) {
            this.f9832j |= 1;
        }
        notifyPropertyChanged(41);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int colorFromResource;
        int i10;
        boolean z2;
        ff.d dVar;
        boolean zD;
        boolean z3;
        synchronized (this) {
            j10 = this.f9832j;
            this.f9832j = 0L;
        }
        WidgetListViewModel widgetListViewModel = this.f9831i;
        WidgetListData widgetListData = this.f9830h;
        long j11 = j10 & 5;
        if (j11 != 0) {
            if (widgetListViewModel != null) {
                zD = widgetListViewModel.d();
                z3 = widgetListViewModel.f7435p;
                dVar = widgetListViewModel.F;
            } else {
                dVar = null;
                zD = false;
                z3 = false;
            }
            if (j11 != 0) {
                j10 |= zD ? 256L : 128L;
            }
            if ((j10 & 5) != 0) {
                j10 |= z3 ? 16L : 8L;
            }
            colorFromResource = ViewDataBinding.getColorFromResource(this.f9829e, zD ? R.color.list_header_toggle_button_color : R.color.list_theme_color);
            i10 = z3 ? 8 : 0;
            ff.a aVar = dVar != null ? dVar.f11223i : null;
            i6 = aVar != null ? aVar.f11196m : 0;
        } else {
            i6 = 0;
            colorFromResource = 0;
            i10 = 0;
        }
        long j12 = j10 & 6;
        if (j12 != 0) {
            z2 = (widgetListData != null ? widgetListData.getType() : 0) == 4;
            if (j12 != 0) {
                j10 |= z2 ? 64L : 32L;
            }
        } else {
            z2 = false;
        }
        if ((6 & j10) != 0) {
            CompoundButtonBindingAdapter.setChecked(this.f9829e, z2);
        }
        if ((j10 & 5) != 0) {
            AppCompatCheckBox appCompatCheckBox = this.f9829e;
            gi.k.m(appCompatCheckBox, "view");
            Resources resources = appCompatCheckBox.getContext().getResources();
            ThreadLocal threadLocal = q0.p.f20480a;
            Drawable drawableA = q0.i.a(resources, R.drawable.list_header_toggle_btn, null);
            if (drawableA != null) {
                drawableA.setColorFilter(new LightingColorFilter(colorFromResource, 0));
            }
            appCompatCheckBox.setButtonDrawable(drawableA);
            zn.a.d0(this.f9829e, i6);
            this.f9829e.setVisibility(i10);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9832j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9832j = 4L;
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
