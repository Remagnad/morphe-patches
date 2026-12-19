package jl;

import android.content.res.Resources;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatButton;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import com.android.systemui.shared.system.QuickStepContract;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends a {

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final SparseIntArray f15723x;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final LinearLayout f15724u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final FrameLayout f15725v;
    public long w;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f15723x = sparseIntArray;
        sparseIntArray.put(R.id.about_app_name, 4);
        sparseIntArray.put(R.id.about_page_version_text, 5);
        sparseIntArray.put(R.id.about_page_body_help_text, 6);
        sparseIntArray.put(R.id.progreess_bar, 7);
        sparseIntArray.put(R.id.redirect_button, 8);
        sparseIntArray.put(R.id.retry_button, 9);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public c(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 10, (ViewDataBinding.IncludedLayouts) null, f15723x);
        super(dataBindingComponent, view, (TextView) objArrMapBindings[4], (TextView) objArrMapBindings[6], (Button) objArrMapBindings[3], null, null, (TextView) objArrMapBindings[5], null, null, null, (ProgressBar) objArrMapBindings[7], (AppCompatButton) objArrMapBindings[8], (AppCompatButton) objArrMapBindings[9]);
        this.w = -1L;
        this.f15710i.setTag(null);
        ((LinearLayout) objArrMapBindings[0]).setTag(null);
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[1];
        this.f15724u = linearLayout;
        linearLayout.setTag(null);
        FrameLayout frameLayout = (FrameLayout) objArrMapBindings[2];
        this.f15725v = frameLayout;
        frameLayout.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // jl.a
    public final void c(Boolean bool) {
        this.f15720s = bool;
        synchronized (this) {
            this.w |= 1;
        }
        notifyPropertyChanged(38);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        float dimension;
        float f10;
        float dimension2;
        Resources resources;
        int i10;
        long j11;
        long j12;
        synchronized (this) {
            j10 = this.w;
            this.w = 0L;
        }
        Boolean bool = this.f15720s;
        long j13 = j10 & 3;
        float dimension3 = 0.0f;
        if (j13 != 0) {
            boolean zSafeUnbox = ViewDataBinding.safeUnbox(bool);
            if (j13 != 0) {
                if (zSafeUnbox) {
                    j11 = j10 | 8 | 32 | 128 | 512;
                    j12 = QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                } else {
                    j11 = j10 | 4 | 16 | 64 | 256;
                    j12 = QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                }
                j10 = j11 | j12;
            }
            float dimension4 = this.f15724u.getResources().getDimension(zSafeUnbox ? R.dimen.about_page_body_padding_start_tablet : R.dimen.about_page_body_padding_start);
            dimension2 = zSafeUnbox ? this.f15725v.getResources().getDimension(R.dimen.about_page_license_padding_end_tablet) : 0.0f;
            dimension3 = zSafeUnbox ? this.f15725v.getResources().getDimension(R.dimen.about_page_license_padding_start_tablet) : 0.0f;
            i6 = zSafeUnbox ? 16 : 17;
            if (zSafeUnbox) {
                resources = this.f15724u.getResources();
                i10 = R.dimen.about_page_body_padding_end_tablet;
            } else {
                resources = this.f15724u.getResources();
                i10 = R.dimen.about_page_body_padding_end;
            }
            dimension = resources.getDimension(i10);
            float f11 = dimension3;
            dimension3 = dimension4;
            f10 = f11;
        } else {
            i6 = 0;
            dimension = 0.0f;
            f10 = 0.0f;
            dimension2 = 0.0f;
        }
        if ((j10 & 3) != 0) {
            Button button = this.f15710i;
            k.m(button, "button");
            ViewGroup.LayoutParams layoutParams = button.getLayoutParams();
            k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            ((FrameLayout.LayoutParams) layoutParams).gravity = i6;
            ViewBindingAdapter.setPaddingStart(this.f15724u, dimension3);
            ViewBindingAdapter.setPaddingEnd(this.f15724u, dimension);
            ViewBindingAdapter.setPaddingStart(this.f15725v, f10);
            ViewBindingAdapter.setPaddingEnd(this.f15725v, dimension2);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.w != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.w = 2L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (38 != i6) {
            return false;
        }
        c((Boolean) obj);
        return true;
    }
}
