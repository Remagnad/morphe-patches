package nd;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.honeypots.suggestedapps.viewmodel.SuggestedAppsViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final SparseIntArray f18171k;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f18172j;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f18171k = sparseIntArray;
        sparseIntArray.put(R.id.suggestedAppsCellLayout, 1);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 2, (ViewDataBinding.IncludedLayouts) null, f18171k);
        super(dataBindingComponent, view, (CellLayout) objArrMapBindings[1], (LinearLayout) objArrMapBindings[0]);
        this.f18172j = -1L;
        this.f18169h.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // nd.a
    public final void c(SuggestedAppsViewModel suggestedAppsViewModel) {
        this.f18170i = suggestedAppsViewModel;
        synchronized (this) {
            this.f18172j |= 2;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float fSafeUnbox;
        synchronized (this) {
            j10 = this.f18172j;
            this.f18172j = 0L;
        }
        SuggestedAppsViewModel suggestedAppsViewModel = this.f18170i;
        long j11 = j10 & 7;
        if (j11 != 0) {
            MutableLiveData mutableLiveData = suggestedAppsViewModel != null ? suggestedAppsViewModel.f7169v : null;
            updateLiveDataRegistration(0, mutableLiveData);
            fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
        } else {
            fSafeUnbox = 0.0f;
        }
        if (j11 == 0 || ViewDataBinding.getBuildSdkInt() < 11) {
            return;
        }
        this.f18169h.setAlpha(fSafeUnbox);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f18172j != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f18172j = 4L;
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
            this.f18172j |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((SuggestedAppsViewModel) obj);
        return true;
    }
}
