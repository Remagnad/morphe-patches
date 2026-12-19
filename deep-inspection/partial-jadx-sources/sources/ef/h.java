package ef;

import android.graphics.Insets;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.widgetlist.presentation.AddWidgetView;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends g {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f9763q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final SparseIntArray f9764r;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final FrameLayout f9765o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f9766p;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(8);
        f9763q = includedLayouts;
        includedLayouts.setIncludes(3, new String[]{"add_widget_header", "add_widget_scroll_expand"}, new int[]{5, 6}, new int[]{R.layout.add_widget_header, R.layout.add_widget_scroll_expand});
        SparseIntArray sparseIntArray = new SparseIntArray();
        f9764r = sparseIntArray;
        sparseIntArray.put(R.id.add_widget_dim, 7);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public h(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 8, f9763q, f9764r);
        AddWidgetView addWidgetView = (AddWidgetView) objArrMapBindings[0];
        CoordinatorLayout coordinatorLayout = (CoordinatorLayout) objArrMapBindings[2];
        super(dataBindingComponent, view, addWidgetView, coordinatorLayout, (LinearLayout) objArrMapBindings[3], (FrameLayout) objArrMapBindings[4], (c) objArrMapBindings[5], (e) objArrMapBindings[6]);
        this.f9766p = -1L;
        this.f9746e.setTag(null);
        this.f9747h.setTag(null);
        this.f9748i.setTag(null);
        this.f9749j.setTag(null);
        setContainedBinding(this.f9750k);
        setContainedBinding(this.f9751l);
        FrameLayout frameLayout = (FrameLayout) objArrMapBindings[1];
        this.f9765o = frameLayout;
        frameLayout.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ef.g
    public final void c(WidgetListViewModel widgetListViewModel) {
        this.f9752m = widgetListViewModel;
        synchronized (this) {
            this.f9766p |= 16;
        }
        notifyPropertyChanged(41);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:53:0x00c4  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float f10;
        float f11;
        float fSafeUnbox;
        int i6;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        ff.a aVar;
        int iIntValue;
        int i15;
        int i16;
        synchronized (this) {
            j10 = this.f9766p;
            this.f9766p = 0L;
        }
        WidgetListViewModel widgetListViewModel = this.f9752m;
        float fSafeUnbox2 = 0.0f;
        if ((83 & j10) != 0) {
            Insets insets = null;
            if ((j10 & 81) != 0) {
                MutableStateFlow mutableStateFlow = widgetListViewModel != null ? widgetListViewModel.E : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 0, mutableStateFlow);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Float) mutableStateFlow.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 82) != 0) {
                MutableLiveData mutableLiveData = widgetListViewModel != null ? widgetListViewModel.C : null;
                updateLiveDataRegistration(1, mutableLiveData);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
            }
            if ((j10 & 80) != 0) {
                ff.d dVar = widgetListViewModel != null ? widgetListViewModel.F : null;
                if (dVar != null) {
                    insets = dVar.f11219e;
                    iIntValue = ((Number) dVar.f11226l.getValue()).intValue();
                    aVar = dVar.f11223i;
                } else {
                    aVar = null;
                    iIntValue = 0;
                }
                if (insets != null) {
                    i16 = insets.top;
                    i11 = insets.left;
                    i15 = insets.right;
                } else {
                    i11 = 0;
                    i15 = 0;
                    i16 = 0;
                }
                if (aVar != null) {
                    int i17 = aVar.w;
                    i10 = aVar.f11205v;
                    int i18 = i15;
                    i12 = iIntValue;
                    i6 = i16;
                    i13 = i17;
                    f11 = fSafeUnbox2;
                    i14 = i18;
                } else {
                    f11 = fSafeUnbox2;
                    i10 = 0;
                    i14 = i15;
                    i12 = iIntValue;
                    i6 = i16;
                    i13 = 0;
                }
            } else {
                float f12 = fSafeUnbox2;
                fSafeUnbox2 = fSafeUnbox;
                f10 = f12;
            }
            if ((82 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f9746e.setAlpha(f11);
            }
            if ((80 & j10) != 0) {
                CoordinatorLayout coordinatorLayout = this.f9747h;
                gi.k.m(coordinatorLayout, "view");
                coordinatorLayout.getLayoutParams().width = i10;
                FrameLayout frameLayout = this.f9749j;
                gi.k.m(frameLayout, "view");
                frameLayout.getLayoutParams().height = i13;
                this.f9750k.c(widgetListViewModel);
                ViewBindingAdapter.setPaddingStart(this.f9765o, i11);
                ViewBindingAdapter.setPaddingTop(this.f9765o, i6);
                ViewBindingAdapter.setPaddingEnd(this.f9765o, i14);
                ViewBindingAdapter.setPaddingBottom(this.f9765o, i12);
            }
            if ((j10 & 81) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f9765o.setTranslationY(fSafeUnbox);
            }
            ViewDataBinding.executeBindingsOn(this.f9750k);
            ViewDataBinding.executeBindingsOn(this.f9751l);
        }
        f10 = 0.0f;
        f11 = f10;
        fSafeUnbox = fSafeUnbox2;
        i6 = 0;
        i10 = 0;
        i11 = 0;
        i12 = 0;
        i13 = 0;
        i14 = 0;
        if ((82 & j10) != 0) {
            this.f9746e.setAlpha(f11);
        }
        if ((80 & j10) != 0) {
            CoordinatorLayout coordinatorLayout2 = this.f9747h;
            gi.k.m(coordinatorLayout2, "view");
            coordinatorLayout2.getLayoutParams().width = i10;
            FrameLayout frameLayout2 = this.f9749j;
            gi.k.m(frameLayout2, "view");
            frameLayout2.getLayoutParams().height = i13;
            this.f9750k.c(widgetListViewModel);
            ViewBindingAdapter.setPaddingStart(this.f9765o, i11);
            ViewBindingAdapter.setPaddingTop(this.f9765o, i6);
            ViewBindingAdapter.setPaddingEnd(this.f9765o, i14);
            ViewBindingAdapter.setPaddingBottom(this.f9765o, i12);
        }
        if ((j10 & 81) != 0) {
            this.f9765o.setTranslationY(fSafeUnbox);
        }
        ViewDataBinding.executeBindingsOn(this.f9750k);
        ViewDataBinding.executeBindingsOn(this.f9751l);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f9766p != 0) {
                return true;
            }
            return this.f9750k.hasPendingBindings() || this.f9751l.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9766p = 64L;
        }
        this.f9750k.invalidateAll();
        this.f9751l.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9766p |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9766p |= 2;
            }
            return true;
        }
        if (i6 == 2) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9766p |= 4;
            }
            return true;
        }
        if (i6 != 3) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f9766p |= 8;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f9750k.setLifecycleOwner(lifecycleOwner);
        this.f9751l.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (41 == i6) {
            c((WidgetListViewModel) obj);
        } else {
            if (21 != i6) {
                return false;
            }
            this.f9753n = (WidgetExpandViewModel) obj;
        }
        return true;
    }
}
