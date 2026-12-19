package d9;

import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.cardview.widget.CardView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;
import com.sec.android.app.launcher.R;
import java.util.List;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class v extends u {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final SparseIntArray f8589q;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final CardView f8590n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final LinearLayout f8591o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f8592p;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8589q = sparseIntArray;
        sparseIntArray.put(R.id.info_layout, 6);
        sparseIntArray.put(R.id.call_button, 7);
        sparseIntArray.put(R.id.message_button, 8);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public v(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 9, (ViewDataBinding.IncludedLayouts) null, f8589q);
        ImageView imageView = (ImageView) objArrMapBindings[7];
        ImageView imageView2 = (ImageView) objArrMapBindings[2];
        super(dataBindingComponent, view, imageView, imageView2, (ImageView) objArrMapBindings[8], (ContrastTextView) objArrMapBindings[3], (ContrastTextView) objArrMapBindings[4]);
        this.f8592p = -1L;
        this.f8582h.setTag(null);
        ((FrameLayout) objArrMapBindings[0]).setTag(null);
        CardView cardView = (CardView) objArrMapBindings[1];
        this.f8590n = cardView;
        cardView.setTag(null);
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[5];
        this.f8591o = linearLayout;
        linearLayout.setTag(null);
        this.f8584j.setTag(null);
        this.f8585k.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.u
    public final void c(u9.c cVar) {
        this.f8586l = cVar;
        synchronized (this) {
            this.f8592p |= 2;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:59:0x00ac  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        long j11;
        int i6;
        int i10;
        int i11;
        boolean z2;
        String str;
        String str2;
        boolean z3;
        List list;
        synchronized (this) {
            j10 = this.f8592p;
            this.f8592p = 0L;
        }
        u9.c cVar = this.f8586l;
        int i12 = 0;
        if ((j10 & 7) != 0) {
            long j12 = j10 & 6;
            if (j12 != 0) {
                if (cVar != null) {
                    str = cVar.f23710d;
                    str2 = cVar.f23711e;
                    i10 = cVar.f23722p;
                    list = cVar.f23730y;
                } else {
                    i10 = 0;
                    list = null;
                    str = null;
                    str2 = null;
                }
                boolean zIsEmpty = TextUtils.isEmpty(str2);
                if (j12 != 0) {
                    j10 |= zIsEmpty ? QuickStepContract.SYSUI_STATE_SEARCH_DISABLED : 512L;
                }
                boolean zIsEmpty2 = list != null ? list.isEmpty() : false;
                if ((j10 & 6) != 0) {
                    j10 |= zIsEmpty2 ? 64L : 32L;
                }
                i11 = zIsEmpty ? 8 : 0;
                i6 = zIsEmpty2 ? 8 : 0;
            } else {
                i6 = 0;
                i10 = 0;
                i11 = 0;
                str = null;
                str2 = null;
            }
            StateFlow stateFlow = cVar != null ? cVar.f23717k : null;
            ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlow);
            z2 = (stateFlow != null ? (Drawable) stateFlow.getValue() : null) == null;
            if ((j10 & 7) == 0) {
                j11 = 256;
            } else if (z2) {
                j11 = 256;
                j10 |= 256;
            } else {
                j11 = 256;
                j10 |= 128;
            }
        } else {
            j11 = 256;
            i6 = 0;
            i10 = 0;
            i11 = 0;
            z2 = false;
            str = null;
            str2 = null;
        }
        if ((j10 & j11) == 0) {
            z3 = false;
        } else {
            if ((cVar != null ? cVar.f23718l : null) == null) {
                z3 = true;
            } else {
                z3 = false;
            }
        }
        long j13 = j10 & 7;
        if (j13 != 0) {
            if (!z2) {
                z3 = false;
            }
            if (j13 != 0) {
                j10 |= z3 ? 16L : 8L;
            }
            i12 = z3 ? 8 : 0;
        }
        if ((7 & j10) != 0) {
            this.f8582h.setVisibility(i12);
            this.f8590n.setVisibility(i12);
        }
        if ((j10 & 6) != 0) {
            this.f8590n.setRadius(i10);
            this.f8591o.setVisibility(i6);
            TextViewBindingAdapter.setText(this.f8584j, str);
            TextViewBindingAdapter.setText(this.f8585k, str2);
            this.f8585k.setVisibility(i11);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8592p != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8592p = 4L;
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
            this.f8592p |= 1;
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
