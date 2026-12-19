package bb;

import android.graphics.Insets;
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
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderColorButton;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRView;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFullFolderContainer;
import com.sec.android.app.launcher.R;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends q {

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f3727u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final SparseIntArray f3728v;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f3729t;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(10);
        f3727u = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"open_folder_title"}, new int[]{9}, new int[]{R.layout.open_folder_title});
        SparseIntArray sparseIntArray = new SparseIntArray();
        f3728v = sparseIntArray;
        sparseIntArray.put(R.id.palette_stub, 3);
        sparseIntArray.put(R.id.preview_stub, 4);
        sparseIntArray.put(R.id.folder_page_indicator_stub, 6);
        sparseIntArray.put(R.id.drag_out_guide_stub, 7);
        sparseIntArray.put(R.id.drag_out_guide_bottom_stub, 8);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public r(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 10, f3727u, f3728v);
        super(dataBindingComponent, view, (ImageView) objArrMapBindings[1], new ViewStubProxy((ViewStub) objArrMapBindings[8]), new ViewStubProxy((ViewStub) objArrMapBindings[7]), (OpenFolderColorButton) objArrMapBindings[2], (OpenFullFolderContainer) objArrMapBindings[0], (OpenFolderFRView) objArrMapBindings[5], new ViewStubProxy((ViewStub) objArrMapBindings[6]), (o) objArrMapBindings[9], new ViewStubProxy((ViewStub) objArrMapBindings[3]), new ViewStubProxy((ViewStub) objArrMapBindings[4]));
        this.f3729t = -1L;
        this.f3714e.setTag(null);
        this.f3715h.setContainingBinding(this);
        this.f3716i.setContainingBinding(this);
        this.f3717j.setTag(null);
        this.f3718k.setTag(null);
        this.f3719l.setTag(null);
        this.f3720m.setContainingBinding(this);
        setContainedBinding(this.f3721n);
        this.f3722o.setContainingBinding(this);
        this.f3723p.setContainingBinding(this);
        setRootTag(view);
        invalidateAll();
    }

    @Override // bb.q
    public final void c(FastRecyclerViewModel fastRecyclerViewModel) {
        this.f3725r = fastRecyclerViewModel;
        synchronized (this) {
            this.f3729t |= 32;
        }
        notifyPropertyChanged(22);
        super.requestRebind();
    }

    @Override // bb.q
    public final void d(FolderItem folderItem) {
        this.f3726s = folderItem;
        synchronized (this) {
            this.f3729t |= 16;
        }
        notifyPropertyChanged(25);
        super.requestRebind();
    }

    @Override // bb.q
    public final void e(i0 i0Var) {
        this.f3724q = i0Var;
        synchronized (this) {
            this.f3729t |= 8;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0045  */
    /* JADX WARN: Code duplicated, block: B:32:0x0069  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        Drawable drawableB;
        int i6;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int iL;
        boolean zO0;
        int i19;
        int i20;
        float f10;
        float f11;
        int iA;
        int i21;
        long j11;
        int i22;
        FastRecyclerViewModel fastRecyclerViewModel;
        int i23;
        int i24;
        cb.i iVar;
        int iK;
        int iH;
        int iJ;
        int iM;
        int iF;
        int iB;
        int i25;
        int iG;
        float fSafeUnbox;
        float fSafeUnbox2;
        cb.h hVar;
        boolean z2;
        boolean z3;
        WindowBounds windowBoundsA;
        synchronized (this) {
            j10 = this.f3729t;
            this.f3729t = 0L;
        }
        i0 i0Var = this.f3724q;
        FolderItem folderItem = this.f3726s;
        FastRecyclerViewModel fastRecyclerViewModel2 = this.f3725r;
        cb.i iVar2 = null;
        if ((78 & j10) != 0) {
            long j12 = j10 & 72;
            if (j12 != 0) {
                if (i0Var != null) {
                    if (i0Var.o0()) {
                        MultiSelectMode multiSelectMode = (MultiSelectMode) i0Var.f13065e0.getValue();
                        if ((multiSelectMode == null || multiSelectMode.getVisibility()) ? false : true) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                    } else {
                        z2 = false;
                    }
                    drawableB = i0Var.B();
                    if (i0Var.m0()) {
                        MultiSelectMode multiSelectMode2 = (MultiSelectMode) i0Var.f13065e0.getValue();
                        if ((multiSelectMode2 == null || multiSelectMode2.getVisibility()) ? false : true) {
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                    } else {
                        z3 = false;
                    }
                    zO0 = i0Var.o0();
                    hVar = i0Var.H;
                } else {
                    drawableB = null;
                    hVar = null;
                    z2 = false;
                    z3 = false;
                    zO0 = false;
                }
                if (j12 != 0) {
                    j10 |= z2 ? 4096L : QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                }
                if ((j10 & 72) != 0) {
                    j10 |= z3 ? 256L : 128L;
                }
                if ((j10 & 72) != 0) {
                    j10 = zO0 ? j10 | QuickStepContract.SYSUI_STATE_SEARCH_DISABLED : j10 | 512;
                }
                i14 = z2 ? 0 : 8;
                i13 = z3 ? 0 : 8;
                if (hVar != null) {
                    windowBoundsA = hVar.a();
                    iVar = hVar.f4426t;
                } else {
                    iVar = null;
                    windowBoundsA = null;
                }
                Insets insetsIgnoreCutout = windowBoundsA != null ? windowBoundsA.getInsetsIgnoreCutout() : null;
                if (iVar != null) {
                    iL = iVar.l();
                    iK = iVar.k();
                    iH = iVar.h();
                    iJ = iVar.j();
                    iM = iVar.m();
                    iF = iVar.f();
                    iB = iVar.b();
                    i25 = iVar.i();
                    iG = iVar.g();
                } else {
                    iL = 0;
                    iK = 0;
                    iH = 0;
                    iJ = 0;
                    iM = 0;
                    iF = 0;
                    iB = 0;
                    i25 = 0;
                    iG = 0;
                }
                if (insetsIgnoreCutout != null) {
                    i17 = insetsIgnoreCutout.left;
                    i16 = insetsIgnoreCutout.right;
                } else {
                    i16 = 0;
                    i17 = 0;
                }
            } else {
                drawableB = null;
                iVar = null;
                i13 = 0;
                i14 = 0;
                i16 = 0;
                i17 = 0;
                iL = 0;
                zO0 = false;
                iK = 0;
                iH = 0;
                iJ = 0;
                iM = 0;
                iF = 0;
                iB = 0;
                i25 = 0;
                iG = 0;
            }
            if ((j10 & 74) != 0) {
                MutableLiveData mutableLiveData = i0Var != null ? i0Var.D : null;
                updateLiveDataRegistration(1, mutableLiveData);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 76) != 0) {
                MutableLiveData mutableLiveData2 = i0Var != null ? i0Var.B : null;
                updateLiveDataRegistration(2, mutableLiveData2);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData2 != null ? (Float) mutableLiveData2.getValue() : null);
            } else {
                fSafeUnbox2 = 0.0f;
            }
            f10 = fSafeUnbox;
            iVar2 = iVar;
            i6 = iM;
            i10 = iF;
            i15 = i25;
            i18 = iG;
            i20 = iH;
            i12 = iB;
            i11 = iJ;
            i19 = iK;
            f11 = fSafeUnbox2;
        } else {
            drawableB = null;
            i6 = 0;
            i10 = 0;
            i11 = 0;
            i12 = 0;
            i13 = 0;
            i14 = 0;
            i15 = 0;
            i16 = 0;
            i17 = 0;
            i18 = 0;
            iL = 0;
            zO0 = false;
            i19 = 0;
            i20 = 0;
            f10 = 0.0f;
            f11 = 0.0f;
        }
        long j13 = j10 & 80;
        long j14 = j10 & 96;
        if ((j10 & 1536) != 0) {
            iA = iVar2 != null ? iVar2.a() : 0;
            i21 = (j10 & 512) != 0 ? iA + i6 : 0;
        } else {
            iA = 0;
            i21 = 0;
        }
        long j15 = j10 & 72;
        if (j15 == 0) {
            j11 = j10;
            i22 = 0;
        } else if (zO0) {
            long j16 = j10;
            i22 = iA;
            j11 = j16;
        } else {
            j11 = j10;
            i22 = i21;
        }
        if (j15 != 0) {
            this.f3714e.setVisibility(i13);
            zl.b.R(i6, this.f3714e);
            zl.b.S(this.f3714e, i22);
            zl.b.T(this.f3714e, iL);
            zl.b.V(i6, this.f3714e);
            if (this.f3715h.isInflated()) {
                i23 = 67;
                this.f3715h.getBinding().setVariable(67, i0Var);
            } else {
                i23 = 67;
            }
            if (this.f3716i.isInflated()) {
                this.f3716i.getBinding().setVariable(i23, i0Var);
            }
            this.f3717j.setVisibility(i14);
            zl.b.R(i6, this.f3717j);
            zl.b.S(this.f3717j, i12);
            zl.b.T(this.f3717j, iL);
            zl.b.V(i6, this.f3717j);
            ViewBindingAdapter.setPaddingLeft(this.f3718k, i17);
            ViewBindingAdapter.setPaddingRight(this.f3718k, i16);
            ViewBindingAdapter.setBackground(this.f3719l, drawableB);
            float f12 = i18;
            ViewBindingAdapter.setPaddingLeft(this.f3719l, f12);
            ViewBindingAdapter.setPaddingTop(this.f3719l, i11);
            ViewBindingAdapter.setPaddingRight(this.f3719l, f12);
            ViewBindingAdapter.setPaddingBottom(this.f3719l, i15);
            zl.b.R(i10, this.f3719l);
            zl.b.T(this.f3719l, i20);
            zl.b.V(i19, this.f3719l);
            this.f3721n.c(i0Var);
            if (this.f3722o.isInflated()) {
                i24 = 67;
                this.f3722o.getBinding().setVariable(67, i0Var);
            } else {
                i24 = 67;
            }
            if (this.f3723p.isInflated()) {
                this.f3723p.getBinding().setVariable(i24, i0Var);
            }
        }
        if (j14 != 0) {
            if (this.f3715h.isInflated()) {
                fastRecyclerViewModel = fastRecyclerViewModel2;
                this.f3715h.getBinding().setVariable(22, fastRecyclerViewModel);
            } else {
                fastRecyclerViewModel = fastRecyclerViewModel2;
            }
            if (this.f3716i.isInflated()) {
                this.f3716i.getBinding().setVariable(22, fastRecyclerViewModel);
            }
            if (this.f3720m.isInflated()) {
                this.f3720m.getBinding().setVariable(67, fastRecyclerViewModel);
            }
        }
        if ((j11 & 76) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f3718k.setAlpha(f11);
        }
        if ((j11 & 74) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            float f13 = f10;
            this.f3718k.setScaleX(f13);
            this.f3718k.setScaleY(f13);
        }
        if (j13 != 0 && this.f3723p.isInflated()) {
            this.f3723p.getBinding().setVariable(25, folderItem);
        }
        ViewDataBinding.executeBindingsOn(this.f3721n);
        if (this.f3715h.getBinding() != null) {
            ViewDataBinding.executeBindingsOn(this.f3715h.getBinding());
        }
        if (this.f3716i.getBinding() != null) {
            ViewDataBinding.executeBindingsOn(this.f3716i.getBinding());
        }
        if (this.f3720m.getBinding() != null) {
            ViewDataBinding.executeBindingsOn(this.f3720m.getBinding());
        }
        if (this.f3722o.getBinding() != null) {
            ViewDataBinding.executeBindingsOn(this.f3722o.getBinding());
        }
        if (this.f3723p.getBinding() != null) {
            ViewDataBinding.executeBindingsOn(this.f3723p.getBinding());
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f3729t != 0) {
                return true;
            }
            return this.f3721n.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3729t = 64L;
        }
        this.f3721n.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f3729t |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f3729t |= 2;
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
            this.f3729t |= 4;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f3721n.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 == i6) {
            e((i0) obj);
        } else if (25 == i6) {
            d((FolderItem) obj);
        } else {
            if (22 != i6) {
                return false;
            }
            c((FastRecyclerViewModel) obj);
        }
        return true;
    }
}
