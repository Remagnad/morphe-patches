package sc;

import android.content.res.Resources;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.Guideline;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import com.android.systemui.shared.system.QuickStepContract;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final SparseIntArray f22418v;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public long f22419u;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f22418v = sparseIntArray;
        sparseIntArray.put(R.id.fgsButtonInnerContainer, 6);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 7, (ViewDataBinding.IncludedLayouts) null, f22418v);
        TextView textView = (TextView) objArrMapBindings[3];
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[1];
        super(dataBindingComponent, view, textView, linearLayout, (LinearLayout) objArrMapBindings[2], (TextView) objArrMapBindings[5], (Guideline) objArrMapBindings[4]);
        this.f22419u = -1L;
        this.f22404e.setTag(null);
        this.f22405h.setTag(null);
        this.f22406i.setTag(null);
        this.f22407j.setTag(null);
        this.f22408k.setTag(null);
        ((FrameLayout) objArrMapBindings[0]).setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // sc.a
    public final void c(Boolean bool) {
        this.f22416s = bool;
        synchronized (this) {
            this.f22419u |= 4;
        }
        notifyPropertyChanged(14);
        super.requestRebind();
    }

    @Override // sc.a
    public final void d(Integer num) {
        this.f22409l = num;
        synchronized (this) {
            this.f22419u |= 256;
        }
        notifyPropertyChanged(24);
        super.requestRebind();
    }

    @Override // sc.a
    public final void e(Boolean bool) {
        this.f22414q = bool;
        synchronized (this) {
            this.f22419u |= 32;
        }
        notifyPropertyChanged(35);
        super.requestRebind();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r8v13 */
    /* JADX WARN: Type inference failed for: r8v17 */
    /* JADX WARN: Type inference failed for: r8v27 */
    /* JADX WARN: Type inference failed for: r8v28 */
    /* JADX WARN: Type inference failed for: r8v29 */
    /* JADX WARN: Type inference failed for: r8v30 */
    /* JADX WARN: Type inference failed for: r8v8 */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        boolean z2;
        boolean zSafeUnbox;
        boolean zSafeUnbox2;
        float dimension;
        float dimension2;
        float dimension3;
        int i6;
        String str;
        String str2;
        String str3;
        float dimension4;
        int i10;
        ?? r10;
        int i11;
        int i12;
        long j11;
        long j12;
        String string;
        String quantityString;
        synchronized (this) {
            j10 = this.f22419u;
            this.f22419u = 0L;
        }
        Float f10 = this.f22412o;
        Float f11 = this.f22417t;
        Boolean bool = this.f22416s;
        Boolean bool2 = this.f22415r;
        Boolean bool3 = this.f22411n;
        Boolean bool4 = this.f22414q;
        Integer num = this.f22413p;
        Boolean bool5 = this.f22410m;
        Integer num2 = this.f22409l;
        float f12 = 0.0f;
        float fSafeUnbox = (j10 & 513) != 0 ? ViewDataBinding.safeUnbox(f10) : 0.0f;
        float fSafeUnbox2 = (j10 & 514) != 0 ? ViewDataBinding.safeUnbox(f11) : 0.0f;
        long j13 = j10 & 516;
        if (j13 != 0) {
            boolean zSafeUnbox3 = ViewDataBinding.safeUnbox(bool);
            if (j13 != 0) {
                j10 |= zSafeUnbox3 ? QuickStepContract.SYSUI_STATE_DIALOG_SHOWING : QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED;
            }
            z2 = !zSafeUnbox3;
        } else {
            z2 = false;
        }
        long j14 = j10 & 552;
        if (j14 != 0) {
            zSafeUnbox = ViewDataBinding.safeUnbox(bool2);
            if (j14 != 0) {
                j10 = zSafeUnbox ? j10 | QuickStepContract.SYSUI_STATE_DEVICE_DREAMING : j10 | QuickStepContract.SYSUI_STATE_FREEFORM_ACTIVE_IN_DESKTOP_MODE;
            }
        } else {
            zSafeUnbox = false;
        }
        long j15 = j10 & 912;
        if (j15 != 0) {
            zSafeUnbox2 = ViewDataBinding.safeUnbox(bool3);
            if (j15 != 0) {
                j10 = zSafeUnbox2 ? j10 | 536870912 : j10 | 268435456;
            }
        } else {
            zSafeUnbox2 = false;
        }
        if ((j10 & 544) != 0) {
            boolean zSafeUnbox4 = ViewDataBinding.safeUnbox(bool4);
            if ((j10 & QuickStepContract.SYSUI_STATE_FREEFORM_ACTIVE_IN_DESKTOP_MODE) != 0) {
                j10 = zSafeUnbox4 ? j10 | QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED : j10 | QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
            }
            if ((j10 & 544) != 0) {
                j10 = zSafeUnbox4 ? j10 | QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED | QuickStepContract.SYSUI_STATE_DEVICE_DOZING | QuickStepContract.SYSUI_STATE_VOICE_INTERACTION_WINDOW_SHOWING : j10 | 4096 | QuickStepContract.SYSUI_STATE_IME_SWITCHER_SHOWING | QuickStepContract.SYSUI_STATE_IMMERSIVE_MODE;
            }
            dimension3 = zSafeUnbox4 ? this.f22405h.getResources().getDimension(R.dimen.fgs_button_height_fixed) : this.f22405h.getResources().getDimension(R.dimen.fgs_button_height);
            dimension = zSafeUnbox4 ? this.f22406i.getResources().getDimension(R.dimen.fgs_button_padding_end_fixed) : this.f22406i.getResources().getDimension(R.dimen.fgs_button_padding_end);
            dimension2 = this.f22407j.getResources().getDimension(zSafeUnbox4 ? R.dimen.fgs_small_button_margin_end_fixed : R.dimen.fgs_small_button_margin_end);
        } else {
            dimension = 0.0f;
            dimension2 = 0.0f;
            dimension3 = 0.0f;
        }
        int iSafeUnbox = (j10 & 576) != 0 ? ViewDataBinding.safeUnbox(num) : 0;
        String quantityString2 = null;
        if ((j10 & 768) != 0) {
            Resources resources = getRoot().getContext().getResources();
            int iSafeUnbox2 = ViewDataBinding.safeUnbox(num2);
            if (resources != null) {
                i6 = 0;
                string = resources.getString(R.string.fgs_small_button_text, num2);
            } else {
                i6 = 0;
                string = null;
            }
            if (resources != null) {
                Object[] objArr = new Object[1];
                objArr[i6] = num2;
                quantityString2 = resources.getQuantityString(R.plurals.fgs_button_text, iSafeUnbox2, objArr);
                Object[] objArr2 = new Object[1];
                objArr2[i6] = num2;
                quantityString = resources.getQuantityString(R.plurals.fgs_button_tts_text, iSafeUnbox2, objArr2);
            } else {
                quantityString = null;
            }
            str3 = quantityString;
            str2 = quantityString2;
            str = string;
        } else {
            dimension = dimension;
            dimension2 = dimension2;
            fSafeUnbox2 = fSafeUnbox2;
            i6 = 0;
            str = null;
            str2 = null;
            str3 = null;
        }
        long j16 = j10 & QuickStepContract.SYSUI_STATE_FREEFORM_ACTIVE_IN_DESKTOP_MODE;
        if (j16 != 0) {
            boolean zSafeUnbox5 = ViewDataBinding.safeUnbox(bool4);
            if (j16 != 0) {
                j10 = zSafeUnbox5 ? j10 | QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED : j10 | QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
            }
            if ((j10 & 544) != 0) {
                j10 = zSafeUnbox5 ? j10 | QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED | QuickStepContract.SYSUI_STATE_DEVICE_DOZING | QuickStepContract.SYSUI_STATE_VOICE_INTERACTION_WINDOW_SHOWING : j10 | 4096 | QuickStepContract.SYSUI_STATE_IME_SWITCHER_SHOWING | QuickStepContract.SYSUI_STATE_IMMERSIVE_MODE;
            }
            dimension4 = this.f22405h.getResources().getDimension(zSafeUnbox5 ? R.dimen.fgs_button_margin_top_fixed : R.dimen.fgs_button_margin_top);
        } else {
            dimension4 = 0.0f;
        }
        int i13 = ((j10 & 536870912) == 0 || ViewDataBinding.safeUnbox(num2) <= 0) ? i6 : 1;
        if ((j10 & 552) != 0) {
            if (zSafeUnbox) {
                dimension4 = this.f22405h.getResources().getDimension(R.dimen.fgs_button_margin_top_tablet);
            }
            f12 = dimension4;
        }
        float f13 = f12;
        long j17 = j10 & 912;
        if (j17 != 0) {
            if (!zSafeUnbox2) {
                i13 = i6;
            }
            if (j17 != 0) {
                if (i13 != 0) {
                    j11 = j10 | QuickStepContract.SYSUI_STATE_ALLOW_GESTURE_IGNORING_BAR_VISIBILITY;
                    j12 = 524288;
                } else {
                    j11 = j10 | QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE;
                    j12 = QuickStepContract.SYSUI_STATE_IME_SHOWING;
                }
                j10 = j11 | j12;
            }
        } else {
            i13 = i6;
        }
        if ((655360 & j10) != 0) {
            boolean zSafeUnbox6 = ViewDataBinding.safeUnbox(bool5);
            if ((j10 & QuickStepContract.SYSUI_STATE_MAGNIFICATION_OVERLAP) != 0) {
                i10 = !zSafeUnbox6;
                r10 = zSafeUnbox6;
            } else {
                i10 = i6;
                r10 = zSafeUnbox6;
            }
        } else {
            int i14 = i6;
            i10 = i14 == true ? 1 : 0;
            r10 = i14;
        }
        long j18 = j10 & 912;
        ?? r11 = r10;
        if (j18 != 0) {
            if (i13 == 0) {
                r11 = i6;
            }
            if (i13 == 0) {
                i10 = i6;
            }
            if (j18 != 0) {
                j10 |= r11 != 0 ? QuickStepContract.SYSUI_STATE_BUBBLES_MANAGE_MENU_EXPANDED : QuickStepContract.SYSUI_STATE_BACK_DISABLED;
            }
            if ((j10 & 912) != 0) {
                j10 |= i10 != 0 ? QuickStepContract.SYSUI_STATE_STATUS_BAR_KEYGUARD_GOING_AWAY : QuickStepContract.SYSUI_STATE_NOTIFICATION_PANEL_VISIBLE;
            }
            i12 = 8;
            i11 = r11 != 0 ? i6 : 8;
            if (i10 != 0) {
                i12 = i6;
            }
        } else {
            i11 = i6;
            i12 = i11;
        }
        if ((j10 & 768) != 0) {
            if (ViewDataBinding.getBuildSdkInt() >= 4) {
                this.f22404e.setContentDescription(str3);
                this.f22407j.setContentDescription(str3);
            }
            TextViewBindingAdapter.setText(this.f22404e, str2);
            TextViewBindingAdapter.setText(this.f22407j, str);
        }
        if ((576 & j10) != 0) {
            this.f22404e.setMaxLines(iSafeUnbox);
        }
        if ((j10 & 516) != 0) {
            this.f22405h.setClickable(z2);
            this.f22407j.setClickable(z2);
        }
        if ((j10 & 912) != 0) {
            this.f22405h.setVisibility(i12);
            this.f22407j.setVisibility(i11);
        }
        if ((j10 & 544) != 0) {
            LinearLayout linearLayout = this.f22405h;
            gi.k.m(linearLayout, "view");
            ViewGroup.LayoutParams layoutParams = linearLayout.getLayoutParams();
            layoutParams.height = (int) dimension3;
            linearLayout.setLayoutParams(layoutParams);
            LinearLayout linearLayout2 = this.f22406i;
            gi.k.m(linearLayout2, "view");
            if ((linearLayout2.getResources().getConfiguration().getLayoutDirection() == 1 ? 1 : i6) != 0) {
                linearLayout2.setPadding((int) dimension, linearLayout2.getPaddingTop(), linearLayout2.getPaddingLeft(), linearLayout2.getPaddingBottom());
            } else {
                linearLayout2.setPadding(linearLayout2.getPaddingLeft(), linearLayout2.getPaddingTop(), (int) dimension, linearLayout2.getPaddingBottom());
            }
            TextView textView = this.f22407j;
            gi.k.m(textView, "view");
            ViewGroup.LayoutParams layoutParams2 = textView.getLayoutParams();
            gi.k.k(layoutParams2, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams2;
            marginLayoutParams.setMarginEnd((int) dimension2);
            textView.setLayoutParams(marginLayoutParams);
        }
        if ((j10 & 552) != 0) {
            gi.k.T(this.f22405h, f13);
        }
        if ((j10 & 514) != 0) {
            gi.k.T(this.f22407j, fSafeUnbox2);
        }
        if ((j10 & 513) != 0) {
            gi.k.S(this.f22408k, fSafeUnbox);
        }
    }

    @Override // sc.a
    public final void f(Boolean bool) {
        this.f22415r = bool;
        synchronized (this) {
            this.f22419u |= 8;
        }
        notifyPropertyChanged(37);
        super.requestRebind();
    }

    @Override // sc.a
    public final void g(Integer num) {
        this.f22413p = num;
        synchronized (this) {
            this.f22419u |= 64;
        }
        notifyPropertyChanged(42);
        super.requestRebind();
    }

    @Override // sc.a
    public final void h(Boolean bool) {
        this.f22411n = bool;
        synchronized (this) {
            this.f22419u |= 16;
        }
        notifyPropertyChanged(54);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f22419u != 0;
        }
    }

    @Override // sc.a
    public final void i(Boolean bool) {
        this.f22410m = bool;
        synchronized (this) {
            this.f22419u |= 128;
        }
        notifyPropertyChanged(55);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f22419u = 512L;
        }
        requestRebind();
    }

    @Override // sc.a
    public final void j(Float f10) {
        this.f22417t = f10;
        synchronized (this) {
            this.f22419u |= 2;
        }
        notifyPropertyChanged(61);
        super.requestRebind();
    }

    @Override // sc.a
    public final void k(Float f10) {
        this.f22412o = f10;
        synchronized (this) {
            this.f22419u |= 1;
        }
        notifyPropertyChanged(71);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (71 == i6) {
            k((Float) obj);
        } else if (61 == i6) {
            j((Float) obj);
        } else if (14 == i6) {
            c((Boolean) obj);
        } else if (37 == i6) {
            f((Boolean) obj);
        } else if (54 == i6) {
            h((Boolean) obj);
        } else if (35 == i6) {
            e((Boolean) obj);
        } else if (42 == i6) {
            g((Integer) obj);
        } else if (55 == i6) {
            i((Boolean) obj);
        } else {
            if (24 != i6) {
                return false;
            }
            d((Integer) obj);
        }
        return true;
    }
}
