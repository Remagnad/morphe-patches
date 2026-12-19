package rb;

import android.content.Context;
import android.graphics.Point;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import com.google.android.material.datepicker.s;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.common.util.PackageUtils;
import com.honeyspace.ui.honeypots.homescreen.screengrid.ScreenGridPanel;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomescreenViewModel;
import com.sec.android.app.launcher.R;
import gi.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends i implements ub.a {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final SparseIntArray f21600s;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final s f21601p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final s f21602q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f21603r;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f21600s = sparseIntArray;
        sparseIntArray.put(R.id.screen_grid_title, 6);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public j(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 7, (ViewDataBinding.IncludedLayouts) null, f21600s);
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[3];
        LinearLayout linearLayout2 = (LinearLayout) objArrMapBindings[2];
        Button button = (Button) objArrMapBindings[4];
        ScreenGridPanel screenGridPanel = (ScreenGridPanel) objArrMapBindings[0];
        Button button2 = (Button) objArrMapBindings[5];
        super(dataBindingComponent, view, linearLayout, linearLayout2, button, screenGridPanel, button2, (LinearLayout) objArrMapBindings[1]);
        this.f21603r = -1L;
        this.f21592e.setTag(null);
        this.f21593h.setTag(null);
        this.f21594i.setTag(null);
        this.f21595j.setTag(null);
        this.f21596k.setTag(null);
        this.f21597l.setTag(null);
        setRootTag(view);
        this.f21601p = new s(2, 2, this);
        this.f21602q = new s(1, 2, this);
        invalidateAll();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:46:0x00b8  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // ub.a
    public final void _internalCallbackOnClick(int i6, View view) {
        String str;
        if (i6 == 1) {
            HomeGridViewModel homeGridViewModel = this.f21599n;
            if (!(homeGridViewModel != null) || view == null) {
                return;
            }
            view.getContext();
            Context context = view.getContext();
            homeGridViewModel.getClass();
            k.m(context, "context");
            LogTagBuildersKt.info(homeGridViewModel, "Cancel grid change");
            PackageUtils.INSTANCE.startHomeSettingActivity(context, homeGridViewModel.f6925j.getSettingsValue());
            Point pointA = homeGridViewModel.a();
            homeGridViewModel.f6929n.setValue(homeGridViewModel.b(pointA.x, pointA.y));
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(homeGridViewModel), null, null, new ac.b(homeGridViewModel, null), 3, null);
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(homeGridViewModel), null, null, new ac.e(homeGridViewModel, null), 3, null);
            SALogging.insertEventLog$default(homeGridViewModel.f6927l, context, SALogging.Constants.Screen.SETTINGS_HOME_GRID, SALogging.Constants.Event.HOME_GRID_CANCEL, 0L, null, null, 56, null);
            return;
        }
        if (i6 != 2) {
            return;
        }
        HomeGridViewModel homeGridViewModel2 = this.f21599n;
        if (!(homeGridViewModel2 != null) || view == null) {
            return;
        }
        view.getContext();
        Context context2 = view.getContext();
        homeGridViewModel2.getClass();
        k.m(context2, "context");
        LogTagBuildersKt.info(homeGridViewModel2, "Apply grid change");
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(homeGridViewModel2), null, null, new ac.d(homeGridViewModel2, null), 3, null);
        HoneyScreenManager honeyScreenManager = homeGridViewModel2.f6925j;
        if (honeyScreenManager.getSettingsValue()) {
            PackageUtils.INSTANCE.startHomeSettingActivity(context2, honeyScreenManager.getSettingsValue());
        }
        SALogging sALogging = homeGridViewModel2.f6927l;
        switch ((String) homeGridViewModel2.f6930o.getValue()) {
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
        CoverSyncHelper coverSyncHelper = homeGridViewModel2.coverSyncHelper;
        if (coverSyncHelper != null) {
            SALogging.insertEventLog$default(sALogging, context2, SALogging.Constants.Screen.SETTINGS_HOME_GRID, SALogging.Constants.Event.HOME_GRID_APPLY, 0L, coverSyncHelper.isCoverSyncedDisplay() ? str.concat(str) : str, null, 40, null);
        } else {
            k.Z("coverSyncHelper");
            throw null;
        }
    }

    @Override // rb.i
    public final void c(HomeGridViewModel homeGridViewModel) {
        this.f21599n = homeGridViewModel;
        synchronized (this) {
            this.f21603r |= 32;
        }
        notifyPropertyChanged(29);
        super.requestRebind();
    }

    @Override // rb.i
    public final void d(HomescreenViewModel homescreenViewModel) {
        this.f21598m = homescreenViewModel;
        synchronized (this) {
            this.f21603r |= 64;
        }
        notifyPropertyChanged(65);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:30:0x008c  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float f10;
        boolean zSafeUnbox;
        int i6;
        int i10;
        int i11;
        int i12;
        int iH;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        long j11;
        float f11;
        int i21;
        float fSafeUnbox;
        int iSafeUnbox;
        int iA;
        int iM;
        int iN;
        int iF;
        int iL;
        int iB;
        int iO;
        int iE;
        int iD;
        int iC;
        int iG;
        synchronized (this) {
            j10 = this.f21603r;
            this.f21603r = 0L;
        }
        HomeGridViewModel homeGridViewModel = this.f21599n;
        HomescreenViewModel homescreenViewModel = this.f21598m;
        if ((171 & j10) != 0) {
            if ((j10 & 161) != 0) {
                MutableLiveData mutableLiveData = homeGridViewModel != null ? homeGridViewModel.f6932q : null;
                updateLiveDataRegistration(0, mutableLiveData);
                zSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Boolean) mutableLiveData.getValue() : null);
            } else {
                zSafeUnbox = false;
            }
            if ((j10 & 162) == 0) {
                iH = 0;
                i13 = 0;
                iA = 0;
                iM = 0;
                iN = 0;
                iF = 0;
                iL = 0;
                iB = 0;
                iO = 0;
                iE = 0;
                iD = 0;
                iC = 0;
                iG = 0;
            } else {
                StateFlow stateFlow = homeGridViewModel != null ? homeGridViewModel.f6935t : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 1, stateFlow);
                yb.f fVar = stateFlow != null ? (yb.f) stateFlow.getValue() : null;
                if (fVar != null) {
                    i13 = fVar.i();
                    iA = fVar.a();
                    iM = fVar.m();
                    iN = fVar.n();
                    iF = fVar.f();
                    iL = fVar.l();
                    iB = fVar.b();
                    iO = fVar.o();
                    iE = fVar.e();
                    iD = fVar.d();
                    iC = fVar.c();
                    iG = fVar.g();
                    iH = fVar.h();
                } else {
                    iH = 0;
                    i13 = 0;
                    iA = 0;
                    iM = 0;
                    iN = 0;
                    iF = 0;
                    iL = 0;
                    iB = 0;
                    iO = 0;
                    iE = 0;
                    iD = 0;
                    iC = 0;
                    iG = 0;
                }
            }
            long j12 = j10 & 168;
            if (j12 != 0) {
                MutableLiveData mutableLiveData2 = homeGridViewModel != null ? homeGridViewModel.f6932q : null;
                updateLiveDataRegistration(3, mutableLiveData2);
                boolean zSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData2 != null ? (Boolean) mutableLiveData2.getValue() : null);
                if (j12 != 0) {
                    j10 |= zSafeUnbox2 ? 512L : 256L;
                }
                f10 = zSafeUnbox2 ? 1.0f : 0.4f;
                i11 = iA;
                i12 = iM;
                i6 = iN;
                i10 = iF;
                i14 = iL;
                i15 = iB;
                i16 = iO;
                i17 = iE;
                i18 = iD;
                i19 = iC;
                i20 = iG;
            } else {
                i11 = iA;
                i12 = iM;
                i6 = iN;
                i10 = iF;
                i14 = iL;
                i15 = iB;
                i16 = iO;
                i17 = iE;
                i18 = iD;
                i19 = iC;
                i20 = iG;
                f10 = 0.0f;
            }
        } else {
            f10 = 0.0f;
            zSafeUnbox = false;
            i6 = 0;
            i10 = 0;
            i11 = 0;
            i12 = 0;
            iH = 0;
            i13 = 0;
            i14 = 0;
            i15 = 0;
            i16 = 0;
            i17 = 0;
            i18 = 0;
            i19 = 0;
            i20 = 0;
        }
        if ((j10 & 212) != 0) {
            if ((j10 & 196) != 0) {
                MutableLiveData mutableLiveData3 = homescreenViewModel != null ? homescreenViewModel.F : null;
                updateLiveDataRegistration(2, mutableLiveData3);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData3 != null ? (Float) mutableLiveData3.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 208) != 0) {
                MutableLiveData mutableLiveData4 = homescreenViewModel != null ? homescreenViewModel.H : null;
                updateLiveDataRegistration(4, mutableLiveData4);
                iSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData4 != null ? (Integer) mutableLiveData4.getValue() : null);
            } else {
                iSafeUnbox = 0;
            }
            f11 = fSafeUnbox;
            i21 = iSafeUnbox;
            j11 = 162;
        } else {
            j11 = 162;
            f11 = 0.0f;
            i21 = 0;
        }
        if ((j10 & j11) != 0) {
            BindingAdapters.setLayoutWidth(this.f21592e, i10);
            LinearLayout linearLayout = this.f21592e;
            k.m(linearLayout, "view");
            ViewGroup.LayoutParams layoutParams = linearLayout.getLayoutParams();
            if (layoutParams == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            }
            FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
            layoutParams2.gravity = i19;
            linearLayout.setLayoutParams(layoutParams2);
            BindingAdapters.setLayoutMarginTop(this.f21592e, i17);
            BindingAdapters.setLayoutMarginHorizontal(this.f21592e, i18);
            BindingAdapters.setLayoutHeight(this.f21593h, iH);
            BindingAdapters.setLayoutMarginHorizontal(this.f21593h, i13);
            BindingAdapters.setLayoutMarginBottom(this.f21593h, i20);
            float f12 = i15;
            ViewBindingAdapter.setPaddingLeft(this.f21594i, f12);
            ViewBindingAdapter.setPaddingRight(this.f21594i, f12);
            ViewBindingAdapter.setPaddingBottom(this.f21595j, i11);
            ViewBindingAdapter.setPaddingLeft(this.f21595j, i14);
            ViewBindingAdapter.setPaddingRight(this.f21595j, i12);
            ViewBindingAdapter.setPaddingLeft(this.f21596k, f12);
            ViewBindingAdapter.setPaddingRight(this.f21596k, f12);
            BindingAdapters.setLayoutMarginTop(this.f21597l, i16);
            BindingAdapters.setLayoutMarginStart(this.f21597l, i6);
        }
        if ((128 & j10) != 0) {
            this.f21594i.setOnClickListener(this.f21602q);
            this.f21596k.setOnClickListener(this.f21601p);
        }
        if ((j10 & 196) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f21595j.setAlpha(f11);
        }
        if ((j10 & 208) != 0) {
            this.f21595j.setVisibility(i21);
        }
        if ((161 & j10) != 0) {
            this.f21596k.setEnabled(zSafeUnbox);
        }
        if ((j10 & 168) == 0 || ViewDataBinding.getBuildSdkInt() < 11) {
            return;
        }
        this.f21596k.setAlpha(f10);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f21603r != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f21603r = 128L;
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
                this.f21603r |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f21603r |= 2;
            }
            return true;
        }
        if (i6 == 2) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f21603r |= 4;
            }
            return true;
        }
        if (i6 == 3) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f21603r |= 8;
            }
            return true;
        }
        if (i6 != 4) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f21603r |= 16;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (29 == i6) {
            c((HomeGridViewModel) obj);
        } else {
            if (65 != i6) {
                return false;
            }
            d((HomescreenViewModel) obj);
        }
        return true;
    }
}
