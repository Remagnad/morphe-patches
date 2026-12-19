package d9;

import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class q1 extends p1 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final SparseIntArray f8559n;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f8560m;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8559n = sparseIntArray;
        sparseIntArray.put(R.id.thumbnail_container, 5);
        sparseIntArray.put(R.id.overlay_layout, 6);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public q1(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 7, (ViewDataBinding.IncludedLayouts) null, f8559n);
        TextView textView = (TextView) objArrMapBindings[2];
        ContrastTextView contrastTextView = (ContrastTextView) objArrMapBindings[4];
        ImageView imageView = (ImageView) objArrMapBindings[1];
        super(dataBindingComponent, view, textView, contrastTextView, imageView, (ContrastTextView) objArrMapBindings[3]);
        this.f8560m = -1L;
        ((RelativeLayout) objArrMapBindings[0]).setTag(null);
        this.f8550e.setTag(null);
        this.f8551h.setTag(null);
        this.f8552i.setTag(null);
        this.f8553j.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.p1
    public final void c(u9.c cVar) {
        this.f8554k = cVar;
        synchronized (this) {
            this.f8560m |= 2;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0066  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        boolean z2;
        String str;
        String str2;
        String str3;
        String str4;
        boolean z3;
        synchronized (this) {
            j10 = this.f8560m;
            this.f8560m = 0L;
        }
        u9.c cVar = this.f8554k;
        long j11 = j10 & 7;
        int i6 = 0;
        if (j11 != 0) {
            if ((j10 & 6) == 0 || cVar == null) {
                str = null;
                str2 = null;
                str3 = null;
                str4 = null;
            } else {
                str = cVar.f23710d;
                str4 = cVar.f23712f;
                str2 = cVar.f23711e;
                str3 = cVar.D;
            }
            StateFlow stateFlow = cVar != null ? cVar.f23717k : null;
            ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlow);
            z2 = (stateFlow != null ? (Drawable) stateFlow.getValue() : null) == null;
            if (j11 != 0) {
                j10 = z2 ? j10 | 64 : j10 | 32;
            }
        } else {
            z2 = false;
            str = null;
            str2 = null;
            str3 = null;
            str4 = null;
        }
        if ((j10 & 64) == 0) {
            z3 = false;
        } else {
            if ((cVar != null ? cVar.f23718l : null) == null) {
                z3 = true;
            } else {
                z3 = false;
            }
        }
        long j12 = j10 & 7;
        if (j12 != 0) {
            if (!z2) {
                z3 = false;
            }
            if (j12 != 0) {
                j10 |= z3 ? 16L : 8L;
            }
            if (z3) {
                i6 = 8;
            }
        }
        if ((6 & j10) != 0) {
            TextViewBindingAdapter.setText(this.f8550e, str4);
            TextViewBindingAdapter.setText(this.f8551h, str2);
            TextViewBindingAdapter.setText(this.f8553j, str);
            if (ViewDataBinding.getBuildSdkInt() >= 4) {
                this.f8550e.setContentDescription(str3);
            }
        }
        if ((j10 & 7) != 0) {
            this.f8552i.setVisibility(i6);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8560m != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8560m = 4L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 != 0) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f8560m |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (39 != i6) {
            return false;
        }
        c((u9.c) obj);
        return true;
    }
}
