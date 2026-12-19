package ej;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ObservableField;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.lifecycle.LiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.google.android.material.datepicker.s;
import com.honeyspace.ui.common.BindingAdapters;
import com.samsung.app.honeyspace.edge.appsedge.common.RoundedCornerLayout;
import com.samsung.app.honeyspace.edge.appsedge.common.ui.TabStrip;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation.AppsEdgeRecyclerView;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation.AppsEdgeScrollView;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import com.sec.android.app.launcher.R;
import gi.k;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a implements gj.a {
    public static final SparseIntArray w;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final s f9861t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final s f9862u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public long f9863v;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        w = sparseIntArray;
        sparseIntArray.put(R.id.all_apps_img, 8);
        sparseIntArray.put(R.id.setting_apps_img, 9);
        sparseIntArray.put(R.id.applist_container, 10);
        sparseIntArray.put(R.id.scroll_layout, 11);
        sparseIntArray.put(R.id.favorite_layout, 12);
        sparseIntArray.put(R.id.drag_scroll_up, 13);
        sparseIntArray.put(R.id.drag_scroll_down, 14);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 15, (ViewDataBinding.IncludedLayouts) null, w);
        FrameLayout frameLayout = (FrameLayout) objArrMapBindings[2];
        LinearLayout linearLayout = (LinearLayout) objArrMapBindings[10];
        AppsEdgeScrollView appsEdgeScrollView = (AppsEdgeScrollView) objArrMapBindings[4];
        RoundedCornerLayout roundedCornerLayout = (RoundedCornerLayout) objArrMapBindings[0];
        View view2 = (View) objArrMapBindings[14];
        View view3 = (View) objArrMapBindings[13];
        AppsEdgeRecyclerView appsEdgeRecyclerView = (AppsEdgeRecyclerView) objArrMapBindings[12];
        LinearLayout linearLayout2 = (LinearLayout) objArrMapBindings[1];
        TabStrip tabStrip = (TabStrip) objArrMapBindings[7];
        View view4 = (View) objArrMapBindings[5];
        AppsEdgeRecyclerView appsEdgeRecyclerView2 = (AppsEdgeRecyclerView) objArrMapBindings[6];
        FrameLayout frameLayout2 = (FrameLayout) objArrMapBindings[3];
        super(dataBindingComponent, view, frameLayout, linearLayout, appsEdgeScrollView, roundedCornerLayout, view2, view3, appsEdgeRecyclerView, linearLayout2, tabStrip, view4, appsEdgeRecyclerView2, frameLayout2);
        this.f9863v = -1L;
        this.f9848e.setTag(null);
        this.f9850i.setTag(null);
        this.f9851j.setTag(null);
        this.f9855n.setTag(null);
        this.f9856o.setTag(null);
        this.f9857p.setTag(null);
        this.f9858q.setTag(null);
        this.f9859r.setTag(null);
        setRootTag(view);
        this.f9861t = new s(2, 8, this);
        this.f9862u = new s(1, 8, this);
        invalidateAll();
    }

    @Override // ej.a
    public final void c(AppsEdgeViewModel appsEdgeViewModel) {
        this.f9860s = appsEdgeViewModel;
        synchronized (this) {
            this.f9863v |= 256;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0130  */
    /* JADX WARN: Code duplicated, block: B:103:0x0139 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:104:0x013b  */
    /* JADX WARN: Code duplicated, block: B:105:0x013e  */
    /* JADX WARN: Code duplicated, block: B:108:0x0145  */
    /* JADX WARN: Code duplicated, block: B:109:0x014e  */
    /* JADX WARN: Code duplicated, block: B:113:0x0157  */
    /* JADX WARN: Code duplicated, block: B:44:0x0091 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:45:0x0093  */
    /* JADX WARN: Code duplicated, block: B:46:0x0096  */
    /* JADX WARN: Code duplicated, block: B:49:0x009d  */
    /* JADX WARN: Code duplicated, block: B:50:0x00a4  */
    /* JADX WARN: Code duplicated, block: B:52:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:55:0x00b1 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:56:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:57:0x00b6  */
    /* JADX WARN: Code duplicated, block: B:60:0x00bd  */
    /* JADX WARN: Code duplicated, block: B:61:0x00c4  */
    /* JADX WARN: Code duplicated, block: B:64:0x00cb A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:65:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:66:0x00d0  */
    /* JADX WARN: Code duplicated, block: B:69:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:70:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:73:0x00e4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:74:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:75:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:78:0x00ef A[PHI: r2
      0x00ef: PHI (r2v5 long) = (r2v4 long), (r2v7 long) binds: [B:63:0x00c9, B:77:0x00ed] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:81:0x00f7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:82:0x00f9  */
    /* JADX WARN: Code duplicated, block: B:83:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:86:0x0103  */
    /* JADX WARN: Code duplicated, block: B:87:0x010a  */
    /* JADX WARN: Code duplicated, block: B:89:0x0110  */
    /* JADX WARN: Code duplicated, block: B:92:0x0117 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:93:0x0119  */
    /* JADX WARN: Code duplicated, block: B:94:0x011c  */
    /* JADX WARN: Code duplicated, block: B:97:0x0123  */
    /* JADX WARN: Code duplicated, block: B:98:0x012a  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float f10;
        int i6;
        boolean zSafeUnbox;
        boolean z2;
        int i10;
        int i11;
        boolean zSafeUnbox2;
        int i12;
        boolean z3;
        oi.a aVar;
        int i13;
        boolean zSafeUnbox3;
        oi.a aVar2;
        long j11;
        int i14;
        int iSafeUnbox;
        int iSafeUnbox2;
        boolean z9;
        StateFlow stateFlow;
        Integer num;
        StateFlow stateFlow2;
        Integer num2;
        MutableStateFlow mutableStateFlow;
        Integer num3;
        LiveData<?> liveData;
        Boolean bool;
        boolean zSafeUnbox4;
        long j12;
        ObservableField observableField;
        MutableStateFlow mutableStateFlow2;
        Boolean bool2;
        long j13;
        long j14;
        synchronized (this) {
            j10 = this.f9863v;
            this.f9863v = 0L;
        }
        AppsEdgeViewModel appsEdgeViewModel = this.f9860s;
        float f11 = 0.0f;
        if ((1023 & j10) != 0) {
            if ((j10 & 769) != 0) {
                MutableStateFlow mutableStateFlow3 = appsEdgeViewModel != null ? appsEdgeViewModel.R : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 0, mutableStateFlow3);
                zSafeUnbox = ViewDataBinding.safeUnbox(mutableStateFlow3 != null ? (Boolean) mutableStateFlow3.getValue() : null);
            } else {
                zSafeUnbox = false;
            }
            long j15 = j10 & 770;
            if (j15 != 0) {
                MutableStateFlow mutableStateFlow4 = appsEdgeViewModel != null ? appsEdgeViewModel.f7781u : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 1, mutableStateFlow4);
                zSafeUnbox2 = ViewDataBinding.safeUnbox(mutableStateFlow4 != null ? (Boolean) mutableStateFlow4.getValue() : null);
                if (j15 != 0) {
                    if (zSafeUnbox2) {
                        j13 = j10 | QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                        j14 = QuickStepContract.SYSUI_STATE_DIALOG_SHOWING;
                    } else {
                        j13 = j10 | QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                        j14 = QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED;
                    }
                    j10 = j13 | j14;
                }
                f11 = zSafeUnbox2 ? 1.0f : 0.2f;
                if (!zSafeUnbox2) {
                    i13 = 8;
                }
                if ((j10 & 772) != 0) {
                    if (appsEdgeViewModel != null) {
                        mutableStateFlow2 = appsEdgeViewModel.S;
                    } else {
                        mutableStateFlow2 = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 2, mutableStateFlow2);
                    if (mutableStateFlow2 != null) {
                        bool2 = (Boolean) mutableStateFlow2.getValue();
                    } else {
                        bool2 = null;
                    }
                    zSafeUnbox3 = ViewDataBinding.safeUnbox(bool2);
                } else {
                    zSafeUnbox3 = false;
                }
                if ((j10 & 776) == 0) {
                    aVar2 = null;
                } else {
                    if (appsEdgeViewModel != null) {
                        observableField = appsEdgeViewModel.N;
                    } else {
                        observableField = null;
                    }
                    updateRegistration(3, observableField);
                    if (observableField != null) {
                        aVar2 = (oi.a) observableField.get();
                    } else {
                        aVar2 = null;
                    }
                }
                j11 = j10 & 784;
                if (j11 == 0) {
                    if (appsEdgeViewModel != null) {
                        liveData = appsEdgeViewModel.G;
                    } else {
                        liveData = null;
                    }
                    updateLiveDataRegistration(4, liveData);
                    if (liveData != null) {
                        bool = (Boolean) liveData.getValue();
                    } else {
                        bool = null;
                    }
                    zSafeUnbox4 = ViewDataBinding.safeUnbox(bool);
                    if (j11 != 0) {
                        if (zSafeUnbox4) {
                            j12 = QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                        } else {
                            j12 = 4096;
                        }
                        j10 |= j12;
                    }
                    i14 = zSafeUnbox4 ? 0 : 8;
                }
                if ((j10 & 800) != 0) {
                    if (appsEdgeViewModel != null) {
                        mutableStateFlow = appsEdgeViewModel.E;
                    } else {
                        mutableStateFlow = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 5, mutableStateFlow);
                    if (mutableStateFlow != null) {
                        num3 = (Integer) mutableStateFlow.getValue();
                    } else {
                        num3 = null;
                    }
                    iSafeUnbox = ViewDataBinding.safeUnbox(num3);
                } else {
                    iSafeUnbox = 0;
                }
                if ((j10 & 832) != 0) {
                    if (appsEdgeViewModel != null) {
                        stateFlow2 = appsEdgeViewModel.C;
                    } else {
                        stateFlow2 = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 6, stateFlow2);
                    if (stateFlow2 != null) {
                        num2 = (Integer) stateFlow2.getValue();
                    } else {
                        num2 = null;
                    }
                    iSafeUnbox2 = ViewDataBinding.safeUnbox(num2);
                } else {
                    iSafeUnbox2 = 0;
                }
                if ((j10 & 896) == 0) {
                    if (appsEdgeViewModel != null) {
                        stateFlow = appsEdgeViewModel.f7784y;
                    } else {
                        stateFlow = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 7, stateFlow);
                    if (stateFlow != null) {
                        num = (Integer) stateFlow.getValue();
                    } else {
                        num = null;
                    }
                    z9 = ViewDataBinding.safeUnbox(num) == 1;
                }
                f10 = f11;
                i6 = i13;
                i10 = i14;
                boolean z10 = zSafeUnbox3;
                i12 = iSafeUnbox2;
                z2 = z9;
                i11 = iSafeUnbox;
                aVar = aVar2;
                z3 = z10;
            } else {
                zSafeUnbox2 = false;
            }
            i13 = 0;
            if ((j10 & 772) != 0) {
                if (appsEdgeViewModel != null) {
                    mutableStateFlow2 = appsEdgeViewModel.S;
                } else {
                    mutableStateFlow2 = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 2, mutableStateFlow2);
                if (mutableStateFlow2 != null) {
                    bool2 = (Boolean) mutableStateFlow2.getValue();
                } else {
                    bool2 = null;
                }
                zSafeUnbox3 = ViewDataBinding.safeUnbox(bool2);
            } else {
                zSafeUnbox3 = false;
            }
            if ((j10 & 776) == 0) {
                aVar2 = null;
            } else {
                if (appsEdgeViewModel != null) {
                    observableField = appsEdgeViewModel.N;
                } else {
                    observableField = null;
                }
                updateRegistration(3, observableField);
                if (observableField != null) {
                    aVar2 = (oi.a) observableField.get();
                } else {
                    aVar2 = null;
                }
            }
            j11 = j10 & 784;
            if (j11 == 0) {
                if (appsEdgeViewModel != null) {
                    liveData = appsEdgeViewModel.G;
                } else {
                    liveData = null;
                }
                updateLiveDataRegistration(4, liveData);
                if (liveData != null) {
                    bool = (Boolean) liveData.getValue();
                } else {
                    bool = null;
                }
                zSafeUnbox4 = ViewDataBinding.safeUnbox(bool);
                if (j11 != 0) {
                    if (zSafeUnbox4) {
                        j12 = QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                    } else {
                        j12 = 4096;
                    }
                    j10 |= j12;
                }
                if (zSafeUnbox4) {
                }
            }
            if ((j10 & 800) != 0) {
                if (appsEdgeViewModel != null) {
                    mutableStateFlow = appsEdgeViewModel.E;
                } else {
                    mutableStateFlow = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 5, mutableStateFlow);
                if (mutableStateFlow != null) {
                    num3 = (Integer) mutableStateFlow.getValue();
                } else {
                    num3 = null;
                }
                iSafeUnbox = ViewDataBinding.safeUnbox(num3);
            } else {
                iSafeUnbox = 0;
            }
            if ((j10 & 832) != 0) {
                if (appsEdgeViewModel != null) {
                    stateFlow2 = appsEdgeViewModel.C;
                } else {
                    stateFlow2 = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 6, stateFlow2);
                if (stateFlow2 != null) {
                    num2 = (Integer) stateFlow2.getValue();
                } else {
                    num2 = null;
                }
                iSafeUnbox2 = ViewDataBinding.safeUnbox(num2);
            } else {
                iSafeUnbox2 = 0;
            }
            if ((j10 & 896) == 0) {
                if (appsEdgeViewModel != null) {
                    stateFlow = appsEdgeViewModel.f7784y;
                } else {
                    stateFlow = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 7, stateFlow);
                if (stateFlow != null) {
                    num = (Integer) stateFlow.getValue();
                } else {
                    num = null;
                }
                if (ViewDataBinding.safeUnbox(num) == 1) {
                }
            }
            f10 = f11;
            i6 = i13;
            i10 = i14;
            boolean z11 = zSafeUnbox3;
            i12 = iSafeUnbox2;
            z2 = z9;
            i11 = iSafeUnbox;
            aVar = aVar2;
            z3 = z11;
        } else {
            f10 = 0.0f;
            i6 = 0;
            zSafeUnbox = false;
            z2 = false;
            i10 = 0;
            i11 = 0;
            zSafeUnbox2 = false;
            i12 = 0;
            z3 = false;
            aVar = null;
        }
        if ((j10 & 800) != 0) {
            BindingAdapters.setLayoutMarginEnd(this.f9848e, i11);
        }
        if ((j10 & 512) != 0) {
            this.f9848e.setOnClickListener(this.f9862u);
            this.f9859r.setOnClickListener(this.f9861t);
            if (ViewDataBinding.getBuildSdkInt() >= 4) {
                this.f9848e.setContentDescription(this.f9848e.getResources().getString(R.string.all_apps) + ' ' + this.f9848e.getResources().getString(R.string.accessibility_button));
                this.f9859r.setContentDescription(this.f9859r.getResources().getString(R.string.edit) + ' ' + this.f9859r.getResources().getString(R.string.accessibility_button));
            }
        }
        if ((j10 & 769) != 0) {
            FrameLayout frameLayout = this.f9848e;
            k.m(frameLayout, "view");
            frameLayout.setEnabled(zSafeUnbox);
            frameLayout.setAlpha(zSafeUnbox ? 1.0f : 0.4f);
        }
        if ((j10 & 770) != 0) {
            this.f9850i.setFromPanel(zSafeUnbox2);
            this.f9851j.setFromPanel(zSafeUnbox2);
            this.f9855n.setVisibility(i6);
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f9856o.setAlpha(f10);
            }
        }
        if ((896 & j10) != 0) {
            this.f9851j.setSingleColumn(z2);
        }
        if ((776 & j10) != 0) {
            this.f9856o.setStyle(aVar);
        }
        if ((j10 & 784) != 0) {
            this.f9856o.setVisibility(i10);
            this.f9858q.setVisibility(i10);
        }
        if ((832 & j10) != 0) {
            BindingAdapters.setLayoutHeight(this.f9857p, i12);
        }
        if ((j10 & 772) != 0) {
            FrameLayout frameLayout2 = this.f9859r;
            k.m(frameLayout2, "view");
            frameLayout2.setEnabled(z3);
            frameLayout2.setAlpha(z3 ? 1.0f : 0.4f);
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f9863v != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f9863v = 512L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        switch (i6) {
            case 0:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f9863v |= 1;
                    break;
                }
                return true;
            case 1:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f9863v |= 2;
                    break;
                }
                return true;
            case 2:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f9863v |= 4;
                    break;
                }
                return true;
            case 3:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f9863v |= 8;
                    break;
                }
                return true;
            case 4:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f9863v |= 16;
                    break;
                }
                return true;
            case 5:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f9863v |= 32;
                    break;
                }
                return true;
            case 6:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f9863v |= 64;
                    break;
                }
                return true;
            case 7:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f9863v |= 128;
                    break;
                }
                return true;
            default:
                return false;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((AppsEdgeViewModel) obj);
        return true;
    }
}
