package bb;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderDragOutGuide;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f3684i;

    public d(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (OpenFolderDragOutGuide) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f3684i = -1L;
        this.f3682e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0034  */
    /* JADX WARN: Code duplicated, block: B:27:0x004e  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int iH;
        String str;
        synchronized (this) {
            j10 = this.f3684i;
            this.f3684i = 0L;
        }
        i0 i0Var = this.f3683h;
        String str2 = null;
        float fSafeUnbox = 0.0f;
        if ((27 & j10) != 0) {
            if ((j10 & 25) == 0) {
                str = null;
            } else {
                MutableLiveData mutableLiveData = i0Var != null ? i0Var.K : null;
                updateLiveDataRegistration(0, mutableLiveData);
                if (mutableLiveData != null) {
                    str = (String) mutableLiveData.getValue();
                } else {
                    str = null;
                }
            }
            if ((j10 & 24) == 0) {
                iH = 0;
            } else {
                cb.h hVar = i0Var != null ? i0Var.H : null;
                cb.i iVar = hVar != null ? hVar.f4426t : null;
                if (iVar != null) {
                    iH = iVar.h();
                } else {
                    iH = 0;
                }
            }
            if ((j10 & 26) != 0) {
                MutableLiveData mutableLiveData2 = i0Var != null ? i0Var.f13097x : null;
                updateLiveDataRegistration(1, mutableLiveData2);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData2 != null ? (Float) mutableLiveData2.getValue() : null);
            }
            str2 = str;
        } else {
            iH = 0;
        }
        if ((26 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f3682e.setAlpha(fSafeUnbox);
        }
        if ((25 & j10) != 0) {
            TextViewBindingAdapter.setText(this.f3682e, str2);
        }
        if ((j10 & 24) != 0) {
            zl.b.R(iH, this.f3682e);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f3684i != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3684i = 16L;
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
                this.f3684i |= 1;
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
            this.f3684i |= 2;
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
            this.f3683h = (i0) obj;
            synchronized (this) {
                this.f3684i |= 8;
            }
            notifyPropertyChanged(67);
            super.requestRebind();
        }
        return true;
    }
}
