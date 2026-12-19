package bb;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderDragOutGuide;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends e {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f3687i;

    public f(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (OpenFolderDragOutGuide) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f3687i = -1L;
        this.f3685e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float fSafeUnbox;
        int i6;
        int i10;
        int iH;
        int iF;
        synchronized (this) {
            j10 = this.f3687i;
            this.f3687i = 0L;
        }
        i0 i0Var = this.f3686h;
        long j11 = 13 & j10;
        int i11 = 0;
        if (j11 != 0) {
            if ((j10 & 12) != 0) {
                cb.h hVar = i0Var != null ? i0Var.H : null;
                cb.i iVar = hVar != null ? hVar.f4426t : null;
                if (iVar != null) {
                    iH = iVar.h();
                    iF = iVar.f();
                    i10 = iVar.f4429c;
                } else {
                    i10 = 0;
                    iH = 0;
                    iF = 0;
                }
                i6 = (i10 - iH) - iF;
            } else {
                i6 = 0;
            }
            MutableLiveData mutableLiveData = i0Var != null ? i0Var.f13097x : null;
            updateLiveDataRegistration(0, mutableLiveData);
            fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
            i11 = i6;
        } else {
            fSafeUnbox = 0.0f;
        }
        if (j11 != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f3685e.setAlpha(fSafeUnbox);
        }
        if ((j10 & 12) != 0) {
            zl.b.R(i11, this.f3685e);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f3687i != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3687i = 8L;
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
            this.f3687i |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (22 == i6) {
        } else {
            if (67 != i6) {
                return false;
            }
            this.f3686h = (i0) obj;
            synchronized (this) {
                this.f3687i |= 4;
            }
            notifyPropertyChanged(67);
            super.requestRebind();
        }
        return true;
    }
}
