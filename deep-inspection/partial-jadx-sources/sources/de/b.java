package de;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.Button;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.Guideline;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;
import ue.c0;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final SparseIntArray f8756o;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f8757n;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8756o = sparseIntArray;
        sparseIntArray.put(R.id.guideline, 2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, f8756o);
        super(dataBindingComponent, view, (Button) objArrMapBindings[1], (Guideline) objArrMapBindings[2]);
        this.f8757n = -1L;
        this.f8749e.setTag(null);
        ((ConstraintLayout) objArrMapBindings[0]).setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // de.a
    public final void c(c0 c0Var) {
        this.f8755m = c0Var;
        synchronized (this) {
            this.f8757n |= 4;
        }
        notifyPropertyChanged(8);
        super.requestRebind();
    }

    @Override // de.a
    public final void d(Boolean bool) {
        this.f8754l = bool;
        synchronized (this) {
            this.f8757n |= 8;
        }
        notifyPropertyChanged(12);
        super.requestRebind();
    }

    @Override // de.a
    public final void e(Boolean bool) {
        this.f8751i = bool;
        synchronized (this) {
            this.f8757n |= 2;
        }
        notifyPropertyChanged(13);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:27:0x005d A[PHI: r2
      0x005d: PHI (r2v1 long) = (r2v0 long), (r2v16 long) binds: [B:19:0x004a, B:26:0x005b] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int dimensionPixelSize;
        Resources resources;
        int i6;
        boolean z2;
        synchronized (this) {
            j10 = this.f8757n;
            this.f8757n = 0L;
        }
        Integer num = this.f8753k;
        Boolean bool = this.f8751i;
        c0 c0Var = this.f8755m;
        Boolean bool2 = this.f8754l;
        Integer num2 = this.f8752j;
        long j11 = j10 & 33;
        int dimensionPixelSize2 = 0;
        int iSafeUnbox = j11 != 0 ? ViewDataBinding.safeUnbox(num) : 0;
        if ((49 & j10) != 0) {
            resources = getRoot().getContext().getResources();
            dimensionPixelSize = (j11 == 0 || resources == null) ? 0 : resources.getDimensionPixelSize(iSafeUnbox);
        } else {
            dimensionPixelSize = 0;
            resources = null;
        }
        long j12 = j10 & 34;
        if (j12 != 0) {
            boolean zSafeUnbox = ViewDataBinding.safeUnbox(bool);
            if (j12 != 0) {
                j10 |= zSafeUnbox ? 128L : 64L;
            }
            if (zSafeUnbox) {
                i6 = 0;
            } else {
                i6 = 8;
            }
        } else {
            i6 = 0;
        }
        long j13 = j10 & 40;
        if (j13 != 0) {
            boolean zSafeUnbox2 = ViewDataBinding.safeUnbox(bool2);
            if (j13 != 0) {
                j10 |= zSafeUnbox2 ? 512L : 256L;
            }
            z2 = !zSafeUnbox2;
        } else {
            z2 = false;
        }
        long j14 = j10 & 48;
        if (j14 != 0) {
            int iSafeUnbox2 = ViewDataBinding.safeUnbox(num2);
            if (resources != null) {
                dimensionPixelSize2 = resources.getDimensionPixelSize(iSafeUnbox2);
            }
        }
        if ((j10 & 40) != 0) {
            this.f8749e.setEnabled(z2);
        }
        if ((j10 & 33) != 0) {
            this.f8749e.setMaxWidth(dimensionPixelSize);
        }
        if (j14 != 0) {
            this.f8749e.setMinWidth(dimensionPixelSize2);
        }
        if ((j10 & 34) != 0) {
            this.f8749e.setVisibility(i6);
        }
        if ((j10 & 36) != 0) {
            Button button = this.f8749e;
            gi.k.m(button, "button");
            gi.k.m(c0Var, "buttonStyleSet");
            button.setTextColor(button.getContext().getResources().getColor(c0Var.f23819a));
            Drawable background = button.getBackground();
            RippleDrawable rippleDrawable = background instanceof RippleDrawable ? (RippleDrawable) background : null;
            Drawable drawableFindDrawableByLayerId = rippleDrawable != null ? rippleDrawable.findDrawableByLayerId(android.R.id.background) : null;
            GradientDrawable gradientDrawable = drawableFindDrawableByLayerId instanceof GradientDrawable ? (GradientDrawable) drawableFindDrawableByLayerId : null;
            if (gradientDrawable != null) {
                Context context = button.getContext();
                Object obj = n0.g.f17990a;
                gradientDrawable.setColor(o0.c.a(context, c0Var.f23820b));
            }
            if (gradientDrawable != null) {
                int dimensionPixelSize3 = button.getContext().getResources().getDimensionPixelSize(R.dimen.clear_all_button_inner_stroke);
                Context context2 = button.getContext();
                Object obj2 = n0.g.f17990a;
                gradientDrawable.setStroke(dimensionPixelSize3, o0.c.a(context2, c0Var.f23821c));
            }
        }
    }

    @Override // de.a
    public final void f(Integer num) {
        this.f8753k = num;
        synchronized (this) {
            this.f8757n |= 1;
        }
        notifyPropertyChanged(43);
        super.requestRebind();
    }

    @Override // de.a
    public final void g(Integer num) {
        this.f8752j = num;
        synchronized (this) {
            this.f8757n |= 16;
        }
        notifyPropertyChanged(44);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8757n != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8757n = 32L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (43 == i6) {
            f((Integer) obj);
        } else if (13 == i6) {
            e((Boolean) obj);
        } else if (8 == i6) {
            c((c0) obj);
        } else if (12 == i6) {
            d((Boolean) obj);
        } else {
            if (44 != i6) {
                return false;
            }
            g((Integer) obj);
        }
        return true;
    }
}
