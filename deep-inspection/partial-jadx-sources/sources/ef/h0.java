package ef;

import android.graphics.Insets;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.LinearLayout;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ExpandedWidgetViewTablet;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListRecyclerView;
import com.honeyspace.ui.honeypots.widgetlist.presentation.WidgetListContainer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class h0 extends g0 {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f9767q;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f9768p;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(7);
        f9767q = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"widget_search_bar"}, new int[]{5}, new int[]{R.layout.widget_search_bar});
        includedLayouts.setIncludes(3, new String[]{"side_bar_scroll_expand"}, new int[]{6}, new int[]{R.layout.side_bar_scroll_expand});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public h0(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 7, f9767q, (SparseIntArray) null);
        super(dataBindingComponent, view, (ListRecyclerView) objArrMapBindings[2], (AppCompatTextView) objArrMapBindings[4], (i0) objArrMapBindings[5], (c0) objArrMapBindings[6], (LinearLayout) objArrMapBindings[1], (ExpandedWidgetViewTablet) objArrMapBindings[3], (WidgetListContainer) objArrMapBindings[0]);
        this.f9768p = -1L;
        this.f9754e.setTag(null);
        this.f9755h.setTag(null);
        setContainedBinding(this.f9756i);
        setContainedBinding(this.f9757j);
        this.f9758k.setTag(null);
        this.f9759l.setTag(null);
        this.f9760m.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ef.g0
    public final void c(WidgetListViewModel widgetListViewModel) {
        this.f9761n = widgetListViewModel;
        synchronized (this) {
            this.f9768p |= 64;
        }
        notifyPropertyChanged(41);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:102:0x01ad  */
    /* JADX WARN: Code duplicated, block: B:54:0x00bc A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:55:0x00be  */
    /* JADX WARN: Code duplicated, block: B:56:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:59:0x00c9  */
    /* JADX WARN: Code duplicated, block: B:60:0x00d0  */
    /* JADX WARN: Code duplicated, block: B:62:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:79:0x0120 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:81:0x0123  */
    /* JADX WARN: Code duplicated, block: B:83:0x0126 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:84:0x0128  */
    /* JADX WARN: Code duplicated, block: B:85:0x012f  */
    /* JADX WARN: Code duplicated, block: B:89:0x013b  */
    /* JADX WARN: Code duplicated, block: B:90:0x013d  */
    /* JADX WARN: Code duplicated, block: B:92:0x0140  */
    /* JADX WARN: Code duplicated, block: B:93:0x0143  */
    /* JADX WARN: Code duplicated, block: B:95:0x0148  */
    /* JADX WARN: Code duplicated, block: B:98:0x0154  */
    /* JADX WARN: Code duplicated, block: B:99:0x01a3  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        long j11;
        int i6;
        int i10;
        float fSafeUnbox;
        int i11;
        int i12;
        boolean z2;
        int i13;
        int iIntValue;
        int i14;
        float f10;
        int i15;
        boolean zIsEmpty;
        long j12;
        int i16;
        int i17;
        int i18;
        long j13;
        long j14;
        float fSafeUnbox2;
        MutableLiveData mutableLiveData;
        Float f11;
        ff.a aVar;
        Insets insets;
        synchronized (this) {
            j10 = this.f9768p;
            this.f9768p = 0L;
        }
        WidgetListViewModel widgetListViewModel = this.f9761n;
        if ((373 & j10) != 0) {
            if ((j10 & 321) != 0) {
                MutableLiveData mutableLiveData2 = widgetListViewModel != null ? widgetListViewModel.C : null;
                updateLiveDataRegistration(0, mutableLiveData2);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData2 != null ? (Float) mutableLiveData2.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            long j15 = j10 & 340;
            if (j15 != 0) {
                MutableLiveData mutableLiveData3 = widgetListViewModel != null ? widgetListViewModel.f7443y : null;
                updateLiveDataRegistration(2, mutableLiveData3);
                String str = mutableLiveData3 != null ? (String) mutableLiveData3.getValue() : null;
                z2 = !(str != null ? str.isEmpty() : false);
                if (j15 != 0) {
                    j10 = z2 ? j10 | QuickStepContract.SYSUI_STATE_SEARCH_DISABLED : j10 | 512;
                }
            } else {
                z2 = false;
            }
            if ((j10 & 320) != 0) {
                ff.d dVar = widgetListViewModel != null ? widgetListViewModel.F : null;
                if (dVar != null) {
                    insets = dVar.f11219e;
                    iIntValue = ((Number) dVar.f11226l.getValue()).intValue();
                    aVar = dVar.f11223i;
                } else {
                    aVar = null;
                    insets = null;
                    iIntValue = 0;
                }
                i14 = insets != null ? insets.top : 0;
                if (aVar != null) {
                    i15 = aVar.F;
                    i11 = aVar.f11190g;
                    i12 = aVar.f11208z;
                    i6 = aVar.E;
                    i10 = aVar.f11207y;
                    i13 = aVar.f11191h;
                }
                if ((j10 & 352) != 0) {
                    if (widgetListViewModel != null) {
                        mutableLiveData = widgetListViewModel.A;
                    } else {
                        mutableLiveData = null;
                    }
                    updateLiveDataRegistration(5, mutableLiveData);
                    if (mutableLiveData != null) {
                        f11 = (Float) mutableLiveData.getValue();
                    } else {
                        f11 = null;
                    }
                    fSafeUnbox2 = ViewDataBinding.safeUnbox(f11);
                } else {
                    fSafeUnbox2 = 0.0f;
                }
                f10 = fSafeUnbox2;
                j11 = QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
            } else {
                iIntValue = 0;
                i14 = 0;
            }
            i6 = 0;
            i10 = 0;
            i11 = 0;
            i12 = 0;
            i13 = 0;
            i15 = 0;
            if ((j10 & 352) != 0) {
                if (widgetListViewModel != null) {
                    mutableLiveData = widgetListViewModel.A;
                } else {
                    mutableLiveData = null;
                }
                updateLiveDataRegistration(5, mutableLiveData);
                if (mutableLiveData != null) {
                    f11 = (Float) mutableLiveData.getValue();
                } else {
                    f11 = null;
                }
                fSafeUnbox2 = ViewDataBinding.safeUnbox(f11);
            } else {
                fSafeUnbox2 = 0.0f;
            }
            f10 = fSafeUnbox2;
            j11 = QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
        } else {
            j11 = 1024;
            i6 = 0;
            i10 = 0;
            fSafeUnbox = 0.0f;
            i11 = 0;
            i12 = 0;
            z2 = false;
            i13 = 0;
            iIntValue = 0;
            i14 = 0;
            f10 = 0.0f;
            i15 = 0;
        }
        if ((j10 & j11) != 0) {
            MutableLiveData mutableLiveData4 = widgetListViewModel != null ? widgetListViewModel.w : null;
            updateLiveDataRegistration(4, mutableLiveData4);
            ArrayList arrayList = mutableLiveData4 != null ? (ArrayList) mutableLiveData4.getValue() : null;
            zIsEmpty = arrayList != null ? arrayList.isEmpty() : false;
            j12 = j10 & 340;
            if (j12 != 0) {
                if (!z2) {
                    zIsEmpty = false;
                }
                if (j12 != 0) {
                    if (zIsEmpty) {
                        j13 = j10 | 4096;
                        j14 = QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED;
                    } else {
                        j13 = j10 | QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                        j14 = QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                    }
                    j10 = j13 | j14;
                }
                if (zIsEmpty) {
                    i17 = 0;
                } else {
                    i17 = 8;
                }
                if (zIsEmpty) {
                    i18 = 8;
                } else {
                    i18 = 0;
                }
                i16 = i18;
            } else {
                i16 = 0;
                i17 = 0;
            }
            if ((j10 & 320) != 0) {
                ListRecyclerView listRecyclerView = this.f9754e;
                gi.k.m(listRecyclerView, "view");
                listRecyclerView.getLayoutParams().width = i10;
                this.f9756i.c(widgetListViewModel);
                zn.a.f0(i15, this.f9756i.getRoot());
                View root = this.f9756i.getRoot();
                gi.k.m(root, "view");
                root.getLayoutParams().width = i6;
                zn.a.f0(i11, this.f9758k);
                zn.a.c0(i13, this.f9758k);
                BindingAdapters.setLayoutWidth(this.f9758k, i6);
                BindingAdapters.setLayoutWidth(this.f9759l, i12);
                ViewBindingAdapter.setPaddingTop(this.f9760m, i14);
                ViewBindingAdapter.setPaddingBottom(this.f9760m, iIntValue);
            }
            if ((j10 & 340) != 0) {
                this.f9755h.setVisibility(i17);
                this.f9758k.setVisibility(i16);
            }
            if ((321 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f9760m.setAlpha(fSafeUnbox);
            }
            if ((j10 & 352) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                float f12 = f10;
                this.f9760m.setScaleX(f12);
                this.f9760m.setScaleY(f12);
            }
            ViewDataBinding.executeBindingsOn(this.f9756i);
            ViewDataBinding.executeBindingsOn(this.f9757j);
        }
        f10 = f10;
        j12 = j10 & 340;
        if (j12 != 0) {
            if (!z2) {
                zIsEmpty = false;
            }
            if (j12 != 0) {
                if (zIsEmpty) {
                    j13 = j10 | 4096;
                    j14 = QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED;
                } else {
                    j13 = j10 | QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                    j14 = QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                }
                j10 = j13 | j14;
            }
            if (zIsEmpty) {
                i17 = 0;
            } else {
                i17 = 8;
            }
            if (zIsEmpty) {
                i18 = 8;
            } else {
                i18 = 0;
            }
            i16 = i18;
        } else {
            i16 = 0;
            i17 = 0;
        }
        if ((j10 & 320) != 0) {
            ListRecyclerView listRecyclerView2 = this.f9754e;
            gi.k.m(listRecyclerView2, "view");
            listRecyclerView2.getLayoutParams().width = i10;
            this.f9756i.c(widgetListViewModel);
            zn.a.f0(i15, this.f9756i.getRoot());
            View root2 = this.f9756i.getRoot();
            gi.k.m(root2, "view");
            root2.getLayoutParams().width = i6;
            zn.a.f0(i11, this.f9758k);
            zn.a.c0(i13, this.f9758k);
            BindingAdapters.setLayoutWidth(this.f9758k, i6);
            BindingAdapters.setLayoutWidth(this.f9759l, i12);
            ViewBindingAdapter.setPaddingTop(this.f9760m, i14);
            ViewBindingAdapter.setPaddingBottom(this.f9760m, iIntValue);
        }
        if ((j10 & 340) != 0) {
            this.f9755h.setVisibility(i17);
            this.f9758k.setVisibility(i16);
        }
        if ((321 & j10) != 0) {
            this.f9760m.setAlpha(fSafeUnbox);
        }
        if ((j10 & 352) != 0) {
            float f13 = f10;
            this.f9760m.setScaleX(f13);
            this.f9760m.setScaleY(f13);
        }
        ViewDataBinding.executeBindingsOn(this.f9756i);
        ViewDataBinding.executeBindingsOn(this.f9757j);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f9768p != 0) {
                return true;
            }
            return this.f9756i.hasPendingBindings() || this.f9757j.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9768p = 256L;
        }
        this.f9756i.invalidateAll();
        this.f9757j.invalidateAll();
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9768p |= 1;
            }
            return true;
        }
        if (i6 == 1) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9768p |= 2;
            }
            return true;
        }
        if (i6 == 2) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9768p |= 4;
            }
            return true;
        }
        if (i6 == 3) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9768p |= 8;
            }
            return true;
        }
        if (i6 == 4) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f9768p |= 16;
            }
            return true;
        }
        if (i6 != 5) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f9768p |= 32;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f9756i.setLifecycleOwner(lifecycleOwner);
        this.f9757j.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (41 == i6) {
            c((WidgetListViewModel) obj);
        } else {
            if (21 != i6) {
                return false;
            }
            this.f9762o = (WidgetExpandViewModel) obj;
        }
        return true;
    }
}
