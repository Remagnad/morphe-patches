package oa;

import android.content.Context;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.common.util.PackageUtils;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.ScreenGridViewModel;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends g implements qa.a {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final SparseIntArray f18794r;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final FrameLayout f18795n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final com.google.android.material.datepicker.s f18796o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final com.google.android.material.datepicker.s f18797p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f18798q;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f18794r = sparseIntArray;
        sparseIntArray.put(R.id.screen_grid_title, 6);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public h(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 7, (ViewDataBinding.IncludedLayouts) null, f18794r);
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[3];
        LinearLayout linearLayout2 = (LinearLayout) objArrMapBindings[2];
        Button button = (Button) objArrMapBindings[4];
        Button button2 = (Button) objArrMapBindings[5];
        super(dataBindingComponent, view, linearLayout, linearLayout2, button, button2, (LinearLayout) objArrMapBindings[1]);
        this.f18798q = -1L;
        this.f18788e.setTag(null);
        FrameLayout frameLayout = (FrameLayout) objArrMapBindings[0];
        this.f18795n = frameLayout;
        frameLayout.setTag(null);
        this.f18789h.setTag(null);
        this.f18790i.setTag(null);
        this.f18791j.setTag(null);
        this.f18792k.setTag(null);
        setRootTag(view);
        this.f18796o = new com.google.android.material.datepicker.s(2, 1, this);
        this.f18797p = new com.google.android.material.datepicker.s(1, 1, this);
        invalidateAll();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:50:0x00c7  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // qa.a
    public final void _internalCallbackOnClick(int i6, View view) {
        String str;
        if (i6 == 1) {
            ScreenGridViewModel screenGridViewModel = this.f18793l;
            if (!(screenGridViewModel != null) || view == null) {
                return;
            }
            view.getContext();
            screenGridViewModel.a(view.getContext());
            return;
        }
        if (i6 != 2) {
            return;
        }
        ScreenGridViewModel screenGridViewModel2 = this.f18793l;
        if (!(screenGridViewModel2 != null) || view == null) {
            return;
        }
        view.getContext();
        Context context = view.getContext();
        screenGridViewModel2.getClass();
        gi.k.m(context, "context");
        String str2 = (String) screenGridViewModel2.f6750n.getValue();
        if (str2 != null) {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(screenGridViewModel2), null, null, new ta.r(screenGridViewModel2, dn.n.D0(str2, new String[]{"x"}), null), 3, null);
            HoneyScreenManager honeyScreenManager = screenGridViewModel2.f6745i;
            if (honeyScreenManager.getSettingsValue()) {
                PackageUtils.INSTANCE.startHomeSettingActivity(context, honeyScreenManager.getSettingsValue());
            }
        }
        SALogging sALogging = screenGridViewModel2.f6749m;
        Context context2 = screenGridViewModel2.f6743e;
        String str3 = (String) screenGridViewModel2.f6751o.getValue();
        if (str3 != null) {
            switch (str3) {
                case "3x5":
                    str = "7";
                    break;
                case "4x4":
                    str = SALogging.Constants.Detail.ITEM_CLICK_HOTSEAT_FOLDER;
                    break;
                case "4x5":
                    str = "1";
                    break;
                case "4x6":
                    str = "2";
                    break;
                case "5x5":
                    str = "3";
                    break;
                case "5x6":
                    str = "4";
                    break;
                case "6x5":
                    str = SALogging.Constants.Detail.ITEM_CLICK_APP_FOLDER;
                    break;
                default:
                    str = "";
                    break;
            }
        } else {
            str = "";
        }
        SALogging.insertEventLog$default(sALogging, context2, SALogging.Constants.Screen.SETTINGS_APPS_GRID, SALogging.Constants.Event.APPS_GRID_APPLY, 0L, screenGridViewModel2.f6747k.isCoverSyncedDisplay() ? str.concat(str) : str, null, 40, null);
    }

    @Override // oa.g
    public final void c(ScreenGridViewModel screenGridViewModel) {
        this.f18793l = screenGridViewModel;
        synchronized (this) {
            this.f18798q |= 2;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float f10;
        int i6;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        int iC;
        int i15;
        int i16;
        int iF;
        int i17;
        int iK;
        int i18;
        boolean z2;
        int i19;
        int taskbarHeight;
        synchronized (this) {
            j10 = this.f18798q;
            this.f18798q = 0L;
        }
        ScreenGridViewModel screenGridViewModel = this.f18793l;
        long j11 = j10 & 7;
        if (j11 != 0) {
            ta.k kVar = null;
            MutableLiveData mutableLiveData = screenGridViewModel != null ? screenGridViewModel.f6753q : null;
            updateLiveDataRegistration(0, mutableLiveData);
            boolean zSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Boolean) mutableLiveData.getValue() : null);
            if (j11 != 0) {
                j10 |= zSafeUnbox ? 16L : 8L;
            }
            float f11 = zSafeUnbox ? 1.0f : 0.4f;
            if ((j10 & 6) != 0) {
                ta.l lVar = screenGridViewModel != null ? screenGridViewModel.f6754r : null;
                if (lVar != null) {
                    int i20 = lVar.a().getInsets().left + lVar.a().getCutout().left;
                    ta.k kVar2 = lVar.f22989g;
                    taskbarHeight = lVar.f22986d ? lVar.f22987e.getTaskbarHeight(lVar.f22983a) : lVar.a().getInsets().bottom;
                    i16 = lVar.a().getInsets().right + lVar.a().getCutout().right;
                    i19 = i20;
                    kVar = kVar2;
                } else {
                    i19 = 0;
                    taskbarHeight = 0;
                    i16 = 0;
                }
                if (kVar != null) {
                    int iG = kVar.g();
                    int iE = kVar.e();
                    int iA = kVar.a();
                    int iH = kVar.h();
                    int iJ = kVar.j();
                    int iB = kVar.b();
                    int iD = kVar.d();
                    i10 = taskbarHeight;
                    z2 = zSafeUnbox;
                    i11 = iG;
                    i13 = iE;
                    i17 = iA;
                    i18 = iJ;
                    iK = kVar.k();
                    iF = kVar.f();
                    i15 = i19;
                    iC = kVar.c();
                    i6 = iB;
                    i14 = iD;
                    f10 = f11;
                    i12 = iH;
                }
            } else {
                i19 = 0;
                taskbarHeight = 0;
                i16 = 0;
            }
            i15 = i19;
            f10 = f11;
            i10 = taskbarHeight;
            z2 = zSafeUnbox;
            i6 = 0;
            i11 = 0;
            i12 = 0;
            i13 = 0;
            i14 = 0;
            iC = 0;
            iF = 0;
            i17 = 0;
            iK = 0;
            i18 = 0;
        } else {
            f10 = 0.0f;
            i6 = 0;
            i10 = 0;
            i11 = 0;
            i12 = 0;
            i13 = 0;
            i14 = 0;
            iC = 0;
            i15 = 0;
            i16 = 0;
            iF = 0;
            i17 = 0;
            iK = 0;
            i18 = 0;
            z2 = false;
        }
        if ((6 & j10) != 0) {
            LinearLayout linearLayout = this.f18788e;
            gi.k.m(linearLayout, "view");
            ViewGroup.LayoutParams layoutParams = linearLayout.getLayoutParams();
            if (layoutParams == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            }
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
            marginLayoutParams.width = i13;
            linearLayout.setLayoutParams(marginLayoutParams);
            LinearLayout linearLayout2 = this.f18788e;
            gi.k.m(linearLayout2, "view");
            ViewGroup.LayoutParams layoutParams2 = linearLayout2.getLayoutParams();
            if (layoutParams2 == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            }
            FrameLayout.LayoutParams layoutParams3 = (FrameLayout.LayoutParams) layoutParams2;
            layoutParams3.gravity = i6;
            linearLayout2.setLayoutParams(layoutParams3);
            zl.b.U(this.f18788e, i14);
            BindingAdapters.setLayoutMarginHorizontal(this.f18788e, iC);
            ViewBindingAdapter.setPaddingLeft(this.f18795n, i15);
            ViewBindingAdapter.setPaddingRight(this.f18795n, i16);
            ViewBindingAdapter.setPaddingBottom(this.f18795n, i10);
            LinearLayout linearLayout3 = this.f18789h;
            gi.k.m(linearLayout3, "view");
            ViewGroup.LayoutParams layoutParams4 = linearLayout3.getLayoutParams();
            if (layoutParams4 == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            }
            ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams) layoutParams4;
            marginLayoutParams2.height = i11;
            linearLayout3.setLayoutParams(marginLayoutParams2);
            LinearLayout linearLayout4 = this.f18789h;
            gi.k.m(linearLayout4, "view");
            ViewGroup.LayoutParams layoutParams5 = linearLayout4.getLayoutParams();
            if (layoutParams5 == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            }
            ViewGroup.MarginLayoutParams marginLayoutParams3 = (ViewGroup.MarginLayoutParams) layoutParams5;
            marginLayoutParams3.setMarginStart(i12);
            linearLayout4.setLayoutParams(marginLayoutParams3);
            LinearLayout linearLayout5 = this.f18789h;
            gi.k.m(linearLayout5, "view");
            ViewGroup.LayoutParams layoutParams6 = linearLayout5.getLayoutParams();
            if (layoutParams6 == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            }
            ViewGroup.MarginLayoutParams marginLayoutParams4 = (ViewGroup.MarginLayoutParams) layoutParams6;
            marginLayoutParams4.setMarginEnd(i12);
            linearLayout5.setLayoutParams(marginLayoutParams4);
            LinearLayout linearLayout6 = this.f18789h;
            gi.k.m(linearLayout6, "view");
            ViewGroup.LayoutParams layoutParams7 = linearLayout6.getLayoutParams();
            if (layoutParams7 == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            }
            ViewGroup.MarginLayoutParams marginLayoutParams5 = (ViewGroup.MarginLayoutParams) layoutParams7;
            marginLayoutParams5.bottomMargin = iF;
            linearLayout6.setLayoutParams(marginLayoutParams5);
            float f12 = i17;
            ViewBindingAdapter.setPaddingStart(this.f18790i, f12);
            ViewBindingAdapter.setPaddingEnd(this.f18790i, f12);
            ViewBindingAdapter.setPaddingStart(this.f18791j, f12);
            ViewBindingAdapter.setPaddingEnd(this.f18791j, f12);
            zl.b.U(this.f18792k, iK);
            LinearLayout linearLayout7 = this.f18792k;
            gi.k.m(linearLayout7, "view");
            ViewGroup.LayoutParams layoutParams8 = linearLayout7.getLayoutParams();
            if (layoutParams8 == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            }
            ViewGroup.MarginLayoutParams marginLayoutParams6 = (ViewGroup.MarginLayoutParams) layoutParams8;
            marginLayoutParams6.setMarginStart(i18);
            linearLayout7.setLayoutParams(marginLayoutParams6);
        }
        if ((4 & j10) != 0) {
            this.f18790i.setOnClickListener(this.f18797p);
            this.f18791j.setOnClickListener(this.f18796o);
        }
        if ((j10 & 7) != 0) {
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f18791j.setAlpha(f10);
            }
            this.f18791j.setEnabled(z2);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f18798q != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f18798q = 4L;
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
            this.f18798q |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((ScreenGridViewModel) obj);
        return true;
    }
}
