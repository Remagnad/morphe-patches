package d9;

import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.text.TextUtils;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class q0 extends p0 {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final SparseIntArray f8557p;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f8558o;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8557p = sparseIntArray;
        sparseIntArray.put(R.id.info_layout, 6);
        sparseIntArray.put(R.id.title_layout, 7);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public q0(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 8, (ViewDataBinding.IncludedLayouts) null, f8557p);
        ImageView imageView = (ImageView) objArrMapBindings[1];
        super(dataBindingComponent, view, imageView, (ContrastTextView) objArrMapBindings[2], (ContrastTextView) objArrMapBindings[4], (ImageView) objArrMapBindings[3], (ContrastTextView) objArrMapBindings[5], (RelativeLayout) objArrMapBindings[7]);
        this.f8558o = -1L;
        this.f8542e.setTag(null);
        ((FrameLayout) objArrMapBindings[0]).setTag(null);
        this.f8543h.setTag(null);
        this.f8544i.setTag(null);
        this.f8545j.setTag(null);
        this.f8546k.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.p0
    public final void c(u9.c cVar) {
        this.f8548m = cVar;
        synchronized (this) {
            this.f8558o |= 2;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:80:0x00fb  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        long j11;
        int i6;
        boolean z2;
        int i10;
        boolean z3;
        int i11;
        int i12;
        String str;
        Uri uri;
        String str2;
        String str3;
        boolean z9;
        int i13;
        int i14;
        int i15;
        int i16;
        synchronized (this) {
            j10 = this.f8558o;
            this.f8558o = 0L;
        }
        u9.c cVar = this.f8548m;
        mm.n nVar = null;
        if ((j10 & 7) != 0) {
            long j12 = j10 & 6;
            if (j12 != 0) {
                if (cVar != null) {
                    str2 = cVar.f23710d;
                    str3 = cVar.f23712f;
                    str = cVar.f23711e;
                    uri = cVar.f23720n;
                } else {
                    str = null;
                    uri = null;
                    str2 = null;
                    str3 = null;
                }
                boolean zIsEmpty = TextUtils.isEmpty(str2);
                boolean zIsEmpty2 = TextUtils.isEmpty(str);
                boolean z10 = uri == null;
                z3 = uri != null;
                if (j12 != 0) {
                    j10 |= zIsEmpty ? QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED : QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                }
                if ((j10 & 6) != 0) {
                    j10 |= zIsEmpty2 ? 4096L : QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                }
                if ((j10 & 6) != 0) {
                    j10 |= z10 ? 256L : 128L;
                }
                if ((j10 & 6) != 0) {
                    j10 |= z3 ? 64L : 32L;
                }
                i6 = zIsEmpty ? 8 : 0;
                i14 = zIsEmpty2 ? 8 : 0;
                i15 = z10 ? 8 : 0;
                i16 = z3 ? 0 : 8;
            } else {
                i6 = 0;
                i14 = 0;
                i15 = 0;
                i16 = 0;
                z3 = false;
                str = null;
                uri = null;
                str2 = null;
                str3 = null;
            }
            StateFlow stateFlow = cVar != null ? cVar.f23717k : null;
            ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlow);
            z2 = (stateFlow != null ? (Drawable) stateFlow.getValue() : null) == null;
            long j13 = j10 & 7;
            j11 = QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
            if (j13 != 0) {
                j10 = z2 ? j10 | QuickStepContract.SYSUI_STATE_SEARCH_DISABLED : j10 | 512;
            }
            i10 = i14;
            i11 = i15;
            i12 = i16;
        } else {
            j11 = QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
            i6 = 0;
            z2 = false;
            i10 = 0;
            z3 = false;
            i11 = 0;
            i12 = 0;
            str = null;
            uri = null;
            str2 = null;
            str3 = null;
        }
        if ((j10 & j11) == 0) {
            z9 = false;
        } else {
            if ((cVar != null ? cVar.f23718l : null) == null) {
                z9 = true;
            } else {
                z9 = false;
            }
        }
        long j14 = j10 & 7;
        if (j14 != 0) {
            if (!z2) {
                z9 = false;
            }
            if (j14 != 0) {
                j10 |= z9 ? 16L : 8L;
            }
            i13 = z9 ? 8 : 0;
        } else {
            i13 = 0;
        }
        if ((7 & j10) != 0) {
            this.f8542e.setVisibility(i13);
        }
        if ((j10 & 6) != 0) {
            TextViewBindingAdapter.setText(this.f8543h, str2);
            this.f8543h.setVisibility(i6);
            ContrastTextView contrastTextView = this.f8543h;
            gi.k.m(contrastTextView, "view");
            if (z3) {
                contrastTextView.setPadding(0, 0, contrastTextView.getContext().getResources().getDimensionPixelSize(R.dimen.result_view_title_right_padding), 0);
            }
            TextViewBindingAdapter.setText(this.f8544i, str);
            this.f8544i.setVisibility(i10);
            ContrastTextView contrastTextView2 = this.f8544i;
            gi.k.m(contrastTextView2, "view");
            ViewGroup.LayoutParams layoutParams = contrastTextView2.getLayoutParams();
            if (layoutParams instanceof RelativeLayout.LayoutParams) {
                if (uri != null) {
                    RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) layoutParams;
                    layoutParams2.removeRule(15);
                    layoutParams2.addRule(12);
                    nVar = mm.n.f17980a;
                }
                if (nVar == null) {
                    RelativeLayout.LayoutParams layoutParams3 = (RelativeLayout.LayoutParams) layoutParams;
                    layoutParams3.removeRule(12);
                    layoutParams3.addRule(15);
                }
            }
            this.f8545j.setVisibility(i11);
            TextViewBindingAdapter.setText(this.f8546k, str3);
            this.f8546k.setVisibility(i12);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8558o != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8558o = 4L;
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
            this.f8558o |= 1;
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
