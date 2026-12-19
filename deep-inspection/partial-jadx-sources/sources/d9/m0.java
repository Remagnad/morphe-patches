package d9;

import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.text.TextUtils;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class m0 extends l0 {

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final SparseIntArray f8518u;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final CardView f8519r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final FrameLayout f8520s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f8521t;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f8518u = sparseIntArray;
        sparseIntArray.put(R.id.info_layout, 10);
        sparseIntArray.put(R.id.primary_text_layout, 11);
        sparseIntArray.put(R.id.command_layout, 12);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public m0(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 13, (ViewDataBinding.IncludedLayouts) null, f8518u);
        FrameLayout frameLayout = (FrameLayout) objArrMapBindings[12];
        ImageView imageView = (ImageView) objArrMapBindings[2];
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[10];
        TextView textView = (TextView) objArrMapBindings[9];
        ContrastTextView contrastTextView = (ContrastTextView) objArrMapBindings[3];
        super(dataBindingComponent, view, frameLayout, imageView, linearLayout, textView, contrastTextView, (ContrastTextView) objArrMapBindings[5], (ContrastTextView) objArrMapBindings[6], (ImageView) objArrMapBindings[4], (ContrastTextView) objArrMapBindings[7]);
        this.f8521t = -1L;
        this.f8498h.setTag(null);
        this.f8500j.setTag(null);
        ((FrameLayout) objArrMapBindings[0]).setTag(null);
        CardView cardView = (CardView) objArrMapBindings[1];
        this.f8519r = cardView;
        cardView.setTag(null);
        FrameLayout frameLayout2 = (FrameLayout) objArrMapBindings[8];
        this.f8520s = frameLayout2;
        frameLayout2.setTag(null);
        this.f8501k.setTag(null);
        this.f8502l.setTag(null);
        this.f8503m.setTag(null);
        this.f8504n.setTag(null);
        this.f8505o.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // d9.l0
    public final void c(u9.c cVar) {
        this.f8506p = cVar;
        synchronized (this) {
            this.f8521t |= 2;
        }
        notifyPropertyChanged(39);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:69:0x00da  */
    /* JADX WARN: Code duplicated, block: B:70:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:73:0x00e4  */
    /* JADX WARN: Code duplicated, block: B:74:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:76:0x00ee  */
    /* JADX WARN: Code duplicated, block: B:77:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:80:0x00f9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:81:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:82:0x0100  */
    /* JADX WARN: Code duplicated, block: B:99:0x0153  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        long j11;
        int i6;
        int i10;
        int i11;
        int i12;
        String str;
        int i13;
        boolean z2;
        boolean z3;
        String str2;
        String str3;
        String str4;
        int i14;
        String str5;
        boolean z9;
        String str6;
        long j12;
        boolean z10;
        int i15;
        String str7;
        String str8;
        int i16;
        int i17;
        int i18;
        StateFlow stateFlow;
        Drawable drawable;
        Uri uri;
        long j13;
        long j14;
        synchronized (this) {
            j10 = this.f8521t;
            this.f8521t = 0L;
        }
        u9.c cVar = this.f8506p;
        if ((j10 & 7) != 0) {
            long j15 = j10 & 6;
            if (j15 != 0) {
                if (cVar != null) {
                    str2 = cVar.f23710d;
                    str3 = cVar.f23713g;
                    str8 = cVar.f23712f;
                    str = cVar.f23711e;
                    str7 = cVar.f23715i;
                    i10 = cVar.f23722p;
                    uri = cVar.f23720n;
                } else {
                    str7 = null;
                    i10 = 0;
                    str8 = null;
                    str = null;
                    uri = null;
                    str2 = null;
                    str3 = null;
                }
                boolean zIsEmpty = TextUtils.isEmpty(str3);
                boolean zIsEmpty2 = TextUtils.isEmpty(str8);
                boolean zIsEmpty3 = TextUtils.isEmpty(str);
                z9 = str7 != null;
                boolean z11 = uri == null;
                z3 = uri != null;
                if (j15 != 0) {
                    j10 |= zIsEmpty ? QuickStepContract.SYSUI_STATE_IME_SHOWING : QuickStepContract.SYSUI_STATE_ALLOW_GESTURE_IGNORING_BAR_VISIBILITY;
                }
                if ((j10 & 6) != 0) {
                    j10 |= zIsEmpty2 ? 4096L : QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                }
                if ((j10 & 6) != 0) {
                    j10 |= zIsEmpty3 ? QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE : QuickStepContract.SYSUI_STATE_DIALOG_SHOWING;
                }
                if ((j10 & 6) != 0) {
                    if (z9) {
                        j13 = j10 | 256;
                        j14 = QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED;
                    } else {
                        j13 = j10 | 128;
                        j14 = QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                    }
                    j10 = j13 | j14;
                }
                if ((j10 & 6) != 0) {
                    j10 |= z11 ? 64L : 32L;
                }
                i11 = zIsEmpty ? 8 : 0;
                i16 = zIsEmpty2 ? 8 : 0;
                i17 = zIsEmpty3 ? 8 : 0;
                i18 = z9 ? 0 : 8;
                int i19 = z11 ? 8 : 0;
                if (cVar != null) {
                    stateFlow = cVar.f23717k;
                } else {
                    stateFlow = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlow);
                if (stateFlow != null) {
                    drawable = (Drawable) stateFlow.getValue();
                } else {
                    drawable = null;
                }
                if (drawable == null) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                if ((j10 & 7) != 0) {
                    if (z2) {
                        j10 |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                    } else {
                        j10 |= 512;
                    }
                }
                i13 = i18;
                str5 = str8;
                i12 = i19;
                j11 = 6;
                int i20 = i16;
                str4 = str7;
                i6 = i17;
                i14 = i20;
            } else {
                str7 = null;
                i10 = 0;
                i11 = 0;
                str8 = null;
                str = null;
                z3 = false;
                str2 = null;
                str3 = null;
                i16 = 0;
                i17 = 0;
                i18 = 0;
                z9 = false;
            }
            if (cVar != null) {
                stateFlow = cVar.f23717k;
            } else {
                stateFlow = null;
            }
            ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlow);
            if (stateFlow != null) {
                drawable = (Drawable) stateFlow.getValue();
            } else {
                drawable = null;
            }
            if (drawable == null) {
                z2 = true;
            } else {
                z2 = false;
            }
            if ((j10 & 7) != 0) {
                if (z2) {
                    j10 |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                } else {
                    j10 |= 512;
                }
            }
            i13 = i18;
            str5 = str8;
            i12 = i19;
            j11 = 6;
            int i21 = i16;
            str4 = str7;
            i6 = i17;
            i14 = i21;
        } else {
            j11 = 6;
            i6 = 0;
            i10 = 0;
            i11 = 0;
            i12 = 0;
            str = null;
            i13 = 0;
            z2 = false;
            z3 = false;
            str2 = null;
            str3 = null;
            str4 = null;
            i14 = 0;
            str5 = null;
            z9 = false;
        }
        if ((j10 & j11) != 0) {
            if (!z9) {
                str4 = null;
            }
            j12 = QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
            str6 = str4;
        } else {
            str6 = null;
            j12 = QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
        }
        if ((j10 & j12) == 0) {
            z10 = false;
        } else {
            if ((cVar != null ? cVar.f23718l : null) == null) {
                z10 = true;
            } else {
                z10 = false;
            }
        }
        long j16 = j10 & 7;
        if (j16 != 0) {
            boolean z12 = z2 ? z10 : false;
            if (j16 != 0) {
                j10 |= z12 ? 16L : 8L;
            }
            i15 = z12 ? 8 : 0;
        } else {
            i15 = 0;
        }
        if ((j10 & 7) != 0) {
            this.f8498h.setVisibility(i15);
            this.f8519r.setVisibility(i15);
        }
        if ((j10 & 6) != 0) {
            TextViewBindingAdapter.setText(this.f8500j, str6);
            this.f8519r.setRadius(i10);
            this.f8520s.setVisibility(i13);
            TextViewBindingAdapter.setText(this.f8501k, str2);
            ContrastTextView contrastTextView = this.f8501k;
            gi.k.m(contrastTextView, "view");
            if (z3) {
                contrastTextView.setPadding(0, 0, contrastTextView.getContext().getResources().getDimensionPixelSize(R.dimen.result_view_title_right_padding), 0);
            }
            TextViewBindingAdapter.setText(this.f8502l, str3);
            this.f8502l.setVisibility(i11);
            TextViewBindingAdapter.setText(this.f8503m, str);
            this.f8503m.setVisibility(i6);
            this.f8504n.setVisibility(i12);
            TextViewBindingAdapter.setText(this.f8505o, str5);
            this.f8505o.setVisibility(i14);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8521t != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8521t = 4L;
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
            this.f8521t |= 1;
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
