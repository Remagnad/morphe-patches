package ef;

import android.graphics.Insets;
import android.util.SparseIntArray;
import android.view.View;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListRecyclerView;
import com.honeyspace.ui.honeypots.widgetlist.presentation.WidgetListContainer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class f0 extends e0 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f9744n;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f9745m;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(4);
        f9744n = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"widget_search_bar"}, new int[]{3}, new int[]{R.layout.widget_search_bar});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public f0(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 4, f9744n, (SparseIntArray) null);
        super(dataBindingComponent, view, (ListRecyclerView) objArrMapBindings[1], (AppCompatTextView) objArrMapBindings[2], (i0) objArrMapBindings[3], (WidgetListContainer) objArrMapBindings[0]);
        this.f9745m = -1L;
        this.f9736e.setTag(null);
        this.f9737h.setTag(null);
        setContainedBinding(this.f9738i);
        this.f9739j.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ef.e0
    public final void c(WidgetListViewModel widgetListViewModel) {
        this.f9740k = widgetListViewModel;
        synchronized (this) {
            this.f9745m |= 32;
        }
        notifyPropertyChanged(41);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:54:0x00a7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:55:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:56:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:59:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:60:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:62:0x00c2  */
    /* JADX WARN: Code duplicated, block: B:74:0x00ed  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float fSafeUnbox;
        int i6;
        int i10;
        int i11;
        int i12;
        float fSafeUnbox2;
        boolean z2;
        int i13;
        boolean zIsEmpty;
        int i14;
        MutableLiveData mutableLiveData;
        Float f10;
        Insets insets;
        ff.a aVar;
        synchronized (this) {
            j10 = this.f9745m;
            this.f9745m = 0L;
        }
        WidgetListViewModel widgetListViewModel = this.f9740k;
        if ((187 & j10) != 0) {
            if ((j10 & 161) != 0) {
                MutableLiveData mutableLiveData2 = widgetListViewModel != null ? widgetListViewModel.C : null;
                updateLiveDataRegistration(0, mutableLiveData2);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData2 != null ? (Float) mutableLiveData2.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            long j11 = j10 & 170;
            if (j11 != 0) {
                MutableLiveData mutableLiveData3 = widgetListViewModel != null ? widgetListViewModel.f7443y : null;
                updateLiveDataRegistration(1, mutableLiveData3);
                String str = mutableLiveData3 != null ? (String) mutableLiveData3.getValue() : null;
                z2 = !(str != null ? str.isEmpty() : false);
                if (j11 != 0) {
                    j10 = z2 ? j10 | 512 : j10 | 256;
                }
            } else {
                z2 = false;
            }
            if ((j10 & 160) != 0) {
                ff.d dVar = widgetListViewModel != null ? widgetListViewModel.F : null;
                if (dVar != null) {
                    i6 = dVar.f11224j;
                    insets = dVar.f11219e;
                    aVar = dVar.f11223i;
                } else {
                    insets = null;
                    aVar = null;
                    i6 = 0;
                }
                if (insets != null) {
                    i11 = insets.top;
                    i10 = insets.bottom;
                } else {
                    i10 = 0;
                    i11 = 0;
                }
                if (aVar != null) {
                    i12 = aVar.f11190g;
                    i13 = aVar.f11191h;
                }
                if ((j10 & 176) != 0) {
                    if (widgetListViewModel != null) {
                        mutableLiveData = widgetListViewModel.A;
                    } else {
                        mutableLiveData = null;
                    }
                    updateLiveDataRegistration(4, mutableLiveData);
                    if (mutableLiveData != null) {
                        f10 = (Float) mutableLiveData.getValue();
                    } else {
                        f10 = null;
                    }
                    fSafeUnbox2 = ViewDataBinding.safeUnbox(f10);
                } else {
                    fSafeUnbox2 = 0.0f;
                }
            } else {
                i6 = 0;
                i10 = 0;
                i11 = 0;
            }
            i12 = 0;
            i13 = 0;
            if ((j10 & 176) != 0) {
                if (widgetListViewModel != null) {
                    mutableLiveData = widgetListViewModel.A;
                } else {
                    mutableLiveData = null;
                }
                updateLiveDataRegistration(4, mutableLiveData);
                if (mutableLiveData != null) {
                    f10 = (Float) mutableLiveData.getValue();
                } else {
                    f10 = null;
                }
                fSafeUnbox2 = ViewDataBinding.safeUnbox(f10);
            } else {
                fSafeUnbox2 = 0.0f;
            }
        } else {
            fSafeUnbox = 0.0f;
            i6 = 0;
            i10 = 0;
            i11 = 0;
            i12 = 0;
            fSafeUnbox2 = 0.0f;
            z2 = false;
            i13 = 0;
        }
        if ((512 & j10) == 0) {
            zIsEmpty = false;
        } else {
            MutableLiveData mutableLiveData4 = widgetListViewModel != null ? widgetListViewModel.w : null;
            updateLiveDataRegistration(3, mutableLiveData4);
            ArrayList arrayList = mutableLiveData4 != null ? (ArrayList) mutableLiveData4.getValue() : null;
            if (arrayList != null) {
                zIsEmpty = arrayList.isEmpty();
            } else {
                zIsEmpty = false;
            }
        }
        long j12 = j10 & 170;
        if (j12 != 0) {
            if (!z2) {
                zIsEmpty = false;
            }
            if (j12 != 0) {
                j10 |= zIsEmpty ? QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED : QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
            }
            i14 = zIsEmpty ? 0 : 8;
        } else {
            i14 = 0;
        }
        if ((160 & j10) != 0) {
            zn.a.f0(i12, this.f9736e);
            zn.a.c0(i13, this.f9736e);
            this.f9738i.c(widgetListViewModel);
            float f11 = i6;
            ViewBindingAdapter.setPaddingLeft(this.f9739j, f11);
            ViewBindingAdapter.setPaddingRight(this.f9739j, f11);
            ViewBindingAdapter.setPaddingTop(this.f9739j, i11);
            ViewBindingAdapter.setPaddingBottom(this.f9739j, i10);
        }
        if ((j10 & 170) != 0) {
            this.f9737h.setVisibility(i14);
        }
        if ((161 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f9739j.setAlpha(fSafeUnbox);
        }
        if ((j10 & 176) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f9739j.setScaleX(fSafeUnbox2);
            this.f9739j.setScaleY(fSafeUnbox2);
        }
        ViewDataBinding.executeBindingsOn(this.f9738i);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f9745m != 0) {
                return true;
            }
            return this.f9738i.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9745m = 128L;
        }
        this.f9738i.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9745m |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9745m |= 2;
            }
            return true;
        }
        if (i6 == 2) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9745m |= 4;
            }
            return true;
        }
        if (i6 == 3) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9745m |= 8;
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
            this.f9745m |= 16;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f9738i.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (41 == i6) {
            c((WidgetListViewModel) obj);
        } else {
            if (21 != i6) {
                return false;
            }
            this.f9741l = (WidgetExpandViewModel) obj;
        }
        return true;
    }
}
