package oa;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.ScreenGridViewModel;
import com.sec.android.app.launcher.R;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends o implements qa.a {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final LinearLayout f18827k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final com.google.android.material.datepicker.s f18828l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f18829m;

    /* JADX WARN: Illegal instructions before constructor call */
    public p(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (TextView) objArrMapBindings[1]);
        this.f18829m = -1L;
        this.f18824e.setTag(null);
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[0];
        this.f18827k = linearLayout;
        linearLayout.setTag(null);
        setRootTag(view);
        this.f18828l = new com.google.android.material.datepicker.s(1, 1, this);
        invalidateAll();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:59:0x0112  */
    @Override // qa.a
    public final void _internalCallbackOnClick(int i6, View view) {
        String str;
        String str2;
        ScreenGridViewModel screenGridViewModel = this.f18826i;
        String str3 = this.f18825h;
        if (screenGridViewModel != null) {
            screenGridViewModel.getClass();
            gi.k.m(str3, "gridName");
            if (screenGridViewModel.e()) {
                List listD0 = dn.n.D0(str3, new String[]{"x"});
                str = Integer.parseInt((String) listD0.get(1)) + "x" + Integer.parseInt((String) listD0.get(0));
            } else {
                str = str3;
            }
            screenGridViewModel.f6750n.setValue(str3);
            screenGridViewModel.f6752p.setValue(Boolean.valueOf(true ^ gi.k.d(str, screenGridViewModel.d())));
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(screenGridViewModel), null, null, new ta.o(screenGridViewModel, str, null), 3, null);
            SALogging sALogging = screenGridViewModel.f6749m;
            Context context = screenGridViewModel.f6743e;
            switch (str3) {
                case "3x5":
                    str2 = SALogging.Constants.Event.APPS_GRID_CHANGE_TO_3X5;
                    break;
                case "4x5":
                    str2 = SALogging.Constants.Event.APPS_GRID_CHANGE_TO_4X5;
                    break;
                case "4x6":
                    str2 = SALogging.Constants.Event.APPS_GRID_CHANGE_TO_4X6;
                    break;
                case "5x5":
                    str2 = SALogging.Constants.Event.APPS_GRID_CHANGE_TO_5X5;
                    break;
                case "5x6":
                    str2 = SALogging.Constants.Event.APPS_GRID_CHANGE_TO_5X6;
                    break;
                case "6x5":
                    str2 = "7035";
                    break;
                case "6x6":
                    str2 = SALogging.Constants.Event.APPS_GRID_CHANGE_TO_6X6;
                    break;
                case "8x5":
                    str2 = SALogging.Constants.Event.APPS_GRID_CHANGE_TO_8X5;
                    break;
                case "8x6":
                    str2 = SALogging.Constants.Event.APPS_GRID_CHANGE_TO_8X6;
                    break;
                case "10x5":
                    str2 = "7045";
                    break;
                case "10x6":
                    str2 = SALogging.Constants.Event.APPS_GRID_CHANGE_TO_10X6;
                    break;
                default:
                    str2 = "";
                    break;
            }
            SALogging.insertEventLog$default(sALogging, context, SALogging.Constants.Screen.SETTINGS_APPS_GRID, str2, 0L, null, null, 56, null);
        }
    }

    @Override // oa.o
    public final void c(String str) {
        this.f18825h = str;
        synchronized (this) {
            this.f18829m |= 4;
        }
        notifyPropertyChanged(7);
        super.requestRebind();
    }

    @Override // oa.o
    public final void d(ScreenGridViewModel screenGridViewModel) {
        this.f18826i = screenGridViewModel;
        synchronized (this) {
            this.f18829m |= 2;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:37:0x0076  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float f10;
        Drawable drawableE;
        int i6;
        boolean zEquals;
        String strJ;
        long j11;
        long j12;
        synchronized (this) {
            j10 = this.f18829m;
            this.f18829m = 0L;
        }
        ScreenGridViewModel screenGridViewModel = this.f18826i;
        String str = this.f18825h;
        long j13 = 15 & j10;
        if (j13 != 0) {
            MutableLiveData mutableLiveData = screenGridViewModel != null ? screenGridViewModel.f6751o : null;
            updateLiveDataRegistration(0, mutableLiveData);
            zEquals = str != null ? str.equals(mutableLiveData != null ? (String) mutableLiveData.getValue() : null) : false;
            if (j13 != 0) {
                if (zEquals) {
                    j11 = j10 | 32 | 128;
                    j12 = 512;
                } else {
                    j11 = j10 | 16 | 64;
                    j12 = 256;
                }
                j10 = j11 | j12;
            }
            f10 = zEquals ? 1.0f : 0.5f;
            drawableE = zEquals ? k9.c.E(this.f18824e.getContext(), R.drawable.grid_button_background) : null;
            if ((j10 & 10) == 0) {
                i6 = 0;
            } else {
                ta.l lVar = screenGridViewModel != null ? screenGridViewModel.f6754r : null;
                ta.k kVar = lVar != null ? lVar.f22989g : null;
                if (kVar != null) {
                    i6 = kVar.i();
                } else {
                    i6 = 0;
                }
            }
        } else {
            f10 = 0.0f;
            drawableE = null;
            i6 = 0;
            zEquals = false;
        }
        if ((32 & j10) != 0) {
            strJ = com.honeyspace.ui.common.parser.a.j(str, screenGridViewModel != null ? screenGridViewModel.f6758v : null);
        } else {
            strJ = null;
        }
        long j14 = 15 & j10;
        if (j14 == 0) {
            str = null;
        } else if (zEquals) {
            str = strJ;
        }
        if ((10 & j10) != 0) {
            float f11 = i6;
            ViewBindingAdapter.setPaddingTop(this.f18824e, f11);
            ViewBindingAdapter.setPaddingBottom(this.f18824e, f11);
        }
        if (j14 != 0) {
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f18824e.setAlpha(f10);
            }
            ViewBindingAdapter.setBackground(this.f18824e, drawableE);
            TextView textView = this.f18824e;
            gi.k.m(textView, "textView");
            textView.setTextAppearance(zEquals ? R.style.SecSemiBold : R.style.SecRegular);
            if (ViewDataBinding.getBuildSdkInt() >= 4) {
                this.f18824e.setContentDescription(str);
            }
        }
        if ((j10 & 8) != 0) {
            this.f18827k.setOnClickListener(this.f18828l);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f18829m != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f18829m = 8L;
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
            this.f18829m |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 == i6) {
            d((ScreenGridViewModel) obj);
        } else {
            if (7 != i6) {
                return false;
            }
            c((String) obj);
        }
        return true;
    }
}
