package xe;

import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.honeyspace.ui.common.iconview.IconView;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final SparseIntArray f25623p;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f25624o;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f25623p = sparseIntArray;
        sparseIntArray.put(R.id.thumbnail_and_icon, 4);
        sparseIntArray.put(R.id.task_header, 5);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 6, (ViewDataBinding.IncludedLayouts) null, f25623p);
        ImageView imageView = (ImageView) objArrMapBindings[1];
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[0];
        super(dataBindingComponent, view, imageView, linearLayout, (IconView) objArrMapBindings[2], (TextView) objArrMapBindings[3], (ConstraintLayout) objArrMapBindings[4]);
        this.f25624o = -1L;
        this.f25616e.setTag(null);
        this.f25617h.setTag(null);
        this.f25618i.setTag(null);
        this.f25619j.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // xe.a
    public final void c(ye.a aVar) {
        this.f25621l = aVar;
        synchronized (this) {
            this.f25624o |= 1;
        }
        notifyPropertyChanged(59);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:16:0x002f  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        Drawable drawable;
        String str;
        int i6;
        int i10;
        synchronized (this) {
            j10 = this.f25624o;
            this.f25624o = 0L;
        }
        ye.a aVar = this.f25621l;
        af.a aVar2 = this.f25622m;
        long j11 = 5 & j10;
        if (j11 == 0 || aVar == null) {
            drawable = null;
            str = null;
        } else {
            str = aVar.f26105i;
            drawable = aVar.f26102f;
        }
        long j12 = j10 & 6;
        if (j12 == 0) {
            i6 = 0;
            i10 = 0;
        } else {
            af.b bVar = aVar2 != null ? aVar2.f408a : null;
            if (bVar != null) {
                i6 = bVar.f412d;
                i10 = bVar.f411c;
            } else {
                i6 = 0;
                i10 = 0;
            }
        }
        if (j12 != 0) {
            ImageView imageView = this.f25616e;
            k.m(imageView, "view");
            imageView.getLayoutParams().width = i10;
            ImageView imageView2 = this.f25616e;
            k.m(imageView2, "view");
            imageView2.getLayoutParams().height = i6;
        }
        if (j11 != 0) {
            this.f25618i.setIcon(drawable);
            TextViewBindingAdapter.setText(this.f25619j, str);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f25624o != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f25624o = 4L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (59 == i6) {
            c((ye.a) obj);
        } else {
            if (40 != i6) {
                return false;
            }
            this.f25622m = (af.a) obj;
            synchronized (this) {
                this.f25624o |= 2;
            }
            notifyPropertyChanged(40);
            super.requestRebind();
        }
        return true;
    }
}
