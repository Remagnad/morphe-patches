package d9;

import android.graphics.Insets;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.control.GestureControlView;

/* JADX INFO: loaded from: classes.dex */
public final class y0 extends x0 {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f8613l;

    /* JADX WARN: Illegal instructions before constructor call */
    public y0(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (GestureControlView) objArrMapBindings[0], (LinearLayout) objArrMapBindings[1], (FrameLayout) objArrMapBindings[2]);
        this.f8613l = -1L;
        this.f8603e.setTag(null);
        this.f8604h.setTag(null);
        this.f8605i.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.x0
    public final void c(Insets insets) {
        this.f8606j = insets;
        synchronized (this) {
            this.f8613l |= 2;
        }
        notifyPropertyChanged(34);
        super.requestRebind();
    }

    @Override // d9.x0
    public final void d(Integer num) {
        this.f8607k = num;
        synchronized (this) {
            this.f8613l |= 1;
        }
        notifyPropertyChanged(52);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int i10;
        int i11;
        synchronized (this) {
            j10 = this.f8613l;
            this.f8613l = 0L;
        }
        Integer num = this.f8607k;
        Insets insets = this.f8606j;
        long j11 = 5 & j10;
        int i12 = 0;
        int iSafeUnbox = j11 != 0 ? ViewDataBinding.safeUnbox(num) : 0;
        long j12 = j10 & 6;
        if (j12 == 0 || insets == null) {
            i6 = 0;
            i10 = 0;
            i11 = 0;
        } else {
            int i13 = insets.right;
            int i14 = insets.top;
            i10 = insets.left;
            i11 = i14;
            i6 = i13;
            i12 = insets.bottom;
        }
        if (j11 != 0) {
            this.f8604h.setVisibility(iSafeUnbox);
        }
        if (j12 != 0) {
            FrameLayout frameLayout = this.f8605i;
            gi.k.m(frameLayout, "view");
            ViewGroup.LayoutParams layoutParams = frameLayout.getLayoutParams();
            if (layoutParams == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            }
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
            marginLayoutParams.bottomMargin = i12;
            frameLayout.setLayoutParams(marginLayoutParams);
            FrameLayout frameLayout2 = this.f8605i;
            gi.k.m(frameLayout2, "view");
            ViewGroup.LayoutParams layoutParams2 = frameLayout2.getLayoutParams();
            if (layoutParams2 == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            }
            ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams) layoutParams2;
            marginLayoutParams2.leftMargin = i10;
            frameLayout2.setLayoutParams(marginLayoutParams2);
            FrameLayout frameLayout3 = this.f8605i;
            gi.k.m(frameLayout3, "view");
            ViewGroup.LayoutParams layoutParams3 = frameLayout3.getLayoutParams();
            if (layoutParams3 == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            }
            ViewGroup.MarginLayoutParams marginLayoutParams3 = (ViewGroup.MarginLayoutParams) layoutParams3;
            marginLayoutParams3.rightMargin = i6;
            frameLayout3.setLayoutParams(marginLayoutParams3);
            FrameLayout frameLayout4 = this.f8605i;
            gi.k.m(frameLayout4, "view");
            ViewGroup.LayoutParams layoutParams4 = frameLayout4.getLayoutParams();
            if (layoutParams4 == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            }
            ViewGroup.MarginLayoutParams marginLayoutParams4 = (ViewGroup.MarginLayoutParams) layoutParams4;
            marginLayoutParams4.topMargin = i11;
            frameLayout4.setLayoutParams(marginLayoutParams4);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8613l != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8613l = 4L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (52 == i6) {
            d((Integer) obj);
        } else {
            if (34 != i6) {
                return false;
            }
            c((Insets) obj);
        }
        return true;
    }
}
