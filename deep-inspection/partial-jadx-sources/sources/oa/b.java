package oa;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.LifecycleOwner;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a implements qa.a {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f18767p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final SparseIntArray f18768q;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final com.google.android.material.datepicker.s f18769n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f18770o;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(5);
        f18767p = includedLayouts;
        includedLayouts.setIncludes(2, new String[]{"more_icon_button"}, new int[]{3}, new int[]{R.layout.more_icon_button});
        SparseIntArray sparseIntArray = new SparseIntArray();
        f18768q = sparseIntArray;
        sparseIntArray.put(R.id.app_search_edit_text, 4);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 5, f18767p, f18768q);
        super(dataBindingComponent, view, (LinearLayout) objArrMapBindings[1], (LinearLayout) objArrMapBindings[2], (FrameLayout) objArrMapBindings[0], (q) objArrMapBindings[3]);
        this.f18770o = -1L;
        this.f18761e.setTag(null);
        this.f18762h.setTag(null);
        this.f18763i.setTag(null);
        setContainedBinding(this.f18764j);
        setRootTag(view);
        this.f18769n = new com.google.android.material.datepicker.s(1, 1, this);
        invalidateAll();
    }

    @Override // qa.a
    public final void _internalCallbackOnClick(int i6, View view) {
        ra.b bVar = this.f18766l;
        if (bVar != null) {
            um.a aVar = bVar.f21452b;
            if (aVar != null) {
            }
        }
    }

    @Override // oa.a
    public final void c(ra.b bVar) {
        this.f18766l = bVar;
        synchronized (this) {
            this.f18770o |= 2;
        }
        notifyPropertyChanged(5);
        super.requestRebind();
    }

    @Override // oa.a
    public final void d(AppscreenViewModel appscreenViewModel) {
        this.f18765k = appscreenViewModel;
        synchronized (this) {
            this.f18770o |= 4;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:15:0x002a  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int iH;
        synchronized (this) {
            j10 = this.f18770o;
            this.f18770o = 0L;
        }
        ra.b bVar = this.f18766l;
        AppscreenViewModel appscreenViewModel = this.f18765k;
        long j11 = 10 & j10;
        long j12 = 12 & j10;
        if (j12 != 0) {
            pa.d dVar = appscreenViewModel != null ? appscreenViewModel.J : null;
            pa.c cVar = dVar != null ? dVar.f19933f : null;
            if (cVar != null) {
                iH = cVar.h();
            } else {
                iH = 0;
            }
        } else {
            iH = 0;
        }
        if ((j10 & 8) != 0) {
            this.f18761e.setOnClickListener(this.f18769n);
        }
        if (j12 != 0) {
            FrameLayout frameLayout = this.f18763i;
            gi.k.m(frameLayout, "view");
            frameLayout.setPadding(iH, frameLayout.getPaddingTop(), iH, frameLayout.getPaddingBottom());
        }
        if (j11 != 0) {
            this.f18764j.c(bVar);
        }
        ViewDataBinding.executeBindingsOn(this.f18764j);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f18770o != 0) {
                return true;
            }
            return this.f18764j.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f18770o = 8L;
        }
        this.f18764j.invalidateAll();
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
            this.f18770o |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f18764j.setLifecycleOwner(lifecycleOwner);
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
