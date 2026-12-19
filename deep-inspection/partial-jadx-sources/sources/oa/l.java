package oa;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.sdk.source.entity.AddToHomeSharedEventData;
import com.honeyspace.ui.honeypots.appscreen.presentation.DragGuide;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import ra.k0;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends k implements qa.c, qa.b {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final SparseIntArray f18810n;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f.o f18811k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final f.o f18812l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f18813m;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f18810n = sparseIntArray;
        sparseIntArray.put(R.id.drag_guide_view_bg, 1);
        sparseIntArray.put(R.id.drag_guide_view_drop, 2);
        sparseIntArray.put(R.id.drag_guide_view_divider, 3);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public l(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 4, (ViewDataBinding.IncludedLayouts) null, f18810n);
        DragGuide dragGuide = (DragGuide) objArrMapBindings[0];
        super(dataBindingComponent, view, dragGuide);
        this.f18813m = -1L;
        this.f18807e.setTag(null);
        setRootTag(view);
        this.f18811k = new f.o(1, this);
        this.f18812l = new f.o(2, this);
        invalidateAll();
    }

    @Override // qa.b
    public final void a(int i6) {
        pa.a aVar = this.f18809i;
        AppscreenViewModel appscreenViewModel = this.f18808h;
        if (appscreenViewModel != null) {
            appscreenViewModel.d(aVar, i6);
        }
    }

    @Override // qa.c
    public final void b(AddToHomeSharedEventData addToHomeSharedEventData) {
        AppscreenViewModel appscreenViewModel = this.f18808h;
        if (appscreenViewModel != null) {
            appscreenViewModel.getClass();
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appscreenViewModel), null, null, new ta.e(appscreenViewModel, addToHomeSharedEventData, null), 3, null);
        }
    }

    @Override // oa.k
    public final void c(pa.a aVar) {
        this.f18809i = aVar;
        synchronized (this) {
            this.f18813m |= 2;
        }
        notifyPropertyChanged(27);
        super.requestRebind();
    }

    @Override // oa.k
    public final void d(AppscreenViewModel appscreenViewModel) {
        this.f18808h = appscreenViewModel;
        synchronized (this) {
            this.f18813m |= 4;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        boolean zSafeUnbox;
        float fSafeUnbox;
        pa.d dVar;
        synchronized (this) {
            j10 = this.f18813m;
            this.f18813m = 0L;
        }
        AppscreenViewModel appscreenViewModel = this.f18808h;
        long j11 = j10 & 13;
        if (j11 != 0) {
            zSafeUnbox = ViewDataBinding.safeUnbox((appscreenViewModel == null || (dVar = appscreenViewModel.J) == null) ? null : Boolean.valueOf(dVar.f19932e));
            if (j11 != 0) {
                j10 = zSafeUnbox ? j10 | 32 : j10 | 16;
            }
        } else {
            zSafeUnbox = false;
        }
        float f10 = 0.0f;
        if ((j10 & 16) != 0) {
            MutableLiveData mutableLiveData = appscreenViewModel != null ? appscreenViewModel.f6740x : null;
            updateLiveDataRegistration(0, mutableLiveData);
            fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
        } else {
            fSafeUnbox = 0.0f;
        }
        long j12 = 13 & j10;
        if (j12 != 0 && !zSafeUnbox) {
            f10 = fSafeUnbox;
        }
        if (j12 != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f18807e.setAlpha(f10);
        }
        if ((j10 & 8) != 0) {
            DragGuide dragGuide = this.f18807e;
            f.o oVar = this.f18811k;
            f.o oVar2 = this.f18812l;
            gi.k.m(dragGuide, "view");
            gi.k.m(oVar, "onDrop");
            gi.k.m(oVar2, "onDragHold");
            dragGuide.setDragGuideDragListener(new k0(oVar, oVar2));
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f18813m != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f18813m = 8L;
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
            this.f18813m |= 1;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (27 == i6) {
            c((pa.a) obj);
        } else {
            if (67 != i6) {
                return false;
            }
            d((AppscreenViewModel) obj);
        }
        return true;
    }
}
