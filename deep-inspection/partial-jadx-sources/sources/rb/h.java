package rb;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.ViewModelKt;
import com.android.systemui.shared.system.QuickStepContract;
import com.google.android.material.datepicker.s;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel;
import com.sec.android.app.launcher.R;
import dn.n;
import gi.k;
import java.util.List;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends g implements ub.a {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final s f21589k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f21590l;

    /* JADX WARN: Illegal instructions before constructor call */
    public h(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (LinearLayout) objArrMapBindings[0], (TextView) objArrMapBindings[1]);
        this.f21590l = -1L;
        this.f21585e.setTag(null);
        this.f21586h.setTag(null);
        setRootTag(view);
        this.f21589k = new s(1, 2, this);
        invalidateAll();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:59:0x0135  */
    @Override // ub.a
    public final void _internalCallbackOnClick(int i6, View view) {
        String str;
        String str2;
        String str3 = this.f21587i;
        HomeGridViewModel homeGridViewModel = this.f21588j;
        if (homeGridViewModel != null) {
            homeGridViewModel.getClass();
            k.m(view, "view");
            k.m(str3, "gridData");
            LogTagBuildersKt.info(homeGridViewModel, "selected grid : ".concat(str3));
            z zVar = new z();
            if (homeGridViewModel.d()) {
                List listD0 = n.D0(str3, new String[]{"x"});
                str = Integer.parseInt((String) listD0.get(1)) + "x" + Integer.parseInt((String) listD0.get(0));
            } else {
                str = str3;
            }
            zVar.f16619e = str;
            homeGridViewModel.f6929n.setValue(str3);
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(homeGridViewModel), null, null, new ac.f(homeGridViewModel, zVar, null), 3, null);
            view.announceForAccessibility(zVar.f16619e + " " + homeGridViewModel.f6922e.getString(R.string.selected));
            SALogging sALogging = homeGridViewModel.f6927l;
            Context context = homeGridViewModel.f6922e;
            switch (str3) {
                case "3x5":
                    str2 = SALogging.Constants.Event.HOME_GRID_CHANGE_TO_3X5;
                    break;
                case "4x4":
                    str2 = SALogging.Constants.Event.HOME_GRID_CHANGE_TO_4X4;
                    break;
                case "4x5":
                    str2 = SALogging.Constants.Event.HOME_GRID_CHANGE_TO_4X5;
                    break;
                case "4x6":
                    str2 = SALogging.Constants.Event.HOME_GRID_CHANGE_TO_4X6;
                    break;
                case "5x5":
                    str2 = SALogging.Constants.Event.HOME_GRID_CHANGE_TO_5X5;
                    break;
                case "5x6":
                    str2 = SALogging.Constants.Event.HOME_GRID_CHANGE_TO_5X6;
                    break;
                case "6x5":
                    str2 = "7029";
                    break;
                case "8x5":
                    str2 = SALogging.Constants.Event.HOME_GRID_CHANGE_TO_8X5;
                    break;
                case "8x6":
                    str2 = SALogging.Constants.Event.HOME_GRID_CHANGE_TO_8X6;
                    break;
                case "10x5":
                    str2 = SALogging.Constants.Event.HOME_GRID_CHANGE_TO_10X5;
                    break;
                case "10x6":
                    str2 = SALogging.Constants.Event.HOME_GRID_CHANGE_TO_10X6;
                    break;
                default:
                    str2 = "";
                    break;
            }
            SALogging.insertEventLog$default(sALogging, context, SALogging.Constants.Screen.SETTINGS_HOME_GRID, str2, 0L, null, null, 56, null);
        }
    }

    @Override // rb.g
    public final void c(String str) {
        this.f21587i = str;
        synchronized (this) {
            this.f21590l |= 8;
        }
        notifyPropertyChanged(6);
        super.requestRebind();
    }

    @Override // rb.g
    public final void d(HomeGridViewModel homeGridViewModel) {
        this.f21588j = homeGridViewModel;
        synchronized (this) {
            this.f21590l |= 4;
        }
        notifyPropertyChanged(29);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:19:0x003f  */
    /* JADX WARN: Code duplicated, block: B:32:0x0063 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:33:0x0065  */
    /* JADX WARN: Code duplicated, block: B:35:0x006b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:36:0x006d  */
    /* JADX WARN: Code duplicated, block: B:37:0x0076  */
    /* JADX WARN: Code duplicated, block: B:40:0x0081  */
    /* JADX WARN: Code duplicated, block: B:41:0x0084  */
    /* JADX WARN: Code duplicated, block: B:43:0x0089  */
    /* JADX WARN: Code duplicated, block: B:46:0x009e  */
    /* JADX WARN: Code duplicated, block: B:47:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:49:0x00af  */
    /* JADX WARN: Code duplicated, block: B:52:0x00b6  */
    /* JADX WARN: Code duplicated, block: B:55:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:58:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:60:0x00e1  */
    /* JADX WARN: Code duplicated, block: B:63:0x00ee  */
    /* JADX WARN: Code duplicated, block: B:66:0x0101  */
    /* JADX WARN: Code duplicated, block: B:67:0x0105  */
    /* JADX WARN: Code duplicated, block: B:75:? A[RETURN, SYNTHETIC] */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int iJ;
        int iK;
        String str;
        long j11;
        float f10;
        Drawable drawable;
        int i6;
        int i10;
        long j12;
        long j13;
        synchronized (this) {
            j10 = this.f21590l;
            this.f21590l = 0L;
        }
        HomeGridViewModel homeGridViewModel = this.f21588j;
        String str2 = this.f21587i;
        boolean zEquals = false;
        String string = null;
        if ((31 & j10) != 0) {
            if ((j10 & 21) == 0) {
                iJ = 0;
                iK = 0;
            } else {
                StateFlow stateFlow = homeGridViewModel != null ? homeGridViewModel.f6935t : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 0, stateFlow);
                yb.f fVar = stateFlow != null ? (yb.f) stateFlow.getValue() : null;
                if (fVar != null) {
                    iK = fVar.k();
                    iJ = fVar.j();
                } else {
                    iJ = 0;
                    iK = 0;
                }
            }
            if ((j10 & 30) != 0) {
                MutableStateFlow mutableStateFlow = homeGridViewModel != null ? homeGridViewModel.f6930o : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 1, mutableStateFlow);
                if (mutableStateFlow != null) {
                    str = (String) mutableStateFlow.getValue();
                }
            }
            j11 = j10 & 30;
            if (j11 != 0) {
                zEquals = str2 != null ? str2.equals(str) : false;
                if (j11 != 0) {
                    if (zEquals) {
                        j12 = j10 | 64 | 256;
                        j13 = QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                    } else {
                        j12 = j10 | 32 | 128;
                        j13 = 512;
                    }
                    j10 = j12 | j13;
                }
                if (zEquals) {
                    f10 = 1.0f;
                } else {
                    f10 = 0.7f;
                }
                Drawable drawableE = zEquals ? k9.c.E(this.f21586h.getContext(), R.drawable.grid_button_background) : null;
                Resources resources = this.f21585e.getResources();
                if (zEquals) {
                    i10 = R.string.selected;
                } else {
                    i10 = R.string.not_selected;
                }
                Drawable drawable2 = drawableE;
                string = resources.getString(i10);
                drawable = drawable2;
            } else {
                f10 = 0.0f;
                drawable = null;
            }
            if ((21 & j10) != 0) {
                BindingAdapters.setLayoutMarginHorizontal(this.f21585e, iJ);
                float f11 = iK;
                ViewBindingAdapter.setPaddingTop(this.f21586h, f11);
                ViewBindingAdapter.setPaddingBottom(this.f21586h, f11);
            }
            if ((16 & j10) != 0) {
                this.f21585e.setOnClickListener(this.f21589k);
            }
            if ((j10 & 30) != 0) {
                if (ViewDataBinding.getBuildSdkInt() >= 30) {
                    this.f21585e.setStateDescription(string);
                }
                if (ViewDataBinding.getBuildSdkInt() >= 11) {
                    this.f21586h.setAlpha(f10);
                }
                ViewBindingAdapter.setBackground(this.f21586h, drawable);
                TextView textView = this.f21586h;
                k.m(textView, "textView");
                if (zEquals) {
                    i6 = R.style.SecSemiBold;
                } else {
                    i6 = R.style.SecRegular;
                }
                textView.setTextAppearance(i6);
            }
        }
        iJ = 0;
        iK = 0;
        str = null;
        j11 = j10 & 30;
        if (j11 != 0) {
            if (str2 != null) {
            }
            if (j11 != 0) {
                if (zEquals) {
                    j12 = j10 | 64 | 256;
                    j13 = QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                } else {
                    j12 = j10 | 32 | 128;
                    j13 = 512;
                }
                j10 = j12 | j13;
            }
            if (zEquals) {
                f10 = 1.0f;
            } else {
                f10 = 0.7f;
            }
            if (zEquals) {
            }
            Resources resources2 = this.f21585e.getResources();
            if (zEquals) {
                i10 = R.string.selected;
            } else {
                i10 = R.string.not_selected;
            }
            Drawable drawable3 = drawableE;
            string = resources2.getString(i10);
            drawable = drawable3;
        } else {
            f10 = 0.0f;
            drawable = null;
        }
        if ((21 & j10) != 0) {
            BindingAdapters.setLayoutMarginHorizontal(this.f21585e, iJ);
            float f12 = iK;
            ViewBindingAdapter.setPaddingTop(this.f21586h, f12);
            ViewBindingAdapter.setPaddingBottom(this.f21586h, f12);
        }
        if ((16 & j10) != 0) {
            this.f21585e.setOnClickListener(this.f21589k);
        }
        if ((j10 & 30) != 0) {
            if (ViewDataBinding.getBuildSdkInt() >= 30) {
                this.f21585e.setStateDescription(string);
            }
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f21586h.setAlpha(f10);
            }
            ViewBindingAdapter.setBackground(this.f21586h, drawable);
            TextView textView2 = this.f21586h;
            k.m(textView2, "textView");
            if (zEquals) {
                i6 = R.style.SecSemiBold;
            } else {
                i6 = R.style.SecRegular;
            }
            textView2.setTextAppearance(i6);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f21590l != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f21590l = 16L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f21590l |= 1;
            }
            return true;
        }
        if (i6 != 1) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f21590l |= 2;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (29 == i6) {
            d((HomeGridViewModel) obj);
        } else {
            if (6 != i6) {
                return false;
            }
            c((String) obj);
        }
        return true;
    }
}
