package va;

import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.SearchView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.honeypots.appspicker.presentation.AppsPickerVoiceSearch;
import com.honeyspace.ui.honeypots.appspicker.viewmodel.AppsPickerViewModel;
import com.sec.android.app.launcher.R;
import gi.k;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final SparseIntArray f24394t;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final LinearLayout f24395r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public long f24396s;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f24394t = sparseIntArray;
        sparseIntArray.put(R.id.apps_picker_back_button, 7);
        sparseIntArray.put(R.id.select_count_text, 8);
        sparseIntArray.put(R.id.doneButtonLandScape, 9);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 10, (ViewDataBinding.IncludedLayouts) null, f24394t);
        super(dataBindingComponent, view, (ConstraintLayout) objArrMapBindings[1], (ImageView) objArrMapBindings[7], (LinearLayout) objArrMapBindings[0], (LinearLayout) objArrMapBindings[4], (Button) objArrMapBindings[6], (Button) objArrMapBindings[9], (SearchView) objArrMapBindings[2], (TextView) objArrMapBindings[8], (AppsPickerVoiceSearch) objArrMapBindings[3]);
        this.f24396s = -1L;
        this.f24384e.setTag(null);
        this.f24386i.setTag(null);
        this.f24387j.setTag(null);
        this.f24388k.setTag(null);
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[5];
        this.f24395r = linearLayout;
        linearLayout.setTag(null);
        this.f24390m.setTag(null);
        this.f24392o.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // va.a
    public final void c(AppsPickerViewModel appsPickerViewModel) {
        this.f24393p = appsPickerViewModel;
        synchronized (this) {
            this.f24396s |= 1;
        }
        notifyPropertyChanged(3);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:104:0x0178 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:105:0x017a  */
    /* JADX WARN: Code duplicated, block: B:108:0x0182  */
    /* JADX WARN: Code duplicated, block: B:115:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:82:0x0124  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        long j11;
        float fSafeUnbox;
        float fSafeUnbox2;
        float fSafeUnbox3;
        int iG;
        boolean zB;
        int iE;
        int iM;
        int iSafeUnbox;
        int iF;
        Integer numValueOf;
        int iSafeUnbox2;
        Integer numValueOf2;
        long j12;
        wa.c cVar;
        wa.c cVar2;
        wa.c cVar3;
        wa.c cVar4;
        Float fValueOf;
        Float fJ;
        Integer numValueOf3;
        Float fValueOf2;
        wa.c cVar5;
        wa.c cVar6;
        wa.c cVar7;
        wa.c cVar8;
        synchronized (this) {
            j10 = this.f24396s;
            this.f24396s = 0L;
        }
        AppsPickerViewModel appsPickerViewModel = this.f24393p;
        long j13 = j10 & 3;
        if (j13 != 0) {
            if (appsPickerViewModel != null) {
                wa.d dVar = appsPickerViewModel.f6769l;
                fValueOf2 = (dVar == null || (cVar8 = dVar.f24972c) == null) ? null : Float.valueOf(cVar8.a());
                wa.d dVar2 = appsPickerViewModel.f6769l;
                wa.c cVar9 = dVar2 != null ? dVar2.f24972c : null;
                k.j(cVar9);
                iF = cVar9.f();
                wa.d dVar3 = appsPickerViewModel.f6769l;
                fValueOf = (dVar3 == null || (cVar7 = dVar3.f24972c) == null) ? null : Float.valueOf(cVar7.d());
                wa.d dVar4 = appsPickerViewModel.f6769l;
                wa.c cVar10 = dVar4 != null ? dVar4.f24972c : null;
                k.j(cVar10);
                iE = cVar10.e();
                wa.d dVar5 = appsPickerViewModel.f6769l;
                numValueOf3 = (dVar5 == null || (cVar6 = dVar5.f24972c) == null) ? null : Integer.valueOf(cVar6.c());
                wa.d dVar6 = appsPickerViewModel.f6769l;
                wa.c cVar11 = dVar6 != null ? dVar6.f24972c : null;
                k.j(cVar11);
                iG = cVar11.g();
                zB = appsPickerViewModel.b();
                wa.d dVar7 = appsPickerViewModel.f6769l;
                fJ = (dVar7 == null || (cVar5 = dVar7.f24972c) == null) ? null : cVar5.j();
                wa.d dVar8 = appsPickerViewModel.f6769l;
                wa.c cVar12 = dVar8 != null ? dVar8.f24972c : null;
                k.j(cVar12);
                iM = cVar12.m();
            } else {
                iG = 0;
                zB = false;
                fValueOf = null;
                iE = 0;
                fJ = null;
                iM = 0;
                numValueOf3 = null;
                iF = 0;
                fValueOf2 = null;
            }
            if (j13 == 0) {
                j11 = 4;
            } else if (zB) {
                j10 |= 8;
                j11 = 4;
            } else {
                j11 = 4;
                j10 |= 4;
            }
            fSafeUnbox = ViewDataBinding.safeUnbox(fValueOf2);
            fSafeUnbox2 = ViewDataBinding.safeUnbox(fValueOf);
            iSafeUnbox = ViewDataBinding.safeUnbox(numValueOf3);
            fSafeUnbox3 = ViewDataBinding.safeUnbox(fJ);
        } else {
            j11 = 4;
            fSafeUnbox = 0.0f;
            fSafeUnbox2 = 0.0f;
            fSafeUnbox3 = 0.0f;
            iG = 0;
            zB = false;
            iE = 0;
            iM = 0;
            iSafeUnbox = 0;
            iF = 0;
        }
        if ((j10 & j11) == 0 || appsPickerViewModel == null) {
            numValueOf = null;
        } else {
            MutableStateFlow state = HoneySharedDataKt.getState(appsPickerViewModel.f6766i, "IsNewDex");
            if (state != null && ((Boolean) state.getValue()).booleanValue()) {
                wa.d dVar9 = appsPickerViewModel.f6769l;
                if (dVar9 == null || (cVar4 = dVar9.f24972c) == null) {
                    numValueOf = null;
                } else {
                    numValueOf = Integer.valueOf(cVar4.h());
                }
            } else {
                wa.d dVar10 = appsPickerViewModel.f6769l;
                if (dVar10 == null || (cVar2 = dVar10.f24972c) == null) {
                    numValueOf = null;
                } else {
                    int iB = cVar2.b();
                    wa.d dVar11 = appsPickerViewModel.f6769l;
                    if (dVar11 == null || (cVar3 = dVar11.f24972c) == null) {
                        numValueOf = null;
                    } else {
                        numValueOf = Integer.valueOf(cVar3.h() - iB);
                    }
                }
            }
        }
        if ((8 & j10) != 0 && appsPickerViewModel != null) {
            MutableStateFlow state2 = HoneySharedDataKt.getState(appsPickerViewModel.f6766i, "IsNewDex");
            if (state2 != null && ((Boolean) state2.getValue()).booleanValue()) {
                wa.d dVar12 = appsPickerViewModel.f6769l;
                if (dVar12 == null || (cVar = dVar12.f24972c) == null) {
                    iSafeUnbox2 = 0;
                } else {
                    numValueOf2 = Integer.valueOf(cVar.b());
                    iSafeUnbox2 = 0;
                }
            } else {
                iSafeUnbox2 = 0;
                numValueOf2 = 0;
            }
            j12 = j10 & 3;
            if (j12 != 0) {
                if (zB) {
                    numValueOf = numValueOf2;
                }
                iSafeUnbox2 = ViewDataBinding.safeUnbox(numValueOf);
            }
            if (j12 != 0) {
                BindingAdapters.setLayoutMarginTop(this.f24384e, iF);
                ViewBindingAdapter.setPaddingBottom(this.f24386i, iG);
                ViewBindingAdapter.setPaddingTop(this.f24386i, iSafeUnbox2);
                tm.a.r0(this.f24387j, fSafeUnbox);
                Button button = this.f24388k;
                k.m(button, "view");
                ViewGroup.LayoutParams layoutParams = button.getLayoutParams();
                layoutParams.height = iSafeUnbox;
                button.setLayoutParams(layoutParams);
                BindingAdapters.setLayoutMarginHorizontal(this.f24388k, iE);
                tm.a.r0(this.f24395r, fSafeUnbox2);
                tm.a.r0(this.f24390m, fSafeUnbox3);
                BindingAdapters.setLayoutMarginRight(this.f24392o, iM);
            }
        }
        iSafeUnbox2 = 0;
        numValueOf2 = null;
        j12 = j10 & 3;
        if (j12 != 0) {
            if (zB) {
                numValueOf = numValueOf2;
            }
            iSafeUnbox2 = ViewDataBinding.safeUnbox(numValueOf);
        }
        if (j12 != 0) {
            BindingAdapters.setLayoutMarginTop(this.f24384e, iF);
            ViewBindingAdapter.setPaddingBottom(this.f24386i, iG);
            ViewBindingAdapter.setPaddingTop(this.f24386i, iSafeUnbox2);
            tm.a.r0(this.f24387j, fSafeUnbox);
            Button button2 = this.f24388k;
            k.m(button2, "view");
            ViewGroup.LayoutParams layoutParams2 = button2.getLayoutParams();
            layoutParams2.height = iSafeUnbox;
            button2.setLayoutParams(layoutParams2);
            BindingAdapters.setLayoutMarginHorizontal(this.f24388k, iE);
            tm.a.r0(this.f24395r, fSafeUnbox2);
            tm.a.r0(this.f24390m, fSafeUnbox3);
            BindingAdapters.setLayoutMarginRight(this.f24392o, iM);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f24396s != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f24396s = 2L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        return false;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (3 != i6) {
            return false;
        }
        c((AppsPickerViewModel) obj);
        return true;
    }
}
