package oa;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.TextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.sdk.source.entity.AddToHomeSharedEventData;
import com.honeyspace.ui.honeypots.appscreen.presentation.DragGuide;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import ra.k0;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends m implements qa.c, qa.b {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final SparseIntArray f18819o;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final f.o f18820l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final f.o f18821m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f18822n;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f18819o = sparseIntArray;
        sparseIntArray.put(R.id.drag_guide_bg, 2);
        sparseIntArray.put(R.id.drag_guide_drop, 3);
        sparseIntArray.put(R.id.drag_guide_divider, 4);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public n(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 5, (ViewDataBinding.IncludedLayouts) null, f18819o);
        super(dataBindingComponent, view, (TextView) objArrMapBindings[1], (DragGuide) objArrMapBindings[0]);
        this.f18822n = -1L;
        this.f18815e.setTag(null);
        this.f18816h.setTag(null);
        setRootTag(view);
        this.f18820l = new f.o(1, this);
        this.f18821m = new f.o(2, this);
        invalidateAll();
    }

    @Override // qa.b
    public final void a(int i6) {
        pa.a aVar = this.f18818j;
        AppscreenViewModel appscreenViewModel = this.f18817i;
        if (appscreenViewModel != null) {
            appscreenViewModel.d(aVar, i6);
        }
    }

    @Override // qa.c
    public final void b(AddToHomeSharedEventData addToHomeSharedEventData) {
        AppscreenViewModel appscreenViewModel = this.f18817i;
        if (appscreenViewModel != null) {
            appscreenViewModel.getClass();
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appscreenViewModel), null, null, new ta.e(appscreenViewModel, addToHomeSharedEventData, null), 3, null);
        }
    }

    @Override // oa.m
    public final void c(pa.a aVar) {
        this.f18818j = aVar;
        synchronized (this) {
            this.f18822n |= 2;
        }
        notifyPropertyChanged(27);
        super.requestRebind();
    }

    @Override // oa.m
    public final void d(AppscreenViewModel appscreenViewModel) {
        this.f18817i = appscreenViewModel;
        synchronized (this) {
            this.f18822n |= 4;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float fSafeUnbox;
        int iD;
        int i6;
        boolean z2;
        pa.d dVar;
        synchronized (this) {
            j10 = this.f18822n;
            this.f18822n = 0L;
        }
        AppscreenViewModel appscreenViewModel = this.f18817i;
        int i10 = 0;
        if ((j10 & 13) != 0) {
            long j11 = j10 & 12;
            if (j11 != 0) {
                if (appscreenViewModel != null) {
                    dVar = appscreenViewModel.J;
                    z2 = appscreenViewModel.f6724e.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).getInt("appscreen_drag_guide_tip_count", 0) < 3;
                } else {
                    z2 = false;
                    dVar = null;
                }
                if (j11 != 0) {
                    j10 |= z2 ? 32L : 16L;
                }
                pa.c cVar = dVar != null ? dVar.f19933f : null;
                i6 = z2 ? 0 : 8;
                iD = cVar != null ? cVar.d() : 0;
            } else {
                iD = 0;
                i6 = 0;
            }
            MutableLiveData mutableLiveData = appscreenViewModel != null ? appscreenViewModel.f6740x : null;
            updateLiveDataRegistration(0, mutableLiveData);
            fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
            i10 = i6;
        } else {
            fSafeUnbox = 0.0f;
            iD = 0;
        }
        if ((12 & j10) != 0) {
            this.f18815e.setVisibility(i10);
            zl.b.U(this.f18815e, iD);
        }
        if ((13 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f18816h.setAlpha(fSafeUnbox);
        }
        if ((j10 & 8) != 0) {
            DragGuide dragGuide = this.f18816h;
            f.o oVar = this.f18820l;
            f.o oVar2 = this.f18821m;
            gi.k.m(dragGuide, "view");
            gi.k.m(oVar, "onDrop");
            gi.k.m(oVar2, "onDragHold");
            dragGuide.setDragGuideDragListener(new k0(oVar, oVar2));
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f18822n != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f18822n = 8L;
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
            this.f18822n |= 1;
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
