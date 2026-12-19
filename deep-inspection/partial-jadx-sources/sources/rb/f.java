package rb;

import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.TextViewBindingAdapter;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.honeypots.homescreen.pageedit.HomeSettingButton;
import com.honeyspace.ui.honeypots.homescreen.pageedit.PageEditPanel;
import com.honeyspace.ui.honeypots.homescreen.pageedit.ThemeButton;
import com.honeyspace.ui.honeypots.homescreen.pageedit.WallpaperButton;
import com.honeyspace.ui.honeypots.homescreen.pageedit.WidgetButton;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomescreenViewModel;
import gi.k;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends e {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final WallpaperButton f21580j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ThemeButton f21581k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final WidgetButton f21582l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HomeSettingButton f21583m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f21584n;

    /* JADX WARN: Illegal instructions before constructor call */
    public f(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 5, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (PageEditPanel) objArrMapBindings[0]);
        this.f21584n = -1L;
        WallpaperButton wallpaperButton = (WallpaperButton) objArrMapBindings[1];
        this.f21580j = wallpaperButton;
        wallpaperButton.setTag(null);
        ThemeButton themeButton = (ThemeButton) objArrMapBindings[2];
        this.f21581k = themeButton;
        themeButton.setTag(null);
        WidgetButton widgetButton = (WidgetButton) objArrMapBindings[3];
        this.f21582l = widgetButton;
        widgetButton.setTag(null);
        HomeSettingButton homeSettingButton = (HomeSettingButton) objArrMapBindings[4];
        this.f21583m = homeSettingButton;
        homeSettingButton.setTag(null);
        this.f21577e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // rb.e
    public final void c(HomescreenViewModel homescreenViewModel) {
        this.f21578h = homescreenViewModel;
        synchronized (this) {
            this.f21584n |= 128;
        }
        notifyPropertyChanged(65);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:30:0x00be  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        Drawable drawable;
        Drawable drawable2;
        Drawable drawable3;
        Drawable drawable4;
        int i6;
        int i10;
        int i11;
        int i12;
        int i13;
        int iIntValue;
        int iIntValue2;
        int iIntValue3;
        int iH;
        int i14;
        float f10;
        int i15;
        int i16;
        float f11;
        int iSafeUnbox;
        Drawable drawable5;
        Drawable drawable6;
        Drawable drawable7;
        Drawable drawable8;
        int iG;
        int iJ;
        int iF;
        int iD;
        int iSafeUnbox2;
        float fSafeUnbox;
        int iSafeUnbox3;
        float fSafeUnbox2;
        synchronized (this) {
            j10 = this.f21584n;
            this.f21584n = 0L;
        }
        HomescreenViewModel homescreenViewModel = this.f21578h;
        if ((447 & j10) != 0) {
            if ((j10 & 385) != 0) {
                MutableLiveData mutableLiveData = homescreenViewModel != null ? homescreenViewModel.B : null;
                updateLiveDataRegistration(0, mutableLiveData);
                iSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Integer) mutableLiveData.getValue() : null);
            } else {
                iSafeUnbox = 0;
            }
            if ((j10 & 386) == 0) {
                drawable5 = null;
                drawable6 = null;
                drawable7 = null;
                drawable8 = null;
                i13 = 0;
                iIntValue = 0;
                iIntValue2 = 0;
                iIntValue3 = 0;
                iH = 0;
                iG = 0;
                iJ = 0;
                iF = 0;
                iD = 0;
            } else {
                StateFlow stateFlow = homescreenViewModel != null ? (StateFlow) homescreenViewModel.f6944n.getValue() : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 1, stateFlow);
                sb.f fVar = stateFlow != null ? (sb.f) stateFlow.getValue() : null;
                if (fVar != null) {
                    i13 = fVar.i();
                    drawable8 = (Drawable) fVar.f22395v.getValue();
                    iG = fVar.g();
                    iIntValue3 = ((Number) fVar.f22385l.getValue()).intValue();
                    iH = fVar.h();
                    iIntValue = ((Number) fVar.f22381h.getValue()).intValue();
                    iIntValue2 = ((Number) fVar.f22386m.getValue()).intValue();
                    iJ = fVar.j();
                    drawable5 = (Drawable) fVar.f22393t.getValue();
                    drawable6 = (Drawable) fVar.f22392s.getValue();
                    iF = fVar.f();
                    iD = fVar.d();
                    drawable7 = (Drawable) fVar.f22394u.getValue();
                } else {
                    drawable5 = null;
                    drawable6 = null;
                    drawable7 = null;
                    drawable8 = null;
                    i13 = 0;
                    iIntValue = 0;
                    iIntValue2 = 0;
                    iIntValue3 = 0;
                    iH = 0;
                    iG = 0;
                    iJ = 0;
                    iF = 0;
                    iD = 0;
                }
            }
            if ((j10 & 388) != 0) {
                StateFlow stateFlow2 = homescreenViewModel != null ? homescreenViewModel.M : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 2, stateFlow2);
                iSafeUnbox2 = ViewDataBinding.safeUnbox(stateFlow2 != null ? (Integer) stateFlow2.getValue() : null);
            } else {
                drawable5 = drawable5;
                iSafeUnbox2 = 0;
            }
            if ((j10 & 392) != 0) {
                MutableLiveData mutableLiveData2 = homescreenViewModel != null ? homescreenViewModel.f6955z : null;
                updateLiveDataRegistration(3, mutableLiveData2);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData2 != null ? (Float) mutableLiveData2.getValue() : null);
            } else {
                iSafeUnbox2 = iSafeUnbox2;
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 400) != 0) {
                StateFlow stateFlow3 = homescreenViewModel != null ? homescreenViewModel.K : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 4, stateFlow3);
                iSafeUnbox3 = ViewDataBinding.safeUnbox(stateFlow3 != null ? (Integer) stateFlow3.getValue() : null);
            } else {
                fSafeUnbox = fSafeUnbox;
                iSafeUnbox3 = 0;
            }
            if ((j10 & 416) != 0) {
                MutableStateFlow mutableStateFlow = homescreenViewModel != null ? homescreenViewModel.D : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 5, mutableStateFlow);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Float) mutableStateFlow.getValue() : null);
            } else {
                fSafeUnbox2 = 0.0f;
            }
            f11 = fSafeUnbox2;
            i16 = iSafeUnbox3;
            drawable4 = drawable5;
            i6 = iF;
            i10 = iD;
            i15 = iSafeUnbox2;
            f10 = fSafeUnbox;
            i14 = iSafeUnbox;
            drawable = drawable8;
            drawable2 = drawable7;
            i12 = iG;
            drawable3 = drawable6;
            i11 = iJ;
        } else {
            drawable = null;
            drawable2 = null;
            drawable3 = null;
            drawable4 = null;
            i6 = 0;
            i10 = 0;
            i11 = 0;
            i12 = 0;
            i13 = 0;
            iIntValue = 0;
            iIntValue2 = 0;
            iIntValue3 = 0;
            iH = 0;
            i14 = 0;
            f10 = 0.0f;
            i15 = 0;
            i16 = 0;
            f11 = 0.0f;
        }
        if ((j10 & 386) != 0) {
            float f12 = i12;
            ViewBindingAdapter.setPaddingTop(this.f21580j, f12);
            this.f21580j.setCompoundDrawablePadding(i6);
            float f13 = iH;
            TextViewBindingAdapter.setTextSize(this.f21580j, f13);
            TextViewBindingAdapter.setDrawableTop(this.f21580j, drawable3);
            BindingAdapters.setLayoutMarginHorizontal(this.f21580j, i10);
            uh.a.a0(this.f21580j, iIntValue);
            ViewBindingAdapter.setPaddingTop(this.f21581k, f12);
            this.f21581k.setCompoundDrawablePadding(i6);
            TextViewBindingAdapter.setTextSize(this.f21581k, f13);
            TextViewBindingAdapter.setDrawableTop(this.f21581k, drawable4);
            BindingAdapters.setLayoutMarginHorizontal(this.f21581k, i10);
            uh.a.a0(this.f21581k, iIntValue);
            ViewBindingAdapter.setPaddingTop(this.f21582l, f12);
            this.f21582l.setCompoundDrawablePadding(i6);
            TextViewBindingAdapter.setTextSize(this.f21582l, f13);
            TextViewBindingAdapter.setDrawableTop(this.f21582l, drawable2);
            BindingAdapters.setLayoutMarginHorizontal(this.f21582l, i10);
            uh.a.a0(this.f21582l, iIntValue);
            ViewBindingAdapter.setPaddingTop(this.f21583m, f12);
            this.f21583m.setCompoundDrawablePadding(i6);
            TextViewBindingAdapter.setTextSize(this.f21583m, f13);
            TextViewBindingAdapter.setDrawableTop(this.f21583m, drawable);
            BindingAdapters.setLayoutMarginHorizontal(this.f21583m, i10);
            uh.a.a0(this.f21583m, iIntValue);
            PageEditPanel pageEditPanel = this.f21577e;
            k.m(pageEditPanel, "view");
            pageEditPanel.getLayoutParams().height = i11;
            BindingAdapters.setLayoutMarginBottom(this.f21577e, i13);
            BindingAdapters.setLayoutMarginLeft(this.f21577e, iIntValue3);
            BindingAdapters.setLayoutMarginRight(this.f21577e, iIntValue2);
        }
        if ((j10 & 400) != 0) {
            this.f21580j.setVisibility(i16);
        }
        if ((j10 & 388) != 0) {
            this.f21581k.setVisibility(i15);
        }
        if ((j10 & 392) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f21577e.setAlpha(f10);
        }
        if ((j10 & 385) != 0) {
            this.f21577e.setVisibility(i14);
        }
        if ((j10 & 416) == 0 || ViewDataBinding.getBuildSdkInt() < 11) {
            return;
        }
        this.f21577e.setTranslationY(f11);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f21584n != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f21584n = 256L;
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
                this.f21584n |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f21584n |= 2;
            }
            return true;
        }
        if (i6 == 2) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f21584n |= 4;
            }
            return true;
        }
        if (i6 == 3) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f21584n |= 8;
            }
            return true;
        }
        if (i6 == 4) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f21584n |= 16;
            }
            return true;
        }
        if (i6 != 5) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f21584n |= 32;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (48 == i6) {
            this.f21579i = (wb.d) obj;
        } else {
            if (65 != i6) {
                return false;
            }
            c((HomescreenViewModel) obj);
        }
        return true;
    }
}
