package jl;

import android.content.res.Resources;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatButton;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {
    public static final SparseIntArray w;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final LinearLayout f15721u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public long f15722v;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        w = sparseIntArray;
        sparseIntArray.put(R.id.blank_top_view, 2);
        sparseIntArray.put(R.id.about_page_main_view, 3);
        sparseIntArray.put(R.id.about_app_name, 4);
        sparseIntArray.put(R.id.about_page_version_text, 5);
        sparseIntArray.put(R.id.about_page_body_help_text, 6);
        sparseIntArray.put(R.id.progreess_bar, 7);
        sparseIntArray.put(R.id.redirect_button, 8);
        sparseIntArray.put(R.id.retry_button, 9);
        sparseIntArray.put(R.id.blank_mid_view, 10);
        sparseIntArray.put(R.id.about_page_license_container, 11);
        sparseIntArray.put(R.id.about_page_licence_button, 12);
        sparseIntArray.put(R.id.blank_bot_view, 13);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 14, (ViewDataBinding.IncludedLayouts) null, w);
        super(dataBindingComponent, view, (TextView) objArrMapBindings[4], (TextView) objArrMapBindings[6], (Button) objArrMapBindings[12], (LinearLayout) objArrMapBindings[11], (LinearLayout) objArrMapBindings[3], (TextView) objArrMapBindings[5], (View) objArrMapBindings[13], (View) objArrMapBindings[10], (View) objArrMapBindings[2], (ProgressBar) objArrMapBindings[7], (AppCompatButton) objArrMapBindings[8], (AppCompatButton) objArrMapBindings[9]);
        this.f15722v = -1L;
        ((LinearLayout) objArrMapBindings[0]).setTag(null);
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[1];
        this.f15721u = linearLayout;
        linearLayout.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // jl.a
    public final void c(Boolean bool) {
        this.f15720s = bool;
        synchronized (this) {
            this.f15722v |= 1;
        }
        notifyPropertyChanged(38);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float dimension;
        float dimension2;
        Resources resources;
        int i6;
        long j11;
        long j12;
        synchronized (this) {
            j10 = this.f15722v;
            this.f15722v = 0L;
        }
        Boolean bool = this.f15720s;
        long j13 = j10 & 3;
        if (j13 != 0) {
            boolean zSafeUnbox = ViewDataBinding.safeUnbox(bool);
            if (j13 != 0) {
                if (zSafeUnbox) {
                    j11 = j10 | 8;
                    j12 = 32;
                } else {
                    j11 = j10 | 4;
                    j12 = 16;
                }
                j10 = j11 | j12;
            }
            dimension = this.f15721u.getResources().getDimension(zSafeUnbox ? R.dimen.about_page_body_padding_start_tablet : R.dimen.about_page_body_padding_start);
            if (zSafeUnbox) {
                resources = this.f15721u.getResources();
                i6 = R.dimen.about_page_body_padding_end_tablet;
            } else {
                resources = this.f15721u.getResources();
                i6 = R.dimen.about_page_body_padding_end;
            }
            dimension2 = resources.getDimension(i6);
        } else {
            dimension = 0.0f;
            dimension2 = 0.0f;
        }
        if ((j10 & 3) != 0) {
            ViewBindingAdapter.setPaddingStart(this.f15721u, dimension);
            ViewBindingAdapter.setPaddingEnd(this.f15721u, dimension2);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f15722v != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f15722v = 2L;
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
