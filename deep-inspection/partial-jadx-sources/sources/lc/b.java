package lc;

import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.LifecycleOwner;
import androidx.recyclerview.widget.t;
import com.honeyspace.ui.honeypots.overlayapps.presentation.OverlayAppsContainer;
import com.honeyspace.ui.honeypots.overlayapps.presentation.OverlayAppsContainerView;
import com.honeyspace.ui.honeypots.overlayapps.viewmodel.OverlayAppsViewModel;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f16833p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final SparseIntArray f16834q;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f16835o;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(6);
        f16833p = includedLayouts;
        includedLayouts.setIncludes(1, new String[]{"overlay_apps_search_bar"}, new int[]{2}, new int[]{R.layout.overlay_apps_search_bar});
        SparseIntArray sparseIntArray = new SparseIntArray();
        f16834q = sparseIntArray;
        sparseIntArray.put(R.id.blur_view, 3);
        sparseIntArray.put(R.id.dim_view, 4);
        sparseIntArray.put(R.id.no_result_text_view, 5);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 6, f16833p, f16834q);
        super(dataBindingComponent, view, (View) objArrMapBindings[3], (OverlayAppsContainer) objArrMapBindings[0], (View) objArrMapBindings[4], (TextView) objArrMapBindings[5], (OverlayAppsContainerView) objArrMapBindings[1], (c) objArrMapBindings[2]);
        this.f16835o = -1L;
        this.f16827h.setTag(null);
        this.f16830k.setTag(null);
        setContainedBinding(this.f16831l);
        setRootTag(view);
        invalidateAll();
    }

    @Override // lc.a
    public final void c(OverlayAppsViewModel overlayAppsViewModel) {
        this.f16832m = overlayAppsViewModel;
        synchronized (this) {
            this.f16835o |= 2;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int i10;
        int i11;
        int i12;
        t tVar;
        boolean z2;
        synchronized (this) {
            j10 = this.f16835o;
            this.f16835o = 0L;
        }
        OverlayAppsViewModel overlayAppsViewModel = this.f16832m;
        long j11 = j10 & 6;
        Drawable drawable = null;
        int i13 = 0;
        if (j11 == 0) {
            i6 = 0;
            i10 = 0;
            i11 = 0;
            i12 = 0;
        } else {
            if (overlayAppsViewModel != null) {
                z2 = overlayAppsViewModel.f7059s;
                tVar = overlayAppsViewModel.f7058r;
            } else {
                tVar = null;
                z2 = false;
            }
            if (j11 != 0) {
                j10 |= z2 ? 16L : 8L;
            }
            Drawable drawableE = k9.c.E(this.f16830k.getContext(), z2 ? R.drawable.all_apps_container_bg_reduce_transparency : R.drawable.all_apps_container_bg);
            mc.b bVar = tVar != null ? (mc.b) tVar.f3452g : null;
            if (bVar != null) {
                mc.a aVar = (mc.a) bVar;
                int i14 = aVar.f17728d;
                i10 = aVar.f17727c;
                i11 = aVar.f17731g;
                i12 = aVar.f17729e;
                int i15 = aVar.f17726b;
                drawable = drawableE;
                i6 = i14;
                i13 = i15;
            } else {
                drawable = drawableE;
                i6 = 0;
                i10 = 0;
                i11 = 0;
                i12 = 0;
            }
        }
        if ((j10 & 6) != 0) {
            ViewBindingAdapter.setBackground(this.f16830k, drawable);
            OverlayAppsContainerView overlayAppsContainerView = this.f16830k;
            k.m(overlayAppsContainerView, "view");
            ViewGroup.LayoutParams layoutParams = overlayAppsContainerView.getLayoutParams();
            if (layoutParams == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            }
            FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
            layoutParams2.width = i13;
            overlayAppsContainerView.setLayoutParams(layoutParams2);
            OverlayAppsContainerView overlayAppsContainerView2 = this.f16830k;
            k.m(overlayAppsContainerView2, "view");
            ViewGroup.LayoutParams layoutParams3 = overlayAppsContainerView2.getLayoutParams();
            if (layoutParams3 == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            }
            FrameLayout.LayoutParams layoutParams4 = (FrameLayout.LayoutParams) layoutParams3;
            layoutParams4.height = i10;
            overlayAppsContainerView2.setLayoutParams(layoutParams4);
            OverlayAppsContainerView overlayAppsContainerView3 = this.f16830k;
            k.m(overlayAppsContainerView3, "view");
            ViewGroup.LayoutParams layoutParams5 = overlayAppsContainerView3.getLayoutParams();
            if (layoutParams5 == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            }
            FrameLayout.LayoutParams layoutParams6 = (FrameLayout.LayoutParams) layoutParams5;
            layoutParams6.topMargin = i6;
            overlayAppsContainerView3.setLayoutParams(layoutParams6);
            OverlayAppsContainerView overlayAppsContainerView4 = this.f16830k;
            k.m(overlayAppsContainerView4, "view");
            ViewGroup.LayoutParams layoutParams7 = overlayAppsContainerView4.getLayoutParams();
            if (layoutParams7 == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            }
            FrameLayout.LayoutParams layoutParams8 = (FrameLayout.LayoutParams) layoutParams7;
            layoutParams8.bottomMargin = i12;
            overlayAppsContainerView4.setLayoutParams(layoutParams8);
            ViewBindingAdapter.setPaddingTop(this.f16831l.getRoot(), i11);
            this.f16831l.c(overlayAppsViewModel);
        }
        ViewDataBinding.executeBindingsOn(this.f16831l);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f16835o != 0) {
                return true;
            }
            return this.f16831l.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f16835o = 4L;
        }
        this.f16831l.invalidateAll();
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
            this.f16835o |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f16831l.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((OverlayAppsViewModel) obj);
        return true;
    }
}
