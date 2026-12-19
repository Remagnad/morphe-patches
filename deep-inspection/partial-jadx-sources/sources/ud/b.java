package ud;

import android.graphics.drawable.Drawable;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ObservableField;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewDataBindingKtx;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.LiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.google.android.material.datepicker.s;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarButtonsLayout;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarGesturesLayout;
import com.honeyspace.ui.honeypots.taskbar.presentation.TaskbarRoot;
import com.honeyspace.ui.honeypots.taskbar.presentation.TaskbarView;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import com.sec.android.app.launcher.R;
import gi.k;
import k9.c;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import t5.f;
import vd.d;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends a implements wd.a {

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final SparseIntArray f23800y;
    public final s w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public long f23801x;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray();
        f23800y = sparseIntArray;
        sparseIntArray.put(R.id.taskbar_root, 12);
        sparseIntArray.put(R.id.divider_image_view, 13);
        sparseIntArray.put(R.id.gesture_handles, 14);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public b(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 15, (ViewDataBinding.IncludedLayouts) null, f23800y);
        super(dataBindingComponent, view, (LinearLayout) objArrMapBindings[5], (ImageView) objArrMapBindings[13], (ImageView) objArrMapBindings[4], (LinearLayout) objArrMapBindings[14], (FrameLayout) objArrMapBindings[1], (FrameLayout) objArrMapBindings[2], (NavigationBarButtonsLayout) objArrMapBindings[6], (NavigationBarGesturesLayout) objArrMapBindings[9], (FrameLayout) objArrMapBindings[7], (FrameLayout) objArrMapBindings[8], (TaskbarView) objArrMapBindings[3], (View) objArrMapBindings[11], (View) objArrMapBindings[10], (TaskbarRoot) objArrMapBindings[12], (FrameLayout) objArrMapBindings[0]);
        this.f23801x = -1L;
        this.f23784e.setTag(null);
        this.f23786i.setTag(null);
        this.f23788k.setTag(null);
        this.f23789l.setTag(null);
        this.f23790m.setTag(null);
        this.f23791n.setTag(null);
        this.f23792o.setTag(null);
        this.f23793p.setTag(null);
        this.f23794q.setTag(null);
        this.f23795r.setTag(null);
        this.f23796s.setTag(null);
        this.f23798u.setTag(null);
        setRootTag(view);
        this.w = new s(1, 5, this);
        invalidateAll();
    }

    @Override // ud.a
    public final void c(TaskbarViewModel taskbarViewModel) {
        this.f23799v = taskbarViewModel;
        synchronized (this) {
            this.f23801x |= QuickStepContract.SYSUI_STATE_BACK_DISABLED;
        }
        notifyPropertyChanged(65);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:238:0x03b8 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:239:0x03ba  */
    /* JADX WARN: Code duplicated, block: B:240:0x03bf  */
    /* JADX WARN: Code duplicated, block: B:243:0x03c9  */
    /* JADX WARN: Code duplicated, block: B:244:0x03d0  */
    /* JADX WARN: Code duplicated, block: B:246:0x03d6  */
    /* JADX WARN: Code duplicated, block: B:249:0x03e1 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:250:0x03e3  */
    /* JADX WARN: Code duplicated, block: B:251:0x03ea  */
    /* JADX WARN: Code duplicated, block: B:254:0x03f6  */
    /* JADX WARN: Code duplicated, block: B:255:0x03fd  */
    /* JADX WARN: Code duplicated, block: B:258:0x0404 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:259:0x0406  */
    /* JADX WARN: Code duplicated, block: B:260:0x040b  */
    /* JADX WARN: Code duplicated, block: B:261:0x040e  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        boolean zSafeUnbox;
        int i6;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        int i22;
        Drawable drawable;
        int i23;
        int i24;
        int i25;
        int i26;
        int i27;
        int i28;
        int i29;
        int i30;
        int i31;
        boolean z2;
        boolean z3;
        int i32;
        int iSafeUnbox;
        int iSafeUnbox2;
        int iSafeUnbox3;
        int iSafeUnbox4;
        int i33;
        int i34;
        int iSafeUnbox5;
        int i35;
        int iSafeUnbox6;
        int iSafeUnbox7;
        int iSafeUnbox8;
        int iP;
        int iX;
        int iO;
        int iW;
        int iSafeUnbox9;
        int iSafeUnbox10;
        int iSafeUnbox11;
        int iSafeUnbox12;
        int iSafeUnbox13;
        int iSafeUnbox14;
        int iSafeUnbox15;
        Drawable drawableE;
        int iSafeUnbox16;
        long j11;
        StateFlow stateFlow;
        Boolean bool;
        LiveData<?> liveData;
        Integer num;
        int iSafeUnbox17;
        long j12;
        int iSafeUnbox18;
        int iSafeUnbox19;
        int i36;
        MutableStateFlow mutableStateFlowU;
        synchronized (this) {
            j10 = this.f23801x;
            this.f23801x = 0L;
        }
        TaskbarViewModel taskbarViewModel = this.f23799v;
        if ((16777215 & j10) != 0) {
            if ((j10 & 12582928) != 0) {
                StateFlow stateFlow2 = taskbarViewModel != null ? taskbarViewModel.E : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 4, stateFlow2);
                iSafeUnbox = ViewDataBinding.safeUnbox(stateFlow2 != null ? (Integer) stateFlow2.getValue() : null);
            } else {
                iSafeUnbox = 0;
            }
            if ((j10 & 12582944) != 0) {
                LiveData<?> liveData2 = taskbarViewModel != null ? taskbarViewModel.f7262s : null;
                updateLiveDataRegistration(5, liveData2);
                iSafeUnbox2 = ViewDataBinding.safeUnbox(liveData2 != null ? (Integer) liveData2.getValue() : null);
            } else {
                iSafeUnbox2 = 0;
            }
            if ((j10 & 12583936) != 0) {
                StateFlow stateFlow3 = taskbarViewModel != null ? taskbarViewModel.C : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 10, stateFlow3);
                iSafeUnbox3 = ViewDataBinding.safeUnbox(stateFlow3 != null ? (Integer) stateFlow3.getValue() : null);
            } else {
                iSafeUnbox3 = 0;
            }
            if ((j10 & 12591104) != 0) {
                ObservableField observableField = taskbarViewModel != null ? taskbarViewModel.f7245d0 : null;
                updateRegistration(13, observableField);
                iSafeUnbox4 = ViewDataBinding.safeUnbox(observableField != null ? (Integer) observableField.get() : null);
            } else {
                iSafeUnbox4 = 0;
            }
            if ((j10 & 14928847) != 0) {
                d dVar = taskbarViewModel != null ? taskbarViewModel.f7260q : null;
                if ((j10 & 12582913) != 0) {
                    MutableStateFlow mutableStateFlowG = dVar != null ? dVar.G() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 0, mutableStateFlowG);
                    iSafeUnbox7 = ViewDataBinding.safeUnbox(mutableStateFlowG != null ? (Integer) mutableStateFlowG.getValue() : null);
                } else {
                    iSafeUnbox7 = 0;
                }
                if ((j10 & 12582914) != 0) {
                    MutableStateFlow mutableStateFlowN = dVar != null ? dVar.N() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 1, mutableStateFlowN);
                    iSafeUnbox8 = ViewDataBinding.safeUnbox(mutableStateFlowN != null ? (Integer) mutableStateFlowN.getValue() : null);
                } else {
                    iSafeUnbox8 = 0;
                }
                if ((j10 & 12582916) != 0) {
                    MutableStateFlow mutableStateFlowH = dVar != null ? dVar.H() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 2, mutableStateFlowH);
                    iSafeUnbox17 = ViewDataBinding.safeUnbox(mutableStateFlowH != null ? (Integer) mutableStateFlowH.getValue() : null);
                } else {
                    iSafeUnbox17 = 0;
                }
                if ((j10 & 12582920) != 0) {
                    MutableStateFlow mutableStateFlowM = dVar != null ? dVar.M() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 3, mutableStateFlowM);
                    iSafeUnbox6 = ViewDataBinding.safeUnbox(mutableStateFlowM != null ? (Integer) mutableStateFlowM.getValue() : null);
                } else {
                    iSafeUnbox6 = 0;
                }
                if ((j10 & 12582912) == 0 || dVar == null) {
                    iP = 0;
                    iX = 0;
                    j12 = 12582976;
                    iO = 0;
                    iW = 0;
                } else {
                    iP = dVar.P();
                    iX = dVar.x();
                    iO = dVar.O();
                    iW = dVar.w();
                    j12 = 12582976;
                }
                if ((j10 & j12) != 0) {
                    MutableStateFlow mutableStateFlowS = dVar != null ? dVar.S() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 6, mutableStateFlowS);
                    iSafeUnbox9 = ViewDataBinding.safeUnbox(mutableStateFlowS != null ? (Integer) mutableStateFlowS.getValue() : null);
                } else {
                    iSafeUnbox9 = 0;
                }
                if ((j10 & 12583040) != 0) {
                    MutableStateFlow mutableStateFlowT = dVar != null ? dVar.t() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 7, mutableStateFlowT);
                    iSafeUnbox18 = ViewDataBinding.safeUnbox(mutableStateFlowT != null ? (Integer) mutableStateFlowT.getValue() : null);
                } else {
                    iSafeUnbox9 = iSafeUnbox9;
                    iSafeUnbox18 = 0;
                }
                if ((j10 & 12583168) != 0) {
                    if (dVar != null) {
                        mutableStateFlowU = dVar.u();
                        i36 = 8;
                    } else {
                        i36 = 8;
                        mutableStateFlowU = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, i36, mutableStateFlowU);
                    iSafeUnbox10 = ViewDataBinding.safeUnbox(mutableStateFlowU != null ? (Integer) mutableStateFlowU.getValue() : null);
                } else {
                    iSafeUnbox18 = iSafeUnbox18;
                    iSafeUnbox10 = 0;
                }
                if ((j10 & 12583424) != 0) {
                    MutableStateFlow mutableStateFlowQ = dVar != null ? dVar.Q() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 9, mutableStateFlowQ);
                    iSafeUnbox11 = ViewDataBinding.safeUnbox(mutableStateFlowQ != null ? (Integer) mutableStateFlowQ.getValue() : null);
                } else {
                    iSafeUnbox10 = iSafeUnbox10;
                    iSafeUnbox11 = 0;
                }
                if ((j10 & 12584960) != 0) {
                    MutableStateFlow mutableStateFlowP = dVar != null ? dVar.p() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 11, mutableStateFlowP);
                    iSafeUnbox12 = ViewDataBinding.safeUnbox(mutableStateFlowP != null ? (Integer) mutableStateFlowP.getValue() : null);
                } else {
                    iSafeUnbox11 = iSafeUnbox11;
                    iSafeUnbox12 = 0;
                }
                if ((j10 & 12599296) != 0) {
                    MutableStateFlow mutableStateFlowS2 = dVar != null ? dVar.s() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 14, mutableStateFlowS2);
                    iSafeUnbox13 = ViewDataBinding.safeUnbox(mutableStateFlowS2 != null ? (Integer) mutableStateFlowS2.getValue() : null);
                } else {
                    iSafeUnbox12 = iSafeUnbox12;
                    iSafeUnbox13 = 0;
                }
                if ((j10 & 12615680) != 0) {
                    MutableStateFlow mutableStateFlowR = dVar != null ? dVar.R() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 15, mutableStateFlowR);
                    iSafeUnbox14 = ViewDataBinding.safeUnbox(mutableStateFlowR != null ? (Integer) mutableStateFlowR.getValue() : null);
                } else {
                    iSafeUnbox13 = iSafeUnbox13;
                    iSafeUnbox14 = 0;
                }
                if ((j10 & 12648448) != 0) {
                    MutableStateFlow mutableStateFlowN2 = dVar != null ? dVar.n() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 16, mutableStateFlowN2);
                    iSafeUnbox15 = ViewDataBinding.safeUnbox(mutableStateFlowN2 != null ? (Integer) mutableStateFlowN2.getValue() : null);
                } else {
                    iSafeUnbox14 = iSafeUnbox14;
                    iSafeUnbox15 = 0;
                }
                if ((j10 & 12713984) != 0) {
                    MutableStateFlow mutableStateFlowB = dVar != null ? dVar.B() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 17, mutableStateFlowB);
                    iSafeUnbox19 = ViewDataBinding.safeUnbox(mutableStateFlowB != null ? (Integer) mutableStateFlowB.getValue() : null);
                } else {
                    iSafeUnbox15 = iSafeUnbox15;
                    iSafeUnbox19 = 0;
                }
                if ((j10 & 14680064) != 0) {
                    MutableStateFlow mutableStateFlowT2 = dVar != null ? dVar.T() : null;
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 21, mutableStateFlowT2);
                    i35 = iSafeUnbox17;
                    iSafeUnbox5 = ViewDataBinding.safeUnbox(mutableStateFlowT2 != null ? (Integer) mutableStateFlowT2.getValue() : null);
                    i34 = iSafeUnbox19;
                    i33 = iSafeUnbox18;
                } else {
                    i34 = iSafeUnbox19;
                    i35 = iSafeUnbox17;
                    i33 = iSafeUnbox18;
                    iSafeUnbox5 = 0;
                }
            } else {
                i33 = 0;
                i34 = 0;
                iSafeUnbox5 = 0;
                i35 = 0;
                iSafeUnbox6 = 0;
                iSafeUnbox7 = 0;
                iSafeUnbox8 = 0;
                iP = 0;
                iX = 0;
                iO = 0;
                iW = 0;
                iSafeUnbox9 = 0;
                iSafeUnbox10 = 0;
                iSafeUnbox11 = 0;
                iSafeUnbox12 = 0;
                iSafeUnbox13 = 0;
                iSafeUnbox14 = 0;
                iSafeUnbox15 = 0;
            }
            long j13 = j10 & 12845056;
            if (j13 != 0) {
                StateFlow stateFlow4 = taskbarViewModel != null ? taskbarViewModel.Z : null;
                ViewDataBindingKtx.updateStateFlowRegistration(this, 18, stateFlow4);
                boolean zSafeUnbox2 = ViewDataBinding.safeUnbox(stateFlow4 != null ? (Boolean) stateFlow4.getValue() : null);
                if (j13 != 0) {
                    j10 |= zSafeUnbox2 ? 536870912L : 268435456L;
                }
                drawableE = zSafeUnbox2 ? c.E(this.f23794q.getContext(), R.drawable.floating_background) : null;
                if ((j10 & 13107200) != 0) {
                    if (taskbarViewModel != null) {
                        liveData = taskbarViewModel.f7244c0;
                    } else {
                        liveData = null;
                    }
                    updateLiveDataRegistration(19, liveData);
                    if (liveData != null) {
                        num = (Integer) liveData.getValue();
                    } else {
                        num = null;
                    }
                    iSafeUnbox16 = ViewDataBinding.safeUnbox(num);
                } else {
                    drawableE = drawableE;
                    iSafeUnbox16 = 0;
                }
                j11 = j10 & 13635584;
                if (j11 != 0) {
                    if (taskbarViewModel != null) {
                        stateFlow = taskbarViewModel.f7259p;
                    } else {
                        stateFlow = null;
                    }
                    ViewDataBindingKtx.updateStateFlowRegistration(this, 20, stateFlow);
                    if (stateFlow != null) {
                        bool = (Boolean) stateFlow.getValue();
                    } else {
                        bool = null;
                    }
                    zSafeUnbox = ViewDataBinding.safeUnbox(bool);
                    if (j11 != 0) {
                        if (zSafeUnbox) {
                            j10 |= QuickStepContract.SYSUI_STATE_VOICE_INTERACTION_WINDOW_SHOWING;
                        } else {
                            j10 |= QuickStepContract.SYSUI_STATE_IMMERSIVE_MODE;
                        }
                    }
                } else {
                    iSafeUnbox16 = iSafeUnbox16;
                    iSafeUnbox = iSafeUnbox;
                    zSafeUnbox = false;
                }
                i29 = iSafeUnbox9;
                i10 = iSafeUnbox10;
                i30 = iSafeUnbox11;
                i31 = iSafeUnbox14;
                i6 = i33;
                i25 = iSafeUnbox16;
                i28 = iSafeUnbox4;
                i23 = iSafeUnbox6;
                i24 = iSafeUnbox8;
                i14 = iP;
                i19 = iO;
                i16 = iW;
                i18 = iSafeUnbox13;
                i22 = iSafeUnbox5;
                i27 = i35;
                i11 = iX;
                drawable = drawableE;
                i20 = iSafeUnbox;
                i15 = iSafeUnbox2;
                i21 = iSafeUnbox3;
                i13 = iSafeUnbox12;
                i12 = i34;
                i26 = iSafeUnbox7;
                i17 = iSafeUnbox15;
            } else {
                i33 = i33;
                i34 = i34;
            }
            if ((j10 & 13107200) != 0) {
                if (taskbarViewModel != null) {
                    liveData = taskbarViewModel.f7244c0;
                } else {
                    liveData = null;
                }
                updateLiveDataRegistration(19, liveData);
                if (liveData != null) {
                    num = (Integer) liveData.getValue();
                } else {
                    num = null;
                }
                iSafeUnbox16 = ViewDataBinding.safeUnbox(num);
            } else {
                drawableE = drawableE;
                iSafeUnbox16 = 0;
            }
            j11 = j10 & 13635584;
            if (j11 != 0) {
                if (taskbarViewModel != null) {
                    stateFlow = taskbarViewModel.f7259p;
                } else {
                    stateFlow = null;
                }
                ViewDataBindingKtx.updateStateFlowRegistration(this, 20, stateFlow);
                if (stateFlow != null) {
                    bool = (Boolean) stateFlow.getValue();
                } else {
                    bool = null;
                }
                zSafeUnbox = ViewDataBinding.safeUnbox(bool);
                if (j11 != 0) {
                    if (zSafeUnbox) {
                        j10 |= QuickStepContract.SYSUI_STATE_VOICE_INTERACTION_WINDOW_SHOWING;
                    } else {
                        j10 |= QuickStepContract.SYSUI_STATE_IMMERSIVE_MODE;
                    }
                }
            } else {
                iSafeUnbox16 = iSafeUnbox16;
                iSafeUnbox = iSafeUnbox;
                zSafeUnbox = false;
            }
            i29 = iSafeUnbox9;
            i10 = iSafeUnbox10;
            i30 = iSafeUnbox11;
            i31 = iSafeUnbox14;
            i6 = i33;
            i25 = iSafeUnbox16;
            i28 = iSafeUnbox4;
            i23 = iSafeUnbox6;
            i24 = iSafeUnbox8;
            i14 = iP;
            i19 = iO;
            i16 = iW;
            i18 = iSafeUnbox13;
            i22 = iSafeUnbox5;
            i27 = i35;
            i11 = iX;
            drawable = drawableE;
            i20 = iSafeUnbox;
            i15 = iSafeUnbox2;
            i21 = iSafeUnbox3;
            i13 = iSafeUnbox12;
            i12 = i34;
            i26 = iSafeUnbox7;
            i17 = iSafeUnbox15;
        } else {
            zSafeUnbox = false;
            i6 = 0;
            i10 = 0;
            i11 = 0;
            i12 = 0;
            i13 = 0;
            i14 = 0;
            i15 = 0;
            i16 = 0;
            i17 = 0;
            i18 = 0;
            i19 = 0;
            i20 = 0;
            i21 = 0;
            i22 = 0;
            drawable = null;
            i23 = 0;
            i24 = 0;
            i25 = 0;
            i26 = 0;
            i27 = 0;
            i28 = 0;
            i29 = 0;
            i30 = 0;
            i31 = 0;
        }
        if ((j10 & QuickStepContract.SYSUI_STATE_IMMERSIVE_MODE) != 0) {
            StateFlow stateFlow5 = taskbarViewModel != null ? taskbarViewModel.f7243b0 : null;
            ViewDataBindingKtx.updateStateFlowRegistration(this, 12, stateFlow5);
            z2 = true;
            z3 = !ViewDataBinding.safeUnbox(stateFlow5 != null ? (Boolean) stateFlow5.getValue() : null);
        } else {
            i12 = i12;
            z2 = true;
            z3 = false;
        }
        long j14 = j10 & 13635584;
        if (j14 != 0) {
            if (zSafeUnbox) {
                z3 = z2;
            }
            if (j14 != 0) {
                j10 |= z3 ? QuickStepContract.SYSUI_STATE_DEVICE_DREAMING : QuickStepContract.SYSUI_STATE_FREEFORM_ACTIVE_IN_DESKTOP_MODE;
            }
            i32 = z3 ? 0 : 8;
        } else {
            i32 = 0;
        }
        if ((j10 & 12582944) != 0) {
            this.f23784e.setVisibility(i15);
        }
        if ((j10 & 12582912) != 0) {
            f.B(this.f23784e, i16);
            f.C(this.f23784e, i16);
            f.D(i11, this.f23784e);
            f.B(this.f23794q, i19);
            f.C(this.f23794q, i14);
        }
        if ((j10 & 12583168) != 0) {
            f.D(i10, this.f23786i);
        }
        if ((j10 & 13635584) != 0) {
            this.f23786i.setVisibility(i32);
        }
        if ((j10 & 12583040) != 0) {
            ViewBindingAdapter.setPaddingTop(this.f23786i, i6);
        }
        if ((j10 & 12648448) != 0) {
            ViewBindingAdapter.setPaddingBottom(this.f23786i, i17);
        }
        if ((j10 & 12599296) != 0) {
            ViewBindingAdapter.setPaddingStart(this.f23786i, i18);
        }
        if ((j10 & 12584960) != 0) {
            ViewBindingAdapter.setPaddingEnd(this.f23786i, i13);
        }
        if ((QuickStepContract.SYSUI_STATE_BUBBLES_MANAGE_MENU_EXPANDED & j10) != 0) {
            this.f23786i.setOnClickListener(this.w);
        }
        if ((j10 & 12713984) != 0) {
            int i37 = i12;
            f.D(i37, this.f23788k);
            f.D(i37, this.f23789l);
        }
        if ((j10 & 12591104) != 0) {
            this.f23790m.setVisibility(i28);
        }
        if ((j10 & 12582916) != 0) {
            ViewBindingAdapter.setPaddingTop(this.f23790m, i27);
        }
        if ((j10 & 12582913) != 0) {
            ViewBindingAdapter.setPaddingEnd(this.f23790m, i26);
        }
        if ((j10 & 13107200) != 0) {
            this.f23791n.setVisibility(i25);
        }
        if ((j10 & 12582914) != 0) {
            int i38 = i24;
            f.D(i38, this.f23792o);
            f.D(i38, this.f23793p);
        }
        if ((12582920 & j10) != 0) {
            f.C(this.f23793p, i23);
        }
        if ((j10 & 12845056) != 0) {
            ViewBindingAdapter.setBackground(this.f23794q, drawable);
        }
        if ((14680064 & j10) != 0) {
            ViewBindingAdapter.setPaddingTop(this.f23794q, i22);
        }
        if ((12583424 & j10) != 0) {
            ViewBindingAdapter.setPaddingBottom(this.f23794q, i30);
        }
        if ((12582976 & j10) != 0) {
            ViewBindingAdapter.setPaddingStart(this.f23794q, i29);
        }
        if ((12615680 & j10) != 0) {
            ViewBindingAdapter.setPaddingEnd(this.f23794q, i31);
        }
        if ((j10 & 12583936) != 0) {
            View view = this.f23795r;
            k.m(view, "view");
            view.getLayoutParams().height = i21;
        }
        if ((j10 & 12582928) != 0) {
            View view2 = this.f23796s;
            k.m(view2, "view");
            view2.getLayoutParams().height = i20;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f23801x != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f23801x = QuickStepContract.SYSUI_STATE_BUBBLES_MANAGE_MENU_EXPANDED;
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
                    this.f23801x |= 1;
                    break;
                }
                return true;
            case 1:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= 2;
                    break;
                }
                return true;
            case 2:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= 4;
                    break;
                }
                return true;
            case 3:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= 8;
                    break;
                }
                return true;
            case 4:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= 16;
                    break;
                }
                return true;
            case 5:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= 32;
                    break;
                }
                return true;
            case 6:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= 64;
                    break;
                }
                return true;
            case 7:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= 128;
                    break;
                }
                return true;
            case 8:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= 256;
                    break;
                }
                return true;
            case 9:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= 512;
                    break;
                }
                return true;
            case 10:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                    break;
                }
                return true;
            case 11:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                    break;
                }
                return true;
            case 12:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= 4096;
                    break;
                }
                return true;
            case 13:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                    break;
                }
                return true;
            case 14:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED;
                    break;
                }
                return true;
            case 15:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= QuickStepContract.SYSUI_STATE_DIALOG_SHOWING;
                    break;
                }
                return true;
            case 16:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE;
                    break;
                }
                return true;
            case 17:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= QuickStepContract.SYSUI_STATE_ALLOW_GESTURE_IGNORING_BAR_VISIBILITY;
                    break;
                }
                return true;
            case 18:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= QuickStepContract.SYSUI_STATE_IME_SHOWING;
                    break;
                }
                return true;
            case 19:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= QuickStepContract.SYSUI_STATE_MAGNIFICATION_OVERLAP;
                    break;
                }
                return true;
            case 20:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= QuickStepContract.SYSUI_STATE_IME_SWITCHER_SHOWING;
                    break;
                }
                return true;
            case 21:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f23801x |= QuickStepContract.SYSUI_STATE_DEVICE_DOZING;
                    break;
                }
                return true;
            default:
                return false;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (65 != i6) {
            return false;
        }
        c((TaskbarViewModel) obj);
        return true;
    }
}
