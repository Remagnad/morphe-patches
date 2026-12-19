package bd;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import androidx.viewpager2.widget.ViewPager2;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetEditContainer;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetEditTabLayout;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import com.sec.android.app.launcher.R;
import fd.m;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends e implements ed.a {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f3767n;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ed.b f3768l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f3769m;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(4);
        f3767n = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"stacked_widget_auto_rotation_container"}, new int[]{3}, new int[]{R.layout.stacked_widget_auto_rotation_container});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public f(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 4, f3767n, (SparseIntArray) null);
        super(dataBindingComponent, view, (StackedWidgetEditContainer) objArrMapBindings[0], (a) objArrMapBindings[3], (StackedWidgetEditTabLayout) objArrMapBindings[2], (ViewPager2) objArrMapBindings[1]);
        this.f3769m = -1L;
        this.f3762e.setTag(null);
        setContainedBinding(this.f3763h);
        this.f3764i.setTag(null);
        this.f3765j.setTag(null);
        setRootTag(view);
        this.f3768l = new ed.b(this);
        invalidateAll();
    }

    @Override // bd.e
    public final void c(StackedWidgetViewModel stackedWidgetViewModel) {
        this.f3766k = stackedWidgetViewModel;
        synchronized (this) {
            this.f3769m |= 32;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:44:0x0093  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int i10;
        int i11;
        float fSafeUnbox;
        float fSafeUnbox2;
        float f10;
        float fSafeUnbox3;
        int i12;
        synchronized (this) {
            j10 = this.f3769m;
            this.f3769m = 0L;
        }
        StackedWidgetViewModel stackedWidgetViewModel = this.f3766k;
        int i13 = 0;
        if ((126 & j10) != 0) {
            if ((j10 & 98) != 0) {
                MutableLiveData mutableLiveData = stackedWidgetViewModel != null ? stackedWidgetViewModel.P : null;
                updateLiveDataRegistration(1, mutableLiveData);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 100) != 0) {
                MutableLiveData mutableLiveData2 = stackedWidgetViewModel != null ? stackedWidgetViewModel.F : null;
                updateLiveDataRegistration(2, mutableLiveData2);
                fSafeUnbox3 = ViewDataBinding.safeUnbox(mutableLiveData2 != null ? (Float) mutableLiveData2.getValue() : null);
            } else {
                fSafeUnbox3 = 0.0f;
            }
            if ((j10 & 104) == 0) {
                i10 = 0;
                i11 = 0;
                i12 = 0;
            } else {
                MutableLiveData mutableLiveData3 = stackedWidgetViewModel != null ? stackedWidgetViewModel.f7149v : null;
                updateLiveDataRegistration(3, mutableLiveData3);
                cd.c cVar = mutableLiveData3 != null ? (cd.c) mutableLiveData3.getValue() : null;
                cd.d dVar = cVar != null ? cVar.f4520b : null;
                if (dVar != null) {
                    i12 = dVar.f4524g;
                    int i14 = dVar.f4525h;
                    i11 = dVar.f4528k;
                    i10 = dVar.f4523f;
                    i13 = i14;
                } else {
                    i10 = 0;
                    i11 = 0;
                    i12 = 0;
                }
            }
            if ((j10 & 112) != 0) {
                MutableLiveData mutableLiveData4 = stackedWidgetViewModel != null ? stackedWidgetViewModel.H : null;
                updateLiveDataRegistration(4, mutableLiveData4);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData4 != null ? (Float) mutableLiveData4.getValue() : null);
            } else {
                fSafeUnbox2 = 0.0f;
            }
            int i15 = i12;
            f10 = fSafeUnbox3;
            i6 = i15;
        } else {
            i6 = 0;
            i13 = 0;
            i10 = 0;
            i11 = 0;
            fSafeUnbox = 0.0f;
            fSafeUnbox2 = 0.0f;
            f10 = 0.0f;
        }
        if ((100 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f3762e.setAlpha(f10);
        }
        if ((64 & j10) != 0) {
            StackedWidgetEditContainer stackedWidgetEditContainer = this.f3762e;
            ed.b bVar = this.f3768l;
            gi.k.m(stackedWidgetEditContainer, "view");
            gi.k.m(bVar, "function");
            stackedWidgetEditContainer.setOnOutSideTouchListener(new m(bVar));
        }
        if ((112 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f3763h.getRoot().setAlpha(fSafeUnbox2);
        }
        if ((104 & j10) != 0) {
            BindingAdapters.setLayoutMarginEnd(this.f3763h.getRoot(), i10);
            BindingAdapters.setLayoutMarginStart(this.f3763h.getRoot(), i10);
            BindingAdapters.setLayoutMarginEnd(this.f3764i, i10);
            BindingAdapters.setLayoutMarginStart(this.f3764i, i10);
            BindingAdapters.setLayoutMarginTop(this.f3764i, i11);
            BindingAdapters.setLayoutHeight(this.f3765j, i13);
            BindingAdapters.setLayoutMarginEnd(this.f3765j, i10);
            BindingAdapters.setLayoutMarginStart(this.f3765j, i10);
            BindingAdapters.setLayoutMarginTop(this.f3765j, i6);
        }
        if ((96 & j10) != 0) {
            this.f3763h.c(stackedWidgetViewModel);
        }
        if ((j10 & 98) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f3764i.setAlpha(fSafeUnbox);
        }
        ViewDataBinding.executeBindingsOn(this.f3763h);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f3769m != 0) {
                return true;
            }
            return this.f3763h.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3769m = 64L;
        }
        this.f3763h.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f3769m |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f3769m |= 2;
            }
            return true;
        }
        if (i6 == 2) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f3769m |= 4;
            }
            return true;
        }
        if (i6 == 3) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f3769m |= 8;
            }
            return true;
        }
        if (i6 != 4) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f3769m |= 16;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f3763h.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((StackedWidgetViewModel) obj);
        return true;
    }
}
