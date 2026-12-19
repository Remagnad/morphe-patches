package ef;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.appcompat.widget.AppCompatImageButton;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.TextViewBindingAdapter;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.honeypots.widgetlist.presentation.VoiceSearchIcon;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class j0 extends i0 {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final LinearLayout f9778l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public f.f f9779m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final d9.j0 f9780n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f9781o;

    /* JADX WARN: Illegal instructions before constructor call */
    public j0(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 5, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (FrameLayout) objArrMapBindings[0], (AppCompatImageButton) objArrMapBindings[4], (EditText) objArrMapBindings[2], (VoiceSearchIcon) objArrMapBindings[3]);
        this.f9780n = new d9.j0(this, 1);
        this.f9781o = -1L;
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[1];
        this.f9778l = linearLayout;
        linearLayout.setTag(null);
        this.f9772e.setTag(null);
        this.f9773h.setTag(null);
        this.f9774i.setTag(null);
        this.f9775j.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ef.i0
    public final void c(WidgetListViewModel widgetListViewModel) {
        this.f9776k = widgetListViewModel;
        synchronized (this) {
            this.f9781o |= 2;
        }
        notifyPropertyChanged(41);
        super.requestRebind();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int i10;
        int i11;
        int i12;
        String str;
        f.f fVar;
        int i13;
        f.f fVar2;
        long j11;
        long j12;
        ff.d dVar;
        synchronized (this) {
            j10 = this.f9781o;
            this.f9781o = 0L;
        }
        WidgetListViewModel widgetListViewModel = this.f9776k;
        long j13 = j10 & 7;
        int i14 = 0;
        if (j13 != 0) {
            if ((j10 & 6) != 0) {
                if (widgetListViewModel != null) {
                    fVar2 = this.f9779m;
                    if (fVar2 == null) {
                        fVar2 = new f.f();
                        this.f9779m = fVar2;
                    }
                    fVar2.f9961h = widgetListViewModel;
                    dVar = widgetListViewModel.F;
                } else {
                    fVar2 = null;
                    dVar = null;
                }
                ff.a aVar = dVar != null ? dVar.f11223i : null;
                if (aVar != null) {
                    i13 = aVar.A;
                    i10 = aVar.C;
                    i12 = aVar.B;
                } else {
                    i10 = 0;
                    i12 = 0;
                    i13 = 0;
                }
            } else {
                i10 = 0;
                i12 = 0;
                i13 = 0;
                fVar2 = null;
            }
            MutableLiveData mutableLiveData = widgetListViewModel != null ? widgetListViewModel.f7443y : null;
            updateLiveDataRegistration(0, mutableLiveData);
            str = mutableLiveData != null ? (String) mutableLiveData.getValue() : null;
            boolean zIsEmpty = str != null ? str.isEmpty() : false;
            if (j13 != 0) {
                if (zIsEmpty) {
                    j11 = j10 | 16;
                    j12 = 64;
                } else {
                    j11 = j10 | 8;
                    j12 = 32;
                }
                j10 = j11 | j12;
            }
            int i15 = zIsEmpty ? 0 : 8;
            i6 = zIsEmpty ? 8 : 0;
            i14 = i13;
            fVar = fVar2;
            i11 = i15;
        } else {
            i6 = 0;
            i10 = 0;
            i11 = 0;
            i12 = 0;
            str = null;
            fVar = null;
        }
        if ((6 & j10) != 0) {
            BindingAdapters.setLayoutMarginHorizontal(this.f9778l, i14);
            ViewBindingAdapter.setPaddingStart(this.f9778l, i12);
            ViewBindingAdapter.setPaddingEnd(this.f9778l, i10);
            this.f9773h.setOnClickListener(fVar);
        }
        if ((7 & j10) != 0) {
            this.f9773h.setVisibility(i6);
            TextViewBindingAdapter.setText(this.f9774i, str);
            this.f9775j.setVisibility(i11);
        }
        if ((j10 & 4) != 0) {
            TextViewBindingAdapter.setTextWatcher(this.f9774i, null, null, null, this.f9780n);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9781o != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9781o = 4L;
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
            this.f9781o |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (41 != i6) {
            return false;
        }
        c((WidgetListViewModel) obj);
        return true;
    }
}
