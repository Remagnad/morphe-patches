package bb;

import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewStub;
import android.widget.ImageView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewStubProxy;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.honeypots.folder.presentation.BlurBackground;
import com.honeyspace.ui.honeypots.folder.presentation.ColorBackground;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderColorButton;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRView;
import com.honeyspace.ui.honeypots.folder.presentation.OpenPopupFolderContainer;
import com.sec.android.app.launcher.R;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends s {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f3742t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final SparseIntArray f3743u;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public long f3744s;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(9);
        f3742t = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"open_popup_folder_title"}, new int[]{8}, new int[]{R.layout.open_popup_folder_title});
        SparseIntArray sparseIntArray = new SparseIntArray();
        f3743u = sparseIntArray;
        sparseIntArray.put(R.id.palette_stub, 5);
        sparseIntArray.put(R.id.folder_page_indicator_stub, 7);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public t(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 9, f3742t, f3743u);
        super(dataBindingComponent, view, (ImageView) objArrMapBindings[3], (BlurBackground) objArrMapBindings[2], (ColorBackground) objArrMapBindings[1], (OpenFolderColorButton) objArrMapBindings[4], (OpenPopupFolderContainer) objArrMapBindings[0], (OpenFolderFRView) objArrMapBindings[6], new ViewStubProxy((ViewStub) objArrMapBindings[7]), (u) objArrMapBindings[8], new ViewStubProxy((ViewStub) objArrMapBindings[5]));
        this.f3744s = -1L;
        this.f3730e.setTag(null);
        this.f3731h.setTag(null);
        this.f3732i.setTag(null);
        this.f3733j.setTag(null);
        this.f3734k.setTag(null);
        this.f3735l.setTag(null);
        this.f3736m.setContainingBinding(this);
        setContainedBinding(this.f3737n);
        this.f3738o.setContainingBinding(this);
        setRootTag(view);
        invalidateAll();
    }

    @Override // bb.s
    public final void c(FastRecyclerViewModel fastRecyclerViewModel) {
        this.f3740q = fastRecyclerViewModel;
        synchronized (this) {
            this.f3744s |= 32;
        }
        notifyPropertyChanged(22);
        super.requestRebind();
    }

    @Override // bb.s
    public final void d(i0 i0Var) {
        this.f3739p = i0Var;
        synchronized (this) {
            this.f3744s |= 8;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:19:0x005f  */
    /* JADX WARN: Code duplicated, block: B:73:0x014a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:74:0x014c  */
    /* JADX WARN: Code duplicated, block: B:75:0x014f  */
    /* JADX WARN: Code duplicated, block: B:78:0x0157  */
    /* JADX WARN: Code duplicated, block: B:79:0x015e  */
    /* JADX WARN: Code duplicated, block: B:81:0x0165  */
    /* JADX WARN: Code duplicated, block: B:84:0x0170 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:85:0x0172  */
    /* JADX WARN: Code duplicated, block: B:86:0x0175  */
    /* JADX WARN: Code duplicated, block: B:89:0x017d  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float f10;
        Drawable drawable;
        int i6;
        int i10;
        int i11;
        int i12;
        boolean z2;
        boolean zO0;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        int i22;
        int iA;
        int i23;
        int i24;
        Drawable drawableE;
        cb.i iVar;
        boolean z3;
        int i25;
        int i26;
        int iL;
        int iK;
        int iD;
        int iH;
        int iJ;
        int iM;
        int iC;
        int iF;
        int iB;
        int i27;
        int iG;
        boolean z9;
        float fSafeUnbox;
        MutableLiveData mutableLiveData;
        MutableLiveData mutableLiveData2;
        Float f11;
        cb.h hVar;
        boolean zK0;
        boolean zM0;
        boolean zN0;
        long j11;
        long j12;
        boolean z10;
        synchronized (this) {
            j10 = this.f3744s;
            this.f3744s = 0L;
        }
        i0 i0Var = this.f3739p;
        FastRecyclerViewModel fastRecyclerViewModel = this.f3740q;
        float fSafeUnbox2 = 0.0f;
        cb.i iVar2 = null;
        if ((78 & j10) != 0) {
            long j13 = j10 & 72;
            if (j13 != 0) {
                if (i0Var != null) {
                    zK0 = i0Var.K0();
                    zM0 = i0Var.m0();
                    zN0 = i0Var.n0();
                    String str = (String) i0Var.T().get(GlobalSettingKeys.INSTANCE.getWALLPAPER_THEME_COLOR()).getValue();
                    if (str == null) {
                        z10 = false;
                    } else {
                        if (str.length() > 0) {
                            z10 = true;
                        } else {
                            z10 = false;
                        }
                    }
                    zO0 = i0Var.o0();
                    hVar = i0Var.H;
                    z3 = z10;
                } else {
                    hVar = null;
                    z3 = false;
                    zO0 = false;
                    zK0 = false;
                    zM0 = false;
                    zN0 = false;
                }
                if (j13 != 0) {
                    j10 |= zK0 ? QuickStepContract.SYSUI_STATE_SEARCH_DISABLED : 512L;
                }
                if ((j10 & 72) != 0) {
                    j10 |= zM0 ? QuickStepContract.SYSUI_STATE_IME_SWITCHER_SHOWING : QuickStepContract.SYSUI_STATE_MAGNIFICATION_OVERLAP;
                }
                if ((j10 & 72) != 0) {
                    j10 |= zN0 ? QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED : QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                }
                if ((j10 & 72) != 0) {
                    j10 = z3 ? j10 | 256 : j10 | 128;
                }
                if ((j10 & 72) != 0) {
                    if (zO0) {
                        j11 = j10 | QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE;
                        j12 = QuickStepContract.SYSUI_STATE_IME_SHOWING;
                    } else {
                        j11 = j10 | QuickStepContract.SYSUI_STATE_DIALOG_SHOWING;
                        j12 = QuickStepContract.SYSUI_STATE_ALLOW_GESTURE_IGNORING_BAR_VISIBILITY;
                    }
                    j10 = j11 | j12;
                }
                drawableE = k9.c.E(this.f3734k.getContext(), zK0 ? R.drawable.folder_background_dim_only : R.drawable.folder_background_popup);
                i16 = zM0 ? 0 : 8;
                i25 = zN0 ? 0 : 8;
                i26 = zO0 ? 0 : 8;
                iVar = hVar != null ? hVar.f4426t : null;
                if (iVar != null) {
                    iL = iVar.l();
                    iK = iVar.k();
                    iD = iVar.d();
                    iH = iVar.h();
                    iJ = iVar.j();
                    iM = iVar.m();
                    iC = iVar.c();
                    iF = iVar.f();
                    iB = iVar.b();
                    i27 = iVar.i();
                    iG = iVar.g();
                    z9 = z3;
                }
                if ((j10 & 74) != 0) {
                    if (i0Var != null) {
                        mutableLiveData2 = i0Var.D;
                    } else {
                        mutableLiveData2 = null;
                    }
                    updateLiveDataRegistration(1, mutableLiveData2);
                    if (mutableLiveData2 != null) {
                        f11 = (Float) mutableLiveData2.getValue();
                    } else {
                        f11 = null;
                    }
                    fSafeUnbox = ViewDataBinding.safeUnbox(f11);
                } else {
                    fSafeUnbox = 0.0f;
                }
                if ((j10 & 76) != 0) {
                    if (i0Var != null) {
                        mutableLiveData = i0Var.B;
                    } else {
                        mutableLiveData = null;
                    }
                    updateLiveDataRegistration(2, mutableLiveData);
                    fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
                }
                iVar2 = iVar;
                i6 = i25;
                i14 = i26;
                i15 = iL;
                i17 = iK;
                i18 = iH;
                i10 = iM;
                i20 = iF;
                i21 = i27;
                i22 = iG;
                drawable = drawableE;
                f10 = fSafeUnbox2;
                i11 = iC;
                i12 = iB;
                fSafeUnbox2 = fSafeUnbox;
                i13 = iD;
                i19 = iJ;
                z2 = z9;
            } else {
                drawableE = null;
                iVar = null;
                z3 = false;
                zO0 = false;
                i16 = 0;
                i25 = 0;
                i26 = 0;
            }
            iL = 0;
            iK = 0;
            iD = 0;
            iH = 0;
            iJ = 0;
            iM = 0;
            iC = 0;
            iF = 0;
            iB = 0;
            i27 = 0;
            iG = 0;
            z9 = z3;
            if ((j10 & 74) != 0) {
                if (i0Var != null) {
                    mutableLiveData2 = i0Var.D;
                } else {
                    mutableLiveData2 = null;
                }
                updateLiveDataRegistration(1, mutableLiveData2);
                if (mutableLiveData2 != null) {
                    f11 = (Float) mutableLiveData2.getValue();
                } else {
                    f11 = null;
                }
                fSafeUnbox = ViewDataBinding.safeUnbox(f11);
            } else {
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 76) != 0) {
                if (i0Var != null) {
                    mutableLiveData = i0Var.B;
                } else {
                    mutableLiveData = null;
                }
                updateLiveDataRegistration(2, mutableLiveData);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
            }
            iVar2 = iVar;
            i6 = i25;
            i14 = i26;
            i15 = iL;
            i17 = iK;
            i18 = iH;
            i10 = iM;
            i20 = iF;
            i21 = i27;
            i22 = iG;
            drawable = drawableE;
            f10 = fSafeUnbox2;
            i11 = iC;
            i12 = iB;
            fSafeUnbox2 = fSafeUnbox;
            i13 = iD;
            i19 = iJ;
            z2 = z9;
        } else {
            f10 = 0.0f;
            drawable = null;
            i6 = 0;
            i10 = 0;
            i11 = 0;
            i12 = 0;
            z2 = false;
            zO0 = false;
            i13 = 0;
            i14 = 0;
            i15 = 0;
            i16 = 0;
            i17 = 0;
            i18 = 0;
            i19 = 0;
            i20 = 0;
            i21 = 0;
            i22 = 0;
        }
        boolean zQ0 = ((128 & j10) == 0 || i0Var == null) ? false : i0Var.q0();
        if ((j10 & 98304) != 0) {
            iA = iVar2 != null ? iVar2.a() : 0;
            i23 = (j10 & QuickStepContract.SYSUI_STATE_DIALOG_SHOWING) != 0 ? iA + i10 : 0;
        } else {
            iA = 0;
            i23 = 0;
        }
        long j14 = j10 & 72;
        if (j14 != 0) {
            boolean z11 = z2 ? true : zQ0;
            if (!zO0) {
                iA = i23;
            }
            if (j14 != 0) {
                j10 |= z11 ? 4096L : QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
            }
            i24 = z11 ? 0 : 8;
        } else {
            i24 = 0;
            iA = 0;
        }
        if ((j10 & 72) != 0) {
            this.f3730e.setVisibility(i16);
            zl.b.R(i10, this.f3730e);
            zl.b.S(this.f3730e, iA);
            zl.b.T(this.f3730e, i15);
            zl.b.V(i10, this.f3730e);
            this.f3731h.setVisibility(i6);
            zl.b.R(i11, this.f3731h);
            zl.b.V(i13, this.f3731h);
            this.f3732i.setVisibility(i24);
            zl.b.R(i11, this.f3732i);
            zl.b.V(i13, this.f3732i);
            this.f3733j.setVisibility(i14);
            zl.b.R(i10, this.f3733j);
            zl.b.S(this.f3733j, i12);
            zl.b.T(this.f3733j, i15);
            zl.b.V(i10, this.f3733j);
            ViewBindingAdapter.setBackground(this.f3734k, drawable);
            float f12 = i22;
            ViewBindingAdapter.setPaddingLeft(this.f3735l, f12);
            ViewBindingAdapter.setPaddingTop(this.f3735l, i19);
            ViewBindingAdapter.setPaddingRight(this.f3735l, f12);
            ViewBindingAdapter.setPaddingBottom(this.f3735l, i21);
            zl.b.R(i20, this.f3735l);
            zl.b.T(this.f3735l, i18);
            zl.b.V(i17, this.f3735l);
            this.f3737n.c(i0Var);
            if (this.f3738o.isInflated()) {
                this.f3738o.getBinding().setVariable(67, i0Var);
            }
        }
        if ((76 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f3734k.setAlpha(f10);
        }
        if ((74 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            float f13 = fSafeUnbox2;
            this.f3734k.setScaleX(f13);
            this.f3734k.setScaleY(f13);
        }
        if ((j10 & 96) != 0 && this.f3736m.isInflated()) {
            this.f3736m.getBinding().setVariable(67, fastRecyclerViewModel);
        }
        ViewDataBinding.executeBindingsOn(this.f3737n);
        if (this.f3736m.getBinding() != null) {
            ViewDataBinding.executeBindingsOn(this.f3736m.getBinding());
        }
        if (this.f3738o.getBinding() != null) {
            ViewDataBinding.executeBindingsOn(this.f3738o.getBinding());
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f3744s != 0) {
                return true;
            }
            return this.f3737n.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3744s = 64L;
        }
        this.f3737n.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f3744s |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f3744s |= 2;
            }
            return true;
        }
        if (i6 != 2) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f3744s |= 4;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f3737n.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 == i6) {
            d((i0) obj);
        } else if (25 == i6) {
            this.f3741r = (FolderItem) obj;
        } else {
            if (22 != i6) {
                return false;
            }
            c((FastRecyclerViewModel) obj);
        }
        return true;
    }
}
