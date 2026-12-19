package kf;

import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.google.android.material.datepicker.s;
import com.honeyspace.ui.common.BindingAdapters;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.databinding.PageIndicatorBinding;
import com.honeyspace.ui.common.pagereorder.PageReorder;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceContainer;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import lf.r;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends m implements nf.a {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f16531s;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final s f16532p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final s f16533q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f16534r;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(6);
        f16531s = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"page_indicator"}, new int[]{5}, new int[]{R.layout.page_indicator});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public n(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 6, f16531s, (SparseIntArray) null);
        super(dataBindingComponent, view, (ImageView) objArrMapBindings[3], (FrameLayout) objArrMapBindings[2], (View) objArrMapBindings[4], (WorkspaceFastRecyclerView) objArrMapBindings[1], (PageIndicatorBinding) objArrMapBindings[5], (WorkspaceContainer) objArrMapBindings[0]);
        this.f16534r = -1L;
        this.f16522e.setTag(null);
        this.f16523h.setTag(null);
        this.f16524i.setTag(null);
        this.f16525j.setTag(null);
        setContainedBinding(this.f16526k);
        this.f16527l.setTag(null);
        setRootTag(view);
        this.f16532p = new s(1, 7, this);
        this.f16533q = new s(2, 7, this);
        invalidateAll();
    }

    @Override // nf.a
    public final void _internalCallbackOnClick(int i6, View view) {
        if (i6 != 1) {
            if (i6 != 2) {
                return;
            }
            WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel = this.f16529n;
            if (workspaceFastRecyclerViewModel != null) {
                workspaceFastRecyclerViewModel.e(workspaceFastRecyclerViewModel.f7553v);
                return;
            }
            return;
        }
        WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel2 = this.f16529n;
        if (workspaceFastRecyclerViewModel2 != null) {
            workspaceFastRecyclerViewModel2.getClass();
            gi.k.m(view, "view");
            int iIntValue = workspaceFastRecyclerViewModel2.getDefaultRank().getValue().intValue();
            StateFlow stateFlow = workspaceFastRecyclerViewModel2.f7551t;
            if (iIntValue != ((Number) stateFlow.getValue()).intValue()) {
                view.announceForAccessibility(workspaceFastRecyclerViewModel2.f7538e.getString(com.sec.android.app.launcher.R.string.selected));
            }
            workspaceFastRecyclerViewModel2.e(((Number) stateFlow.getValue()).intValue());
        }
    }

    @Override // kf.m
    public final void c(WorkspaceViewModel workspaceViewModel) {
        this.f16528m = workspaceViewModel;
        synchronized (this) {
            this.f16534r |= QuickStepContract.SYSUI_STATE_DIALOG_SHOWING;
        }
        notifyPropertyChanged(65);
        super.requestRebind();
    }

    @Override // kf.m
    public final void d(WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel) {
        this.f16529n = workspaceFastRecyclerViewModel;
        synchronized (this) {
            this.f16534r |= QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
        }
        notifyPropertyChanged(72);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0171  */
    /* JADX WARN: Code duplicated, block: B:101:0x0182  */
    /* JADX WARN: Code duplicated, block: B:106:0x01d3  */
    /* JADX WARN: Code duplicated, block: B:110:0x01ed A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:111:0x01ef  */
    /* JADX WARN: Code duplicated, block: B:112:0x01f6  */
    /* JADX WARN: Code duplicated, block: B:115:0x0203  */
    /* JADX WARN: Code duplicated, block: B:116:0x020a  */
    /* JADX WARN: Code duplicated, block: B:118:0x0211  */
    /* JADX WARN: Code duplicated, block: B:121:0x021e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:122:0x0220  */
    /* JADX WARN: Code duplicated, block: B:123:0x0225  */
    /* JADX WARN: Code duplicated, block: B:126:0x0230  */
    /* JADX WARN: Code duplicated, block: B:127:0x0237  */
    /* JADX WARN: Code duplicated, block: B:129:0x023e  */
    /* JADX WARN: Code duplicated, block: B:132:0x0249 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:133:0x024b  */
    /* JADX WARN: Code duplicated, block: B:134:0x0250  */
    /* JADX WARN: Code duplicated, block: B:137:0x025b  */
    /* JADX WARN: Code duplicated, block: B:138:0x0262  */
    /* JADX WARN: Code duplicated, block: B:140:0x0269  */
    /* JADX WARN: Code duplicated, block: B:143:0x0274 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:144:0x0276  */
    /* JADX WARN: Code duplicated, block: B:145:0x027b  */
    /* JADX WARN: Code duplicated, block: B:148:0x0286  */
    /* JADX WARN: Code duplicated, block: B:150:0x0295  */
    /* JADX WARN: Code duplicated, block: B:152:0x02c2  */
    /* JADX WARN: Code duplicated, block: B:155:0x02ec  */
    /* JADX WARN: Code duplicated, block: B:157:0x02f8  */
    /* JADX WARN: Code duplicated, block: B:158:0x02fe  */
    /* JADX WARN: Code duplicated, block: B:166:0x031e  */
    /* JADX WARN: Code duplicated, block: B:169:0x0332  */
    /* JADX WARN: Code duplicated, block: B:16:0x003c  */
    /* JADX WARN: Code duplicated, block: B:177:0x0394  */
    /* JADX WARN: Code duplicated, block: B:180:0x03a1  */
    /* JADX WARN: Code duplicated, block: B:188:0x03cc  */
    /* JADX WARN: Code duplicated, block: B:191:0x03f4  */
    /* JADX WARN: Code duplicated, block: B:194:0x0408  */
    /* JADX WARN: Code duplicated, block: B:202:0x0430  */
    /* JADX WARN: Code duplicated, block: B:204:0x0438  */
    /* JADX WARN: Code duplicated, block: B:205:0x0440  */
    /* JADX WARN: Code duplicated, block: B:47:0x00ba  */
    /* JADX WARN: Code duplicated, block: B:49:0x00c0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:50:0x00c2  */
    /* JADX WARN: Code duplicated, block: B:51:0x00c5  */
    /* JADX WARN: Code duplicated, block: B:54:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:55:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:57:0x00da  */
    /* JADX WARN: Code duplicated, block: B:60:0x00e1 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:61:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:62:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:65:0x00ee  */
    /* JADX WARN: Code duplicated, block: B:66:0x00f5  */
    /* JADX WARN: Code duplicated, block: B:68:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:71:0x0103 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:72:0x0105  */
    /* JADX WARN: Code duplicated, block: B:73:0x0108  */
    /* JADX WARN: Code duplicated, block: B:76:0x0110  */
    /* JADX WARN: Code duplicated, block: B:77:0x0117  */
    /* JADX WARN: Code duplicated, block: B:79:0x011e  */
    /* JADX WARN: Code duplicated, block: B:82:0x0125 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:83:0x0127  */
    /* JADX WARN: Code duplicated, block: B:84:0x012e  */
    /* JADX WARN: Code duplicated, block: B:87:0x0137  */
    /* JADX WARN: Code duplicated, block: B:88:0x013e  */
    /* JADX WARN: Code duplicated, block: B:90:0x0142  */
    /* JADX WARN: Code duplicated, block: B:91:0x0145  */
    /* JADX WARN: Code duplicated, block: B:94:0x014c  */
    /* JADX WARN: Code duplicated, block: B:95:0x015d  */
    /* JADX WARN: Code duplicated, block: B:97:0x0166  */
    /* JADX WARN: Code duplicated, block: B:98:0x016d  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        String str;
        float fSafeUnbox;
        float fSafeUnbox2;
        int i10;
        int i11;
        int i12;
        int i13;
        float f10;
        int i14;
        int i15;
        int i16;
        int iIntValue;
        long j11;
        int i17;
        int i18;
        int i19;
        int i20;
        float f11;
        float f12;
        float f13;
        float f14;
        float f15;
        WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel;
        int i21;
        int i22;
        float fSafeUnbox3;
        int iSafeUnbox;
        float fSafeUnbox4;
        int i23;
        int i24;
        int i25;
        int i26;
        int iIntValue2;
        int iA;
        int iC;
        int i27;
        int iB;
        int i28;
        float fSafeUnbox5;
        float fSafeUnbox6;
        float fSafeUnbox7;
        float fSafeUnbox8;
        MutableStateFlow mutableStateFlow;
        MutableStateFlow mutableStateFlow2;
        Float f16;
        MutableStateFlow mutableStateFlow3;
        Float f17;
        MutableLiveData mutableLiveData;
        Float f18;
        lf.s sVar;
        StateFlow stateFlowW;
        r rVar;
        StateFlow stateFlow;
        int iG;
        int iH;
        int iF;
        int i29;
        lf.b bVar;
        int iD;
        int iE;
        int iC2;
        int iF2;
        MutableStateFlow mutableStateFlow4;
        Float f19;
        MutableStateFlow mutableStateFlow5;
        Integer num;
        MutableStateFlow mutableStateFlow6;
        Float f20;
        synchronized (this) {
            j10 = this.f16534r;
            this.f16534r = 0L;
        }
        WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel2 = this.f16529n;
        WorkspaceViewModel workspaceViewModel = this.f16528m;
        if ((74820 & j10) != 0) {
            if ((j10 & 73732) == 0) {
                str = null;
            } else {
                MutableLiveData mutableLiveData2 = workspaceFastRecyclerViewModel2 != null ? workspaceFastRecyclerViewModel2.f7550s : null;
                updateLiveDataRegistration(2, mutableLiveData2);
                if (mutableLiveData2 != null) {
                    str = (String) mutableLiveData2.getValue();
                } else {
                    str = null;
                }
            }
            if ((j10 & 73792) != 0) {
                MutableLiveData mutableLiveData3 = workspaceFastRecyclerViewModel2 != null ? workspaceFastRecyclerViewModel2.f7546o : null;
                updateLiveDataRegistration(6, mutableLiveData3);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData3 != null ? (Float) mutableLiveData3.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            i6 = ((j10 & 73728) == 0 || workspaceFastRecyclerViewModel2 == null) ? 0 : workspaceFastRecyclerViewModel2.f7544m;
            if ((j10 & 74752) != 0) {
                MutableLiveData mutableLiveData4 = workspaceFastRecyclerViewModel2 != null ? workspaceFastRecyclerViewModel2.f7548q : null;
                updateLiveDataRegistration(10, mutableLiveData4);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData4 != null ? (Float) mutableLiveData4.getValue() : null);
            }
            if ((105275 & j10) != 0) {
                if ((j10 & 98305) != 0) {
                    if (workspaceViewModel != null) {
                        mutableStateFlow6 = workspaceViewModel.f7622u0;
                    } else {
                        mutableStateFlow6 = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 0, mutableStateFlow6);
                    if (mutableStateFlow6 != null) {
                        f20 = (Float) mutableStateFlow6.getValue();
                    } else {
                        f20 = null;
                    }
                    fSafeUnbox3 = ViewDataBinding.safeUnbox(f20);
                } else {
                    fSafeUnbox3 = 0.0f;
                }
                if ((j10 & 98306) != 0) {
                    if (workspaceViewModel != null) {
                        mutableStateFlow5 = workspaceViewModel.K0;
                    } else {
                        mutableStateFlow5 = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 1, mutableStateFlow5);
                    if (mutableStateFlow5 != null) {
                        num = (Integer) mutableStateFlow5.getValue();
                    } else {
                        num = null;
                    }
                    iSafeUnbox = ViewDataBinding.safeUnbox(num);
                } else {
                    iSafeUnbox = 0;
                }
                if ((j10 & 98312) != 0) {
                    if (workspaceViewModel != null) {
                        mutableStateFlow4 = workspaceViewModel.f7616s0;
                    } else {
                        mutableStateFlow4 = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 3, mutableStateFlow4);
                    if (mutableStateFlow4 != null) {
                        f19 = (Float) mutableStateFlow4.getValue();
                    } else {
                        f19 = null;
                    }
                    fSafeUnbox4 = ViewDataBinding.safeUnbox(f19);
                } else {
                    fSafeUnbox4 = 0.0f;
                }
                if ((j10 & 98352) != 0) {
                    if (workspaceViewModel != null) {
                        stateFlowW = workspaceViewModel.W();
                        sVar = workspaceViewModel.X;
                    } else {
                        sVar = null;
                        stateFlowW = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 5, stateFlowW);
                    if (stateFlowW != null) {
                        rVar = (r) stateFlowW.getValue();
                    } else {
                        rVar = null;
                    }
                    if (sVar != null) {
                        stateFlow = sVar.f17051o;
                    } else {
                        stateFlow = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 4, stateFlow);
                    if (rVar != null) {
                        iG = rVar.g();
                        iH = rVar.h();
                        iF = rVar.f();
                        i29 = rVar.i();
                    } else {
                        iG = 0;
                        iH = 0;
                        iF = 0;
                        i29 = 0;
                    }
                    if (stateFlow != null) {
                        bVar = (lf.b) stateFlow.getValue();
                    } else {
                        bVar = null;
                    }
                    if (bVar != null) {
                        iE = bVar.e();
                        iC2 = bVar.c();
                        iF2 = bVar.f();
                        iD = bVar.d();
                    } else {
                        iD = 0;
                        iE = 0;
                        iC2 = 0;
                        iF2 = 0;
                    }
                    i24 = iH + iE;
                    i25 = iF + iC2;
                    i26 = i29 + iF2;
                    i23 = iG + iD;
                    if ((j10 & 98336) == 0 && rVar != null) {
                        int iS = rVar.S();
                        iC = rVar.C();
                        iIntValue = ((Number) rVar.D.getValue()).intValue();
                        i27 = iS;
                        int iIntValue3 = ((Number) rVar.f17012f.getValue()).intValue();
                        iB = rVar.b();
                        i28 = iIntValue3;
                        iIntValue2 = ((Number) rVar.f17022k0.getValue()).intValue();
                        iA = rVar.a();
                    }
                    if ((j10 & 98560) != 0) {
                        if (workspaceViewModel != null) {
                            mutableLiveData = workspaceViewModel.G0;
                        } else {
                            mutableLiveData = null;
                        }
                        updateLiveDataRegistration(8, mutableLiveData);
                        if (mutableLiveData != null) {
                            f18 = (Float) mutableLiveData.getValue();
                        } else {
                            f18 = null;
                        }
                        fSafeUnbox5 = ViewDataBinding.safeUnbox(f18);
                    } else {
                        iIntValue2 = iIntValue2;
                        iA = iA;
                        fSafeUnbox5 = 0.0f;
                    }
                    if ((j10 & 98816) != 0) {
                        if (workspaceViewModel != null) {
                            mutableStateFlow3 = workspaceViewModel.I0;
                        } else {
                            mutableStateFlow3 = null;
                        }
                        ViewDataBindingKtx.updateStateFlowRegistration(this, 9, mutableStateFlow3);
                        if (mutableStateFlow3 != null) {
                            f17 = (Float) mutableStateFlow3.getValue();
                        } else {
                            f17 = null;
                        }
                        fSafeUnbox6 = ViewDataBinding.safeUnbox(f17);
                    } else {
                        fSafeUnbox5 = fSafeUnbox5;
                        fSafeUnbox6 = 0.0f;
                    }
                    if ((j10 & 100352) != 0) {
                        if (workspaceViewModel != null) {
                            mutableStateFlow2 = workspaceViewModel.f7604o0;
                        } else {
                            mutableStateFlow2 = null;
                        }
                        ViewDataBindingKtx.updateStateFlowRegistration(this, 11, mutableStateFlow2);
                        if (mutableStateFlow2 != null) {
                            f16 = (Float) mutableStateFlow2.getValue();
                        } else {
                            f16 = null;
                        }
                        fSafeUnbox7 = ViewDataBinding.safeUnbox(f16);
                    } else {
                        fSafeUnbox6 = fSafeUnbox6;
                        fSafeUnbox7 = 0.0f;
                    }
                    if ((j10 & 102400) != 0) {
                        if (workspaceViewModel != null) {
                            mutableStateFlow = workspaceViewModel.B0;
                        } else {
                            mutableStateFlow = null;
                        }
                        ViewDataBindingKtx.updateStateFlowRegistration(this, 12, mutableStateFlow);
                        fSafeUnbox8 = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Float) mutableStateFlow.getValue() : null);
                    } else {
                        fSafeUnbox7 = fSafeUnbox7;
                        fSafeUnbox8 = 0.0f;
                    }
                    i12 = iSafeUnbox;
                    f11 = fSafeUnbox4;
                    f14 = fSafeUnbox3;
                    i18 = i23;
                    f15 = fSafeUnbox8;
                    i15 = iC;
                    i17 = i24;
                    i20 = i25;
                    i19 = i26;
                    i16 = i27;
                    i11 = iB;
                    i10 = i28;
                    i14 = iIntValue2;
                    i13 = iA;
                    f13 = fSafeUnbox5;
                    f12 = fSafeUnbox7;
                    j11 = 73792;
                    f10 = fSafeUnbox6;
                } else {
                    i23 = 0;
                    i24 = 0;
                    i25 = 0;
                    i26 = 0;
                }
                iIntValue2 = 0;
                iA = 0;
                iIntValue = 0;
                iC = 0;
                i27 = 0;
                iB = 0;
                i28 = 0;
                if ((j10 & 98560) != 0) {
                    if (workspaceViewModel != null) {
                        mutableLiveData = workspaceViewModel.G0;
                    } else {
                        mutableLiveData = null;
                    }
                    updateLiveDataRegistration(8, mutableLiveData);
                    if (mutableLiveData != null) {
                        f18 = (Float) mutableLiveData.getValue();
                    } else {
                        f18 = null;
                    }
                    fSafeUnbox5 = ViewDataBinding.safeUnbox(f18);
                } else {
                    iIntValue2 = iIntValue2;
                    iA = iA;
                    fSafeUnbox5 = 0.0f;
                }
                if ((j10 & 98816) != 0) {
                    if (workspaceViewModel != null) {
                        mutableStateFlow3 = workspaceViewModel.I0;
                    } else {
                        mutableStateFlow3 = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 9, mutableStateFlow3);
                    if (mutableStateFlow3 != null) {
                        f17 = (Float) mutableStateFlow3.getValue();
                    } else {
                        f17 = null;
                    }
                    fSafeUnbox6 = ViewDataBinding.safeUnbox(f17);
                } else {
                    fSafeUnbox5 = fSafeUnbox5;
                    fSafeUnbox6 = 0.0f;
                }
                if ((j10 & 100352) != 0) {
                    if (workspaceViewModel != null) {
                        mutableStateFlow2 = workspaceViewModel.f7604o0;
                    } else {
                        mutableStateFlow2 = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 11, mutableStateFlow2);
                    if (mutableStateFlow2 != null) {
                        f16 = (Float) mutableStateFlow2.getValue();
                    } else {
                        f16 = null;
                    }
                    fSafeUnbox7 = ViewDataBinding.safeUnbox(f16);
                } else {
                    fSafeUnbox6 = fSafeUnbox6;
                    fSafeUnbox7 = 0.0f;
                }
                if ((j10 & 102400) != 0) {
                    if (workspaceViewModel != null) {
                        mutableStateFlow = workspaceViewModel.B0;
                    } else {
                        mutableStateFlow = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 12, mutableStateFlow);
                    fSafeUnbox8 = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Float) mutableStateFlow.getValue() : null);
                } else {
                    fSafeUnbox7 = fSafeUnbox7;
                    fSafeUnbox8 = 0.0f;
                }
                i12 = iSafeUnbox;
                f11 = fSafeUnbox4;
                f14 = fSafeUnbox3;
                i18 = i23;
                f15 = fSafeUnbox8;
                i15 = iC;
                i17 = i24;
                i20 = i25;
                i19 = i26;
                i16 = i27;
                i11 = iB;
                i10 = i28;
                i14 = iIntValue2;
                i13 = iA;
                f13 = fSafeUnbox5;
                f12 = fSafeUnbox7;
                j11 = 73792;
                f10 = fSafeUnbox6;
            } else {
                i10 = 0;
                i11 = 0;
                i12 = 0;
                i13 = 0;
                f10 = 0.0f;
                i14 = 0;
                i15 = 0;
                i16 = 0;
                iIntValue = 0;
                j11 = 73792;
                i17 = 0;
                i18 = 0;
                i19 = 0;
                i20 = 0;
                f11 = 0.0f;
                f12 = 0.0f;
                f13 = 0.0f;
                f14 = 0.0f;
                f15 = 0.0f;
            }
            if ((j10 & j11) != 0) {
                workspaceFastRecyclerViewModel = workspaceFastRecyclerViewModel2;
                i21 = i6;
                if (ViewDataBinding.getBuildSdkInt() >= 11) {
                    this.f16522e.setAlpha(fSafeUnbox);
                }
            } else {
                workspaceFastRecyclerViewModel = workspaceFastRecyclerViewModel2;
                i21 = i6;
            }
            if ((73732 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 4) {
                this.f16522e.setContentDescription(str);
            }
            if ((QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE & j10) != 0) {
                this.f16522e.setOnClickListener(this.f16532p);
                this.f16524i.setOnClickListener(this.f16533q);
            }
            if ((j10 & 98336) != 0) {
                BindingAdapters.setLayoutSize(this.f16522e, i13);
                BindingAdapters.setLayoutMarginTop(this.f16523h, iIntValue);
                BindingAdapters.setLayoutMarginLeft(this.f16523h, i10);
                BindingAdapters.setLayoutHeight(this.f16523h, i13);
                BindingAdapters.setLayoutWidth(this.f16523h, i11);
                BindingAdapters.setLayoutSize(this.f16524i, i13);
                BindingAdapters.setLayoutMarginLeft(this.f16526k.getRoot(), i10);
                BindingAdapters.setLayoutMarginBottom(this.f16526k.getRoot(), i14);
                View root = this.f16526k.getRoot();
                gi.k.m(root, "view");
                root.getLayoutParams().height = i15;
                ViewBindingAdapter.setPaddingBottom(this.f16527l, i16);
            }
            if ((j10 & 98816) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f16523h.setAlpha(f10);
            }
            if ((j10 & 98306) != 0) {
                this.f16523h.setVisibility(i12);
            }
            if ((73728 & j10) != 0) {
                this.f16524i.setVisibility(i21);
                this.f16526k.setVm(workspaceFastRecyclerViewModel);
            }
            if ((74752 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f16524i.setAlpha(fSafeUnbox2);
            }
            if ((j10 & 98352) != 0) {
                ViewBindingAdapter.setPaddingLeft(this.f16525j, i18);
                ViewBindingAdapter.setPaddingTop(this.f16525j, i19);
                ViewBindingAdapter.setPaddingRight(this.f16525j, i17);
                ViewBindingAdapter.setPaddingBottom(this.f16525j, i20);
            }
            if ((j10 & 98312) != 0) {
                WorkspaceFastRecyclerView workspaceFastRecyclerView = this.f16525j;
                gi.k.m(workspaceFastRecyclerView, "view");
                workspaceFastRecyclerView.updateViewByChildLayoutScaleChanged(f11);
            }
            if ((98304 & j10) != 0) {
                this.f16525j.setViewModel(workspaceViewModel);
            }
            if ((j10 & 100352) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f16526k.getRoot().setTranslationY(f12);
            }
            if ((j10 & 98560) != 0) {
                i22 = 11;
                if (ViewDataBinding.getBuildSdkInt() >= 11) {
                    this.f16527l.setAlpha(f13);
                }
            } else {
                i22 = 11;
            }
            if ((j10 & 98305) != 0 && ViewDataBinding.getBuildSdkInt() >= i22) {
                float f21 = f14;
                this.f16527l.setScaleX(f21);
                this.f16527l.setScaleY(f21);
            }
            if ((j10 & 102400) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f16527l.setTranslationY(f15);
            }
            ViewDataBinding.executeBindingsOn(this.f16526k);
        }
        i6 = 0;
        str = null;
        fSafeUnbox = 0.0f;
        fSafeUnbox2 = 0.0f;
        if ((105275 & j10) != 0) {
            if ((j10 & 98305) != 0) {
                if (workspaceViewModel != null) {
                    mutableStateFlow6 = workspaceViewModel.f7622u0;
                } else {
                    mutableStateFlow6 = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 0, mutableStateFlow6);
                if (mutableStateFlow6 != null) {
                    f20 = (Float) mutableStateFlow6.getValue();
                } else {
                    f20 = null;
                }
                fSafeUnbox3 = ViewDataBinding.safeUnbox(f20);
            } else {
                fSafeUnbox3 = 0.0f;
            }
            if ((j10 & 98306) != 0) {
                if (workspaceViewModel != null) {
                    mutableStateFlow5 = workspaceViewModel.K0;
                } else {
                    mutableStateFlow5 = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 1, mutableStateFlow5);
                if (mutableStateFlow5 != null) {
                    num = (Integer) mutableStateFlow5.getValue();
                } else {
                    num = null;
                }
                iSafeUnbox = ViewDataBinding.safeUnbox(num);
            } else {
                iSafeUnbox = 0;
            }
            if ((j10 & 98312) != 0) {
                if (workspaceViewModel != null) {
                    mutableStateFlow4 = workspaceViewModel.f7616s0;
                } else {
                    mutableStateFlow4 = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 3, mutableStateFlow4);
                if (mutableStateFlow4 != null) {
                    f19 = (Float) mutableStateFlow4.getValue();
                } else {
                    f19 = null;
                }
                fSafeUnbox4 = ViewDataBinding.safeUnbox(f19);
            } else {
                fSafeUnbox4 = 0.0f;
            }
            if ((j10 & 98352) != 0) {
                if (workspaceViewModel != null) {
                    stateFlowW = workspaceViewModel.W();
                    sVar = workspaceViewModel.X;
                } else {
                    sVar = null;
                    stateFlowW = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 5, stateFlowW);
                if (stateFlowW != null) {
                    rVar = (r) stateFlowW.getValue();
                } else {
                    rVar = null;
                }
                if (sVar != null) {
                    stateFlow = sVar.f17051o;
                } else {
                    stateFlow = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 4, stateFlow);
                if (rVar != null) {
                    iG = rVar.g();
                    iH = rVar.h();
                    iF = rVar.f();
                    i29 = rVar.i();
                } else {
                    iG = 0;
                    iH = 0;
                    iF = 0;
                    i29 = 0;
                }
                if (stateFlow != null) {
                    bVar = (lf.b) stateFlow.getValue();
                } else {
                    bVar = null;
                }
                if (bVar != null) {
                    iE = bVar.e();
                    iC2 = bVar.c();
                    iF2 = bVar.f();
                    iD = bVar.d();
                } else {
                    iD = 0;
                    iE = 0;
                    iC2 = 0;
                    iF2 = 0;
                }
                i24 = iH + iE;
                i25 = iF + iC2;
                i26 = i29 + iF2;
                i23 = iG + iD;
                if ((j10 & 98336) == 0) {
                }
                if ((j10 & 98560) != 0) {
                    if (workspaceViewModel != null) {
                        mutableLiveData = workspaceViewModel.G0;
                    } else {
                        mutableLiveData = null;
                    }
                    updateLiveDataRegistration(8, mutableLiveData);
                    if (mutableLiveData != null) {
                        f18 = (Float) mutableLiveData.getValue();
                    } else {
                        f18 = null;
                    }
                    fSafeUnbox5 = ViewDataBinding.safeUnbox(f18);
                } else {
                    iIntValue2 = iIntValue2;
                    iA = iA;
                    fSafeUnbox5 = 0.0f;
                }
                if ((j10 & 98816) != 0) {
                    if (workspaceViewModel != null) {
                        mutableStateFlow3 = workspaceViewModel.I0;
                    } else {
                        mutableStateFlow3 = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 9, mutableStateFlow3);
                    if (mutableStateFlow3 != null) {
                        f17 = (Float) mutableStateFlow3.getValue();
                    } else {
                        f17 = null;
                    }
                    fSafeUnbox6 = ViewDataBinding.safeUnbox(f17);
                } else {
                    fSafeUnbox5 = fSafeUnbox5;
                    fSafeUnbox6 = 0.0f;
                }
                if ((j10 & 100352) != 0) {
                    if (workspaceViewModel != null) {
                        mutableStateFlow2 = workspaceViewModel.f7604o0;
                    } else {
                        mutableStateFlow2 = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 11, mutableStateFlow2);
                    if (mutableStateFlow2 != null) {
                        f16 = (Float) mutableStateFlow2.getValue();
                    } else {
                        f16 = null;
                    }
                    fSafeUnbox7 = ViewDataBinding.safeUnbox(f16);
                } else {
                    fSafeUnbox6 = fSafeUnbox6;
                    fSafeUnbox7 = 0.0f;
                }
                if ((j10 & 102400) != 0) {
                    if (workspaceViewModel != null) {
                        mutableStateFlow = workspaceViewModel.B0;
                    } else {
                        mutableStateFlow = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 12, mutableStateFlow);
                    fSafeUnbox8 = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Float) mutableStateFlow.getValue() : null);
                } else {
                    fSafeUnbox7 = fSafeUnbox7;
                    fSafeUnbox8 = 0.0f;
                }
                i12 = iSafeUnbox;
                f11 = fSafeUnbox4;
                f14 = fSafeUnbox3;
                i18 = i23;
                f15 = fSafeUnbox8;
                i15 = iC;
                i17 = i24;
                i20 = i25;
                i19 = i26;
                i16 = i27;
                i11 = iB;
                i10 = i28;
                i14 = iIntValue2;
                i13 = iA;
                f13 = fSafeUnbox5;
                f12 = fSafeUnbox7;
                j11 = 73792;
                f10 = fSafeUnbox6;
            } else {
                i23 = 0;
                i24 = 0;
                i25 = 0;
                i26 = 0;
            }
            iIntValue2 = 0;
            iA = 0;
            iIntValue = 0;
            iC = 0;
            i27 = 0;
            iB = 0;
            i28 = 0;
            if ((j10 & 98560) != 0) {
                if (workspaceViewModel != null) {
                    mutableLiveData = workspaceViewModel.G0;
                } else {
                    mutableLiveData = null;
                }
                updateLiveDataRegistration(8, mutableLiveData);
                if (mutableLiveData != null) {
                    f18 = (Float) mutableLiveData.getValue();
                } else {
                    f18 = null;
                }
                fSafeUnbox5 = ViewDataBinding.safeUnbox(f18);
            } else {
                iIntValue2 = iIntValue2;
                iA = iA;
                fSafeUnbox5 = 0.0f;
            }
            if ((j10 & 98816) != 0) {
                if (workspaceViewModel != null) {
                    mutableStateFlow3 = workspaceViewModel.I0;
                } else {
                    mutableStateFlow3 = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 9, mutableStateFlow3);
                if (mutableStateFlow3 != null) {
                    f17 = (Float) mutableStateFlow3.getValue();
                } else {
                    f17 = null;
                }
                fSafeUnbox6 = ViewDataBinding.safeUnbox(f17);
            } else {
                fSafeUnbox5 = fSafeUnbox5;
                fSafeUnbox6 = 0.0f;
            }
            if ((j10 & 100352) != 0) {
                if (workspaceViewModel != null) {
                    mutableStateFlow2 = workspaceViewModel.f7604o0;
                } else {
                    mutableStateFlow2 = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 11, mutableStateFlow2);
                if (mutableStateFlow2 != null) {
                    f16 = (Float) mutableStateFlow2.getValue();
                } else {
                    f16 = null;
                }
                fSafeUnbox7 = ViewDataBinding.safeUnbox(f16);
            } else {
                fSafeUnbox6 = fSafeUnbox6;
                fSafeUnbox7 = 0.0f;
            }
            if ((j10 & 102400) != 0) {
                if (workspaceViewModel != null) {
                    mutableStateFlow = workspaceViewModel.B0;
                } else {
                    mutableStateFlow = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 12, mutableStateFlow);
                fSafeUnbox8 = ViewDataBinding.safeUnbox(mutableStateFlow != null ? (Float) mutableStateFlow.getValue() : null);
            } else {
                fSafeUnbox7 = fSafeUnbox7;
                fSafeUnbox8 = 0.0f;
            }
            i12 = iSafeUnbox;
            f11 = fSafeUnbox4;
            f14 = fSafeUnbox3;
            i18 = i23;
            f15 = fSafeUnbox8;
            i15 = iC;
            i17 = i24;
            i20 = i25;
            i19 = i26;
            i16 = i27;
            i11 = iB;
            i10 = i28;
            i14 = iIntValue2;
            i13 = iA;
            f13 = fSafeUnbox5;
            f12 = fSafeUnbox7;
            j11 = 73792;
            f10 = fSafeUnbox6;
        } else {
            i10 = 0;
            i11 = 0;
            i12 = 0;
            i13 = 0;
            f10 = 0.0f;
            i14 = 0;
            i15 = 0;
            i16 = 0;
            iIntValue = 0;
            j11 = 73792;
            i17 = 0;
            i18 = 0;
            i19 = 0;
            i20 = 0;
            f11 = 0.0f;
            f12 = 0.0f;
            f13 = 0.0f;
            f14 = 0.0f;
            f15 = 0.0f;
        }
        if ((j10 & j11) != 0) {
            workspaceFastRecyclerViewModel = workspaceFastRecyclerViewModel2;
            i21 = i6;
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f16522e.setAlpha(fSafeUnbox);
            }
        } else {
            workspaceFastRecyclerViewModel = workspaceFastRecyclerViewModel2;
            i21 = i6;
        }
        if ((73732 & j10) != 0) {
            this.f16522e.setContentDescription(str);
        }
        if ((QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE & j10) != 0) {
            this.f16522e.setOnClickListener(this.f16532p);
            this.f16524i.setOnClickListener(this.f16533q);
        }
        if ((j10 & 98336) != 0) {
            BindingAdapters.setLayoutSize(this.f16522e, i13);
            BindingAdapters.setLayoutMarginTop(this.f16523h, iIntValue);
            BindingAdapters.setLayoutMarginLeft(this.f16523h, i10);
            BindingAdapters.setLayoutHeight(this.f16523h, i13);
            BindingAdapters.setLayoutWidth(this.f16523h, i11);
            BindingAdapters.setLayoutSize(this.f16524i, i13);
            BindingAdapters.setLayoutMarginLeft(this.f16526k.getRoot(), i10);
            BindingAdapters.setLayoutMarginBottom(this.f16526k.getRoot(), i14);
            View root2 = this.f16526k.getRoot();
            gi.k.m(root2, "view");
            root2.getLayoutParams().height = i15;
            ViewBindingAdapter.setPaddingBottom(this.f16527l, i16);
        }
        if ((j10 & 98816) != 0) {
            this.f16523h.setAlpha(f10);
        }
        if ((j10 & 98306) != 0) {
            this.f16523h.setVisibility(i12);
        }
        if ((73728 & j10) != 0) {
            this.f16524i.setVisibility(i21);
            this.f16526k.setVm(workspaceFastRecyclerViewModel);
        }
        if ((74752 & j10) != 0) {
            this.f16524i.setAlpha(fSafeUnbox2);
        }
        if ((j10 & 98352) != 0) {
            ViewBindingAdapter.setPaddingLeft(this.f16525j, i18);
            ViewBindingAdapter.setPaddingTop(this.f16525j, i19);
            ViewBindingAdapter.setPaddingRight(this.f16525j, i17);
            ViewBindingAdapter.setPaddingBottom(this.f16525j, i20);
        }
        if ((j10 & 98312) != 0) {
            WorkspaceFastRecyclerView workspaceFastRecyclerView2 = this.f16525j;
            gi.k.m(workspaceFastRecyclerView2, "view");
            workspaceFastRecyclerView2.updateViewByChildLayoutScaleChanged(f11);
        }
        if ((98304 & j10) != 0) {
            this.f16525j.setViewModel(workspaceViewModel);
        }
        if ((j10 & 100352) != 0) {
            this.f16526k.getRoot().setTranslationY(f12);
        }
        if ((j10 & 98560) != 0) {
            i22 = 11;
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f16527l.setAlpha(f13);
            }
        } else {
            i22 = 11;
        }
        if ((j10 & 98305) != 0) {
            float f22 = f14;
            this.f16527l.setScaleX(f22);
            this.f16527l.setScaleY(f22);
        }
        if ((j10 & 102400) != 0) {
            this.f16527l.setTranslationY(f15);
        }
        ViewDataBinding.executeBindingsOn(this.f16526k);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f16534r != 0) {
                return true;
            }
            return this.f16526k.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f16534r = QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE;
        }
        this.f16526k.invalidateAll();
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
                    this.f16534r |= 1;
                    break;
                }
                return true;
            case 1:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16534r |= 2;
                    break;
                }
                return true;
            case 2:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16534r |= 4;
                    break;
                }
                return true;
            case 3:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16534r |= 8;
                    break;
                }
                return true;
            case 4:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16534r |= 16;
                    break;
                }
                return true;
            case 5:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16534r |= 32;
                    break;
                }
                return true;
            case 6:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16534r |= 64;
                    break;
                }
                return true;
            case 7:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16534r |= 128;
                    break;
                }
                return true;
            case 8:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16534r |= 256;
                    break;
                }
                return true;
            case 9:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16534r |= 512;
                    break;
                }
                return true;
            case 10:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16534r |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                    break;
                }
                return true;
            case 11:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16534r |= QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                    break;
                }
                return true;
            case 12:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f16534r |= 4096;
                    break;
                }
                return true;
            default:
                return false;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void setLifecycleOwner(LifecycleOwner lifecycleOwner) {
        super.setLifecycleOwner(lifecycleOwner);
        this.f16526k.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (72 == i6) {
            d((WorkspaceFastRecyclerViewModel) obj);
        } else if (50 == i6) {
            this.f16530o = (PageReorder) obj;
        } else {
            if (65 != i6) {
                return false;
            }
            c((WorkspaceViewModel) obj);
        }
        return true;
    }
}
