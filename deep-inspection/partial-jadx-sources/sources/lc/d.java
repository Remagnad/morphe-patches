package lc;

import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.TextViewBindingAdapter;
import androidx.recyclerview.widget.t;
import com.google.android.material.datepicker.s;
import com.honeyspace.ui.honeypots.overlayapps.viewmodel.OverlayAppsViewModel;
import com.sec.android.app.launcher.R;
import gi.k;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c implements nc.b, nc.a {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final SparseIntArray f16841o;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final nc.c f16842l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final s f16843m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f16844n;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f16841o = sparseIntArray;
        sparseIntArray.put(R.id.app_search_edit_text_wrapper, 4);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public d(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 5, (ViewDataBinding.IncludedLayouts) null, f16841o);
        EditText editText = (EditText) objArrMapBindings[2];
        super(dataBindingComponent, view, editText, (LinearLayout) objArrMapBindings[0], (ImageButton) objArrMapBindings[3], (RelativeLayout) objArrMapBindings[1]);
        this.f16844n = -1L;
        this.f16836e.setTag(null);
        this.f16837h.setTag(null);
        this.f16838i.setTag(null);
        this.f16839j.setTag(null);
        setRootTag(view);
        this.f16842l = new nc.c(this);
        this.f16843m = new s(2, 3, this);
        invalidateAll();
    }

    @Override // lc.c
    public final void c(OverlayAppsViewModel overlayAppsViewModel) {
        this.f16840k = overlayAppsViewModel;
        synchronized (this) {
            this.f16844n |= 2;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0031  */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        synchronized (this) {
            j10 = this.f16844n;
            this.f16844n = 0L;
        }
        OverlayAppsViewModel overlayAppsViewModel = this.f16840k;
        long j11 = j10 & 7;
        int i10 = 0;
        if (j11 != 0) {
            if ((j10 & 6) == 0) {
                i6 = 0;
            } else {
                t tVar = overlayAppsViewModel != null ? overlayAppsViewModel.f7058r : null;
                mc.b bVar = tVar != null ? (mc.b) tVar.f3452g : null;
                if (bVar != null) {
                    i6 = ((mc.a) bVar).f17732h;
                } else {
                    i6 = 0;
                }
            }
            MutableStateFlow mutableStateFlow = overlayAppsViewModel != null ? overlayAppsViewModel.f7054n : null;
            ViewDataBindingKtx.updateStateFlowRegistration(this, 0, mutableStateFlow);
            String str = mutableStateFlow != null ? (String) mutableStateFlow.getValue() : null;
            boolean zIsEmpty = str != null ? str.isEmpty() : false;
            if (j11 != 0) {
                j10 |= zIsEmpty ? 16L : 8L;
            }
            if (zIsEmpty) {
                i10 = 8;
            }
        } else {
            i6 = 0;
        }
        if ((4 & j10) != 0) {
            TextViewBindingAdapter.setTextWatcher(this.f16836e, null, this.f16842l, null, null);
            this.f16838i.setOnClickListener(this.f16843m);
        }
        if ((j10 & 7) != 0) {
            this.f16838i.setVisibility(i10);
        }
        if ((j10 & 6) != 0) {
            RelativeLayout relativeLayout = this.f16839j;
            k.m(relativeLayout, "view");
            ViewGroup.LayoutParams layoutParams = relativeLayout.getLayoutParams();
            if (layoutParams == null) {
                throw new NullPointerException("null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
            }
            LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) layoutParams;
            layoutParams2.leftMargin = i6;
            layoutParams2.rightMargin = i6;
            relativeLayout.setLayoutParams(layoutParams2);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f16844n != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f16844n = 4L;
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
            this.f16844n |= 1;
        }
        return true;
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
