package oa;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.LifecycleOwner;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f18779p;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f18780o;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(5);
        f18779p = includedLayouts;
        includedLayouts.setIncludes(1, new String[]{"more_icon_button_land"}, new int[]{3}, new int[]{R.layout.more_icon_button_land});
        includedLayouts.setIncludes(2, new String[]{"search_icon_button_land"}, new int[]{4}, new int[]{R.layout.search_icon_button_land});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public d(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 5, f18779p, (SparseIntArray) null);
        super(dataBindingComponent, view, (RelativeLayout) objArrMapBindings[0], (s) objArrMapBindings[3], (FrameLayout) objArrMapBindings[1], (w) objArrMapBindings[4], (FrameLayout) objArrMapBindings[2]);
        this.f18780o = -1L;
        this.f18772e.setTag(null);
        setContainedBinding(this.f18773h);
        this.f18774i.setTag(null);
        setContainedBinding(this.f18775j);
        this.f18776k.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // oa.c
    public final void c(ra.b bVar) {
        this.f18778m = bVar;
        synchronized (this) {
            this.f18780o |= 4;
        }
        notifyPropertyChanged(5);
        super.requestRebind();
    }

    @Override // oa.c
    public final void d(AppscreenViewModel appscreenViewModel) {
        this.f18777l = appscreenViewModel;
        synchronized (this) {
            this.f18780o |= 8;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int iE;
        int iG;
        synchronized (this) {
            j10 = this.f18780o;
            this.f18780o = 0L;
        }
        ra.b bVar = this.f18778m;
        AppscreenViewModel appscreenViewModel = this.f18777l;
        long j11 = 20 & j10;
        long j12 = j10 & 24;
        int i10 = 0;
        if (j12 != 0) {
            pa.d dVar = appscreenViewModel != null ? appscreenViewModel.J : null;
            pa.c cVar = dVar != null ? dVar.f19933f : null;
            if (cVar != null) {
                int iF = cVar.f();
                iE = cVar.e();
                iG = cVar.g();
                int i11 = cVar.i();
                i6 = iF;
                i10 = i11;
            } else {
                i6 = 0;
                iE = 0;
                iG = 0;
            }
            i10 += iG;
        } else {
            i6 = 0;
            iE = 0;
        }
        if (j12 != 0) {
            ViewBindingAdapter.setPaddingTop(this.f18772e, i10);
            ViewBindingAdapter.setPaddingEnd(this.f18772e, i6);
            zl.b.U(this.f18776k, iE);
        }
        if (j11 != 0) {
            this.f18773h.c(bVar);
            this.f18775j.c(bVar);
        }
        ViewDataBinding.executeBindingsOn(this.f18773h);
        ViewDataBinding.executeBindingsOn(this.f18775j);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f18780o != 0) {
                return true;
            }
            return this.f18773h.hasPendingBindings() || this.f18775j.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f18780o = 16L;
        }
        this.f18773h.invalidateAll();
        this.f18775j.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f18780o |= 1;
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
            this.f18780o |= 2;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f18773h.setLifecycleOwner(lifecycleOwner);
        this.f18775j.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (5 == i6) {
            c((ra.b) obj);
        } else {
            if (67 != i6) {
                return false;
            }
            d((AppscreenViewModel) obj);
        }
        return true;
    }
}
