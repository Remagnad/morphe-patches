package sc;

import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.Guideline;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ImageViewBindingAdapter;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final SparseIntArray f22430r;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f22431q;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f22430r = sparseIntArray;
        sparseIntArray.put(R.id.container, 6);
        sparseIntArray.put(R.id.info_container, 7);
        sparseIntArray.put(R.id.open_button, 8);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public d(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 9, (ViewDataBinding.IncludedLayouts) null, f22430r);
        TextView textView = (TextView) objArrMapBindings[2];
        ImageView imageView = (ImageView) objArrMapBindings[1];
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[6];
        Guideline guideline = (Guideline) objArrMapBindings[5];
        Guideline guideline2 = (Guideline) objArrMapBindings[4];
        super(dataBindingComponent, view, textView, imageView, linearLayout, guideline, guideline2, (TextView) objArrMapBindings[8], (TextView) objArrMapBindings[3]);
        this.f22431q = -1L;
        this.f22420e.setTag(null);
        this.f22421h.setTag(null);
        this.f22423j.setTag(null);
        this.f22424k.setTag(null);
        ((ConstraintLayout) objArrMapBindings[0]).setTag(null);
        this.f22426m.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // sc.c
    public final void c(tc.a aVar) {
        this.f22427n = aVar;
        synchronized (this) {
            this.f22431q |= 2;
        }
        notifyPropertyChanged(28);
        super.requestRebind();
    }

    @Override // sc.c
    public final void d(Integer num) {
        this.f22429p = num;
        synchronized (this) {
            this.f22431q |= 4;
        }
        notifyPropertyChanged(69);
        super.requestRebind();
    }

    @Override // sc.c
    public final void e(Integer num) {
        this.f22428o = num;
        synchronized (this) {
            this.f22431q |= 1;
        }
        notifyPropertyChanged(70);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0037  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float f10;
        String str;
        String str2;
        synchronized (this) {
            j10 = this.f22431q;
            this.f22431q = 0L;
        }
        Integer num = this.f22428o;
        tc.a aVar = this.f22427n;
        Integer num2 = this.f22429p;
        Drawable drawable = null;
        Resources resources = (13 & j10) != 0 ? getRoot().getContext().getResources() : null;
        long j11 = 9 & j10;
        float f11 = 0.0f;
        if (j11 != 0) {
            int iSafeUnbox = ViewDataBinding.safeUnbox(num);
            if (resources != null) {
                f10 = resources.getFloat(iSafeUnbox);
            } else {
                f10 = 0.0f;
            }
        } else {
            f10 = 0.0f;
        }
        long j12 = 10 & j10;
        if (j12 == 0 || aVar == null) {
            str = null;
            str2 = null;
        } else {
            drawable = aVar.f23020a;
            str2 = aVar.f23021b;
            str = aVar.f23023d;
        }
        long j13 = j10 & 12;
        if (j13 != 0) {
            int iSafeUnbox2 = ViewDataBinding.safeUnbox(num2);
            if (resources != null) {
                f11 = resources.getFloat(iSafeUnbox2);
            }
        }
        if (j12 != 0) {
            TextViewBindingAdapter.setText(this.f22420e, str);
            ImageViewBindingAdapter.setImageDrawable(this.f22421h, drawable);
            TextViewBindingAdapter.setText(this.f22426m, str2);
        }
        if (j13 != 0) {
            gi.k.S(this.f22423j, f11);
        }
        if (j11 != 0) {
            gi.k.S(this.f22424k, f10);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f22431q != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f22431q = 8L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (70 == i6) {
            e((Integer) obj);
        } else if (28 == i6) {
            c((tc.a) obj);
        } else {
            if (69 != i6) {
                return false;
            }
            d((Integer) obj);
        }
        return true;
    }
}
