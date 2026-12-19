package bd;

import android.content.Context;
import android.graphics.Point;
import android.util.Size;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import com.google.android.material.datepicker.s;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends i implements ed.c {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final s f3782m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f3783n;

    /* JADX WARN: Illegal instructions before constructor call */
    public j(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 3, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null);
        super(dataBindingComponent, view, (ImageView) objArrMapBindings[2], (ImageView) objArrMapBindings[1], (FrameLayout) objArrMapBindings[0]);
        this.f3783n = -1L;
        this.f3777e.setTag(null);
        this.f3778h.setTag(null);
        this.f3779i.setTag(null);
        setRootTag(view);
        this.f3782m = new s(1, 4, this);
        invalidateAll();
    }

    @Override // ed.c
    public final void _internalCallbackOnClick(int i6, View view) {
        StackedWidgetViewModel stackedWidgetViewModel = this.f3780j;
        Integer num = this.f3781k;
        if (stackedWidgetViewModel != null) {
            stackedWidgetViewModel.h(num.intValue(), true);
        }
    }

    @Override // bd.i
    public final void c(Integer num) {
        this.f3781k = num;
        synchronized (this) {
            this.f3783n |= 16;
        }
        notifyPropertyChanged(4);
        super.requestRebind();
    }

    @Override // bd.i
    public final void d(StackedWidgetViewModel stackedWidgetViewModel) {
        this.f3780j = stackedWidgetViewModel;
        synchronized (this) {
            this.f3783n |= 8;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:76:0x014b  */
    /* JADX WARN: Code duplicated, block: B:84:0x0177  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int height;
        int i6;
        int width;
        float fSafeUnbox;
        float fSafeUnbox2;
        int i10;
        float fSafeUnbox3;
        Point point;
        Size sizeN;
        Integer numValueOf;
        synchronized (this) {
            j10 = this.f3783n;
            this.f3783n = 0L;
        }
        StackedWidgetViewModel stackedWidgetViewModel = this.f3780j;
        int i11 = 0;
        if ((47 & j10) != 0) {
            if ((j10 & 40) != 0) {
                if (stackedWidgetViewModel != null) {
                    point = new Point(0, 0);
                    Context context = stackedWidgetViewModel.f7126e;
                    int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.stacked_widget_delete_button_end_margin);
                    int dimensionPixelSize2 = context.getResources().getDimensionPixelSize(R.dimen.stacked_widget_delete_button_bottom_margin);
                    Integer num = (Integer) stackedWidgetViewModel.Q.getValue();
                    Integer numValueOf2 = num != null ? Integer.valueOf(((int) (num.intValue() * stackedWidgetViewModel.q())) - stackedWidgetViewModel.l()) : null;
                    Integer num2 = (Integer) stackedWidgetViewModel.S.getValue();
                    if (num2 != null) {
                        numValueOf = Integer.valueOf(((int) (stackedWidgetViewModel.q() * num2.intValue())) - stackedWidgetViewModel.m());
                    } else {
                        numValueOf = null;
                    }
                    point.x = numValueOf2 != null ? (numValueOf2.intValue() / 2) - dimensionPixelSize : 0;
                    point.y = numValueOf != null ? (numValueOf.intValue() / 2) - dimensionPixelSize2 : 0;
                    sizeN = stackedWidgetViewModel.n();
                } else {
                    point = null;
                    sizeN = null;
                }
                if (point != null) {
                    i6 = point.y;
                    i10 = point.x;
                } else {
                    i10 = 0;
                    i6 = 0;
                }
                if (sizeN != null) {
                    width = sizeN.getWidth();
                    height = sizeN.getHeight();
                } else {
                    height = 0;
                    width = 0;
                }
            } else {
                i10 = 0;
                height = 0;
                i6 = 0;
                width = 0;
            }
            if ((j10 & 41) != 0) {
                MutableLiveData mutableLiveData = stackedWidgetViewModel != null ? stackedWidgetViewModel.J : null;
                updateLiveDataRegistration(0, mutableLiveData);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 42) != 0) {
                MutableLiveData mutableLiveData2 = stackedWidgetViewModel != null ? stackedWidgetViewModel.L : null;
                updateLiveDataRegistration(1, mutableLiveData2);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData2 != null ? (Float) mutableLiveData2.getValue() : null);
            } else {
                fSafeUnbox2 = 0.0f;
            }
            if ((j10 & 44) != 0) {
                MutableLiveData mutableLiveData3 = stackedWidgetViewModel != null ? stackedWidgetViewModel.N : null;
                updateLiveDataRegistration(2, mutableLiveData3);
                fSafeUnbox3 = ViewDataBinding.safeUnbox(mutableLiveData3 != null ? (Float) mutableLiveData3.getValue() : null);
            } else {
                i11 = i10;
            }
            if ((j10 & 44) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f3777e.setAlpha(fSafeUnbox3);
            }
            if ((j10 & 40) != 0) {
                BindingAdapters.setLayoutHeight(this.f3777e, height);
                BindingAdapters.setLayoutWidth(this.f3777e, width);
                BindingAdapters.setLayoutMarginBottom(this.f3778h, i6);
                BindingAdapters.setLayoutMarginEnd(this.f3778h, i10);
            }
            if ((j10 & 41) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f3778h.setAlpha(fSafeUnbox);
            }
            if ((32 & j10) != 0) {
                this.f3778h.setOnClickListener(this.f3782m);
            }
            if ((j10 & 42) != 0 || ViewDataBinding.getBuildSdkInt() < 11) {
            }
            this.f3778h.setScaleX(fSafeUnbox2);
            this.f3778h.setScaleY(fSafeUnbox2);
            return;
        }
        height = 0;
        i6 = 0;
        width = 0;
        fSafeUnbox = 0.0f;
        fSafeUnbox2 = 0.0f;
        i10 = i11;
        fSafeUnbox3 = 0.0f;
        if ((j10 & 44) != 0) {
            this.f3777e.setAlpha(fSafeUnbox3);
        }
        if ((j10 & 40) != 0) {
            BindingAdapters.setLayoutHeight(this.f3777e, height);
            BindingAdapters.setLayoutWidth(this.f3777e, width);
            BindingAdapters.setLayoutMarginBottom(this.f3778h, i6);
            BindingAdapters.setLayoutMarginEnd(this.f3778h, i10);
        }
        if ((j10 & 41) != 0) {
            this.f3778h.setAlpha(fSafeUnbox);
        }
        if ((32 & j10) != 0) {
            this.f3778h.setOnClickListener(this.f3782m);
        }
        if ((j10 & 42) != 0) {
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f3783n != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f3783n = 32L;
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
                this.f3783n |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f3783n |= 2;
            }
            return true;
        }
        if (i6 != 2) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f3783n |= 4;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 == i6) {
            d((StackedWidgetViewModel) obj);
        } else {
            if (4 != i6) {
                return false;
            }
            c((Integer) obj);
        }
        return true;
    }
}
