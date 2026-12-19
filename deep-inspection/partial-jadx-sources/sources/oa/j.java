package oa;

import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends i {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final SparseIntArray f18804m;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f18805l;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f18804m = sparseIntArray;
        sparseIntArray.put(R.id.clean_up_cancel_button, 1);
        sparseIntArray.put(R.id.clean_up_apply_button, 2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public j(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, f18804m);
        super(dataBindingComponent, view, (TextView) objArrMapBindings[2], (LinearLayout) objArrMapBindings[0], (TextView) objArrMapBindings[1]);
        this.f18805l = -1L;
        this.f18801h.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // oa.i
    public final void c(AppscreenViewModel appscreenViewModel) {
        this.f18803j = appscreenViewModel;
        synchronized (this) {
            this.f18805l |= 2;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:32:0x0060  */
    /* JADX WARN: Code duplicated, block: B:34:0x0072  */
    /* JADX WARN: Code duplicated, block: B:35:0x007a  */
    /* JADX WARN: Code duplicated, block: B:37:0x0082 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float fSafeUnbox;
        int i6;
        LinearLayout linearLayout;
        ViewGroup.LayoutParams layoutParams;
        synchronized (this) {
            j10 = this.f18805l;
            this.f18805l = 0L;
        }
        AppscreenViewModel appscreenViewModel = this.f18803j;
        long j11 = 7 & j10;
        int iB = 0;
        if (j11 != 0) {
            MutableLiveData mutableLiveData = appscreenViewModel != null ? appscreenViewModel.F : null;
            updateLiveDataRegistration(0, mutableLiveData);
            fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
            if ((j10 & 6) != 0) {
                pa.d dVar = appscreenViewModel != null ? appscreenViewModel.J : null;
                pa.c cVar = dVar != null ? dVar.f19933f : null;
                if (cVar != null) {
                    int iA = cVar.a();
                    iB = cVar.b();
                    i6 = iA;
                }
            }
            if (j11 != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f18801h.setAlpha(fSafeUnbox);
            }
            if ((j10 & 6) != 0) {
                zl.b.U(this.f18801h, iB);
                linearLayout = this.f18801h;
                gi.k.m(linearLayout, "view");
                layoutParams = linearLayout.getLayoutParams();
                if (layoutParams != null) {
                    throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
                }
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                marginLayoutParams.height = i6;
                linearLayout.setLayoutParams(marginLayoutParams);
            }
        }
        fSafeUnbox = 0.0f;
        i6 = 0;
        if (j11 != 0) {
            this.f18801h.setAlpha(fSafeUnbox);
        }
        if ((j10 & 6) != 0) {
            zl.b.U(this.f18801h, iB);
            linearLayout = this.f18801h;
            gi.k.m(linearLayout, "view");
            layoutParams = linearLayout.getLayoutParams();
            if (layoutParams != null) {
                throw new NullPointerException("null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
            }
            ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams) layoutParams;
            marginLayoutParams2.height = i6;
            linearLayout.setLayoutParams(marginLayoutParams2);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f18805l != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f18805l = 4L;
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
            this.f18805l |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((AppscreenViewModel) obj);
        return true;
    }
}
