package ga;

import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LiveData;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.databinding.PageIndicatorBinding;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistContainer;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistFastRecyclerView;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import gi.k;
import ha.n;
import ha.q;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f12098p;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f12099o;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(5);
        f12098p = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"page_indicator", "apps_change_page_mode_button"}, new int[]{3, 4}, new int[]{R.layout.page_indicator, com.sec.android.app.launcher.R.layout.apps_change_page_mode_button});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public d(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 5, f12098p, (SparseIntArray) null);
        super(dataBindingComponent, view, (ApplistContainer) objArrMapBindings[0], (ApplistFastRecyclerView) objArrMapBindings[1], (PageIndicatorBinding) objArrMapBindings[3], (e) objArrMapBindings[4], (FrameLayout) objArrMapBindings[2]);
        this.f12099o = -1L;
        this.f12091e.setTag(null);
        this.f12092h.setTag(null);
        setContainedBinding(this.f12093i);
        setContainedBinding(this.f12094j);
        this.f12095k.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // ga.c
    public final void c(FastRecyclerViewModel fastRecyclerViewModel) {
        this.f12097m = fastRecyclerViewModel;
        synchronized (this) {
            this.f12099o |= 4096;
        }
        notifyPropertyChanged(22);
        super.requestRebind();
    }

    @Override // ga.c
    public final void d(ApplistViewModel applistViewModel) {
        this.f12096l = applistViewModel;
        synchronized (this) {
            this.f12099o |= QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
        }
        notifyPropertyChanged(65);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:115:0x01a6 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:116:0x01a8  */
    /* JADX WARN: Code duplicated, block: B:117:0x01ad  */
    /* JADX WARN: Code duplicated, block: B:120:0x01b8  */
    /* JADX WARN: Code duplicated, block: B:121:0x01bf  */
    /* JADX WARN: Code duplicated, block: B:124:0x01c7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:125:0x01c9  */
    /* JADX WARN: Code duplicated, block: B:126:0x01cd  */
    /* JADX WARN: Code duplicated, block: B:130:0x01d5  */
    /* JADX WARN: Code duplicated, block: B:131:0x01d8  */
    /* JADX WARN: Code duplicated, block: B:135:0x01e4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:136:0x01e6  */
    /* JADX WARN: Code duplicated, block: B:137:0x01eb  */
    /* JADX WARN: Code duplicated, block: B:140:0x01f4  */
    /* JADX WARN: Code duplicated, block: B:141:0x01fb  */
    /* JADX WARN: Code duplicated, block: B:143:0x01ff  */
    /* JADX WARN: Code duplicated, block: B:144:0x0202  */
    /* JADX WARN: Code duplicated, block: B:146:0x0206  */
    /* JADX WARN: Code duplicated, block: B:147:0x022d  */
    /* JADX WARN: Code duplicated, block: B:150:0x023f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:151:0x0241  */
    /* JADX WARN: Code duplicated, block: B:152:0x0246  */
    /* JADX WARN: Code duplicated, block: B:155:0x0251  */
    /* JADX WARN: Code duplicated, block: B:157:0x0278  */
    /* JADX WARN: Code duplicated, block: B:64:0x00e6 A[PHI: r2
      0x00e6: PHI (r2v8 long) = (r2v0 long), (r2v25 long) binds: [B:47:0x00b8, B:61:0x00e0] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v12, types: [ga.e] */
    /* JADX WARN: Type inference failed for: r2v3, types: [com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel] */
    /* JADX WARN: Type inference failed for: r30v1 */
    /* JADX WARN: Type inference failed for: r30v2 */
    /* JADX WARN: Type inference failed for: r6v0, types: [com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel] */
    /* JADX WARN: Type inference failed for: r6v3, types: [com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel] */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        int i6;
        int iSafeUnbox;
        int i10;
        int iJ;
        int i11;
        int i12;
        int iSafeUnbox2;
        int i13;
        int i14;
        int iSafeUnbox3;
        int iSafeUnbox4;
        int iSafeUnbox5;
        float fSafeUnbox;
        float fSafeUnbox2;
        float fSafeUnbox3;
        ?? r30;
        int iSafeUnbox6;
        float f10;
        long j11;
        long j12;
        int iIntValue;
        long j13;
        MutableLiveData mutableLiveData;
        LiveData<?> liveDataJ;
        q qVar;
        n nVar;
        MutableLiveData mutableLiveData2;
        Boolean bool;
        boolean zSafeUnbox;
        long j14;
        MutableLiveData mutableLiveData3;
        MutableLiveData mutableLiveData4;
        MutableLiveData mutableLiveData5;
        Integer numValueOf;
        n nVar2;
        q qVar2;
        n nVar3;
        synchronized (this) {
            j10 = this.f12099o;
            this.f12099o = 0L;
        }
        FastRecyclerViewModel fastRecyclerViewModel = this.f12097m;
        ?? r10 = this.f12096l;
        int i15 = 0;
        if ((28668 & j10) != 0) {
            if ((j10 & 24576) != 0) {
                iSafeUnbox5 = ViewDataBinding.safeUnbox((r10 == 0 || (qVar2 = r10.A) == null || (nVar3 = qVar2.f12997p) == null) ? null : Integer.valueOf(nVar3.z()));
            } else {
                iSafeUnbox5 = 0;
            }
            if ((j10 & 24580) != 0) {
                MutableLiveData mutableLiveData6 = r10 != 0 ? r10.E1 : null;
                updateLiveDataRegistration(2, mutableLiveData6);
                iSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData6 != null ? (Integer) mutableLiveData6.getValue() : null);
            } else {
                iSafeUnbox2 = 0;
            }
            if ((j10 & 24584) != 0) {
                if (r10 != 0) {
                    mutableLiveData5 = r10.f6650e1;
                    q qVar3 = r10.A;
                    numValueOf = (qVar3 == null || (nVar2 = qVar3.f12997p) == null) ? null : Integer.valueOf(nVar2.y());
                } else {
                    mutableLiveData5 = null;
                    numValueOf = null;
                }
                updateLiveDataRegistration(3, mutableLiveData5);
                Integer num = mutableLiveData5 != null ? (Integer) mutableLiveData5.getValue() : null;
                int iSafeUnbox7 = ViewDataBinding.safeUnbox(numValueOf);
                iSafeUnbox3 = ViewDataBinding.safeUnbox(num);
                iSafeUnbox4 = ViewDataBinding.safeUnbox(Integer.valueOf(iSafeUnbox7 + iSafeUnbox3));
            } else {
                iSafeUnbox3 = 0;
                iSafeUnbox4 = 0;
            }
            long j15 = j10 & 24592;
            if (j15 == 0) {
                i14 = 0;
            } else {
                MutableLiveData mutableLiveData7 = r10 != 0 ? r10.P0 : null;
                updateLiveDataRegistration(4, mutableLiveData7);
                boolean zSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData7 != null ? (Boolean) mutableLiveData7.getValue() : null);
                if (j15 != 0) {
                    j10 |= zSafeUnbox2 ? QuickStepContract.SYSUI_STATE_IME_SWITCHER_SHOWING : QuickStepContract.SYSUI_STATE_MAGNIFICATION_OVERLAP;
                }
                if (zSafeUnbox2) {
                    i14 = 0;
                } else {
                    i14 = 8;
                }
            }
            if ((j10 & 24736) != 0) {
                if (r10 != 0) {
                    mutableLiveData4 = r10.H1;
                    mutableLiveData3 = r10.f6645c1;
                } else {
                    mutableLiveData3 = null;
                    mutableLiveData4 = null;
                }
                updateLiveDataRegistration(5, mutableLiveData4);
                updateLiveDataRegistration(7, mutableLiveData3);
                Integer num2 = mutableLiveData4 != null ? (Integer) mutableLiveData4.getValue() : null;
                Integer num3 = mutableLiveData3 != null ? (Integer) mutableLiveData3.getValue() : null;
                int iSafeUnbox8 = ViewDataBinding.safeUnbox(num2);
                iSafeUnbox = ViewDataBinding.safeUnbox(num3);
                iSafeUnbox6 = ViewDataBinding.safeUnbox(Integer.valueOf(iSafeUnbox8 + iSafeUnbox));
            } else {
                iSafeUnbox6 = 0;
                iSafeUnbox = 0;
            }
            if ((j10 & 24640) != 0) {
                MutableLiveData mutableLiveData8 = r10 != 0 ? r10.P : null;
                updateLiveDataRegistration(6, mutableLiveData8);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData8 != null ? (Float) mutableLiveData8.getValue() : null);
            } else {
                fSafeUnbox2 = 0.0f;
            }
            long j16 = j10 & 24832;
            if (j16 != 0) {
                MutableLiveData mutableLiveData9 = r10 != 0 ? r10.f6649e0 : null;
                updateLiveDataRegistration(8, mutableLiveData9);
                fSafeUnbox3 = ViewDataBinding.safeUnbox(mutableLiveData9 != null ? (Float) mutableLiveData9.getValue() : null);
                f10 = 0.0f;
                boolean z2 = fSafeUnbox3 == 0.0f;
                if (j16 != 0) {
                    j10 |= z2 ? QuickStepContract.SYSUI_STATE_IME_SHOWING : QuickStepContract.SYSUI_STATE_ALLOW_GESTURE_IGNORING_BAR_VISIBILITY;
                }
                if (z2) {
                    j11 = 25088;
                    i15 = 4;
                }
                j12 = j10 & j11;
                if (j12 != 0) {
                    if (r10 != 0) {
                        mutableLiveData2 = r10.R0;
                    } else {
                        mutableLiveData2 = null;
                    }
                    updateLiveDataRegistration(9, mutableLiveData2);
                    if (mutableLiveData2 != null) {
                        bool = (Boolean) mutableLiveData2.getValue();
                    } else {
                        bool = null;
                    }
                    zSafeUnbox = ViewDataBinding.safeUnbox(bool);
                    if (j12 != 0) {
                        if (zSafeUnbox) {
                            j14 = QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE;
                        } else {
                            j14 = QuickStepContract.SYSUI_STATE_DIALOG_SHOWING;
                        }
                        j10 |= j14;
                    }
                    if (zSafeUnbox) {
                        i6 = 8;
                    }
                    if ((j10 & 25600) == 0) {
                        iJ = 0;
                        iIntValue = 0;
                        i13 = 0;
                        i12 = 0;
                        j13 = 26624;
                    } else {
                        if (r10 != 0) {
                            liveDataJ = r10.J();
                        } else {
                            liveDataJ = null;
                        }
                        updateLiveDataRegistration(10, liveDataJ);
                        if (liveDataJ != null) {
                            qVar = (q) liveDataJ.getValue();
                        } else {
                            qVar = null;
                        }
                        if (qVar != null) {
                            nVar = qVar.f12997p;
                        } else {
                            nVar = null;
                        }
                        if (nVar != null) {
                            i13 = nVar.i();
                            iIntValue = ((Number) nVar.f12963h.getValue()).intValue();
                            int iB = nVar.B();
                            int iK = nVar.K();
                            iJ = nVar.j();
                            j13 = 26624;
                            i12 = iB;
                            i15 = iK;
                        } else {
                            iJ = 0;
                            iIntValue = 0;
                            i13 = 0;
                            i12 = 0;
                            j13 = 26624;
                        }
                    }
                    if ((j10 & j13) != 0) {
                        if (r10 != 0) {
                            mutableLiveData = r10.f6642b0;
                        } else {
                            mutableLiveData = null;
                        }
                        updateLiveDataRegistration(11, mutableLiveData);
                        fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
                        j10 = j10;
                    } else {
                        fSafeUnbox = f10;
                    }
                    i11 = iIntValue;
                    i10 = i15;
                    r30 = r10;
                } else {
                    iSafeUnbox6 = iSafeUnbox6;
                }
                i6 = 0;
                if ((j10 & 25600) == 0) {
                    iJ = 0;
                    iIntValue = 0;
                    i13 = 0;
                    i12 = 0;
                    j13 = 26624;
                } else {
                    if (r10 != 0) {
                        liveDataJ = r10.J();
                    } else {
                        liveDataJ = null;
                    }
                    updateLiveDataRegistration(10, liveDataJ);
                    if (liveDataJ != null) {
                        qVar = (q) liveDataJ.getValue();
                    } else {
                        qVar = null;
                    }
                    if (qVar != null) {
                        nVar = qVar.f12997p;
                    } else {
                        nVar = null;
                    }
                    if (nVar != null) {
                        i13 = nVar.i();
                        iIntValue = ((Number) nVar.f12963h.getValue()).intValue();
                        int iB2 = nVar.B();
                        int iK2 = nVar.K();
                        iJ = nVar.j();
                        j13 = 26624;
                        i12 = iB2;
                        i15 = iK2;
                    } else {
                        iJ = 0;
                        iIntValue = 0;
                        i13 = 0;
                        i12 = 0;
                        j13 = 26624;
                    }
                }
                if ((j10 & j13) != 0) {
                    if (r10 != 0) {
                        mutableLiveData = r10.f6642b0;
                    } else {
                        mutableLiveData = null;
                    }
                    updateLiveDataRegistration(11, mutableLiveData);
                    fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
                    j10 = j10;
                } else {
                    fSafeUnbox = f10;
                }
                i11 = iIntValue;
                i10 = i15;
                r30 = r10;
            } else {
                f10 = 0.0f;
                fSafeUnbox3 = 0.0f;
            }
            j11 = 25088;
            j12 = j10 & j11;
            if (j12 != 0) {
                if (r10 != 0) {
                    mutableLiveData2 = r10.R0;
                } else {
                    mutableLiveData2 = null;
                }
                updateLiveDataRegistration(9, mutableLiveData2);
                if (mutableLiveData2 != null) {
                    bool = (Boolean) mutableLiveData2.getValue();
                } else {
                    bool = null;
                }
                zSafeUnbox = ViewDataBinding.safeUnbox(bool);
                if (j12 != 0) {
                    if (zSafeUnbox) {
                        j14 = QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE;
                    } else {
                        j14 = QuickStepContract.SYSUI_STATE_DIALOG_SHOWING;
                    }
                    j10 |= j14;
                }
                if (zSafeUnbox) {
                    i6 = 8;
                }
                if ((j10 & 25600) == 0) {
                    iJ = 0;
                    iIntValue = 0;
                    i13 = 0;
                    i12 = 0;
                    j13 = 26624;
                } else {
                    if (r10 != 0) {
                        liveDataJ = r10.J();
                    } else {
                        liveDataJ = null;
                    }
                    updateLiveDataRegistration(10, liveDataJ);
                    if (liveDataJ != null) {
                        qVar = (q) liveDataJ.getValue();
                    } else {
                        qVar = null;
                    }
                    if (qVar != null) {
                        nVar = qVar.f12997p;
                    } else {
                        nVar = null;
                    }
                    if (nVar != null) {
                        i13 = nVar.i();
                        iIntValue = ((Number) nVar.f12963h.getValue()).intValue();
                        int iB3 = nVar.B();
                        int iK3 = nVar.K();
                        iJ = nVar.j();
                        j13 = 26624;
                        i12 = iB3;
                        i15 = iK3;
                    } else {
                        iJ = 0;
                        iIntValue = 0;
                        i13 = 0;
                        i12 = 0;
                        j13 = 26624;
                    }
                }
                if ((j10 & j13) != 0) {
                    if (r10 != 0) {
                        mutableLiveData = r10.f6642b0;
                    } else {
                        mutableLiveData = null;
                    }
                    updateLiveDataRegistration(11, mutableLiveData);
                    fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
                    j10 = j10;
                } else {
                    fSafeUnbox = f10;
                }
                i11 = iIntValue;
                i10 = i15;
                r30 = r10;
            } else {
                iSafeUnbox6 = iSafeUnbox6;
            }
            i6 = 0;
            if ((j10 & 25600) == 0) {
                iJ = 0;
                iIntValue = 0;
                i13 = 0;
                i12 = 0;
                j13 = 26624;
            } else {
                if (r10 != 0) {
                    liveDataJ = r10.J();
                } else {
                    liveDataJ = null;
                }
                updateLiveDataRegistration(10, liveDataJ);
                if (liveDataJ != null) {
                    qVar = (q) liveDataJ.getValue();
                } else {
                    qVar = null;
                }
                if (qVar != null) {
                    nVar = qVar.f12997p;
                } else {
                    nVar = null;
                }
                if (nVar != null) {
                    i13 = nVar.i();
                    iIntValue = ((Number) nVar.f12963h.getValue()).intValue();
                    int iB4 = nVar.B();
                    int iK4 = nVar.K();
                    iJ = nVar.j();
                    j13 = 26624;
                    i12 = iB4;
                    i15 = iK4;
                } else {
                    iJ = 0;
                    iIntValue = 0;
                    i13 = 0;
                    i12 = 0;
                    j13 = 26624;
                }
            }
            if ((j10 & j13) != 0) {
                if (r10 != 0) {
                    mutableLiveData = r10.f6642b0;
                } else {
                    mutableLiveData = null;
                }
                updateLiveDataRegistration(11, mutableLiveData);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
                j10 = j10;
            } else {
                fSafeUnbox = f10;
            }
            i11 = iIntValue;
            i10 = i15;
            r30 = r10;
        } else {
            fastRecyclerViewModel = fastRecyclerViewModel;
            i6 = 0;
            iSafeUnbox = 0;
            i10 = 0;
            iJ = 0;
            i11 = 0;
            i12 = 0;
            i15 = 0;
            iSafeUnbox2 = 0;
            i13 = 0;
            i14 = 0;
            iSafeUnbox3 = 0;
            iSafeUnbox4 = 0;
            iSafeUnbox5 = 0;
            fSafeUnbox = 0.0f;
            fSafeUnbox2 = 0.0f;
            fSafeUnbox3 = 0.0f;
            r30 = r10;
            iSafeUnbox6 = 0;
        }
        if ((j10 & 24832) != 0) {
            if (ViewDataBinding.getBuildSdkInt() >= 11) {
                this.f12091e.setAlpha(fSafeUnbox3);
            }
            this.f12091e.setVisibility(i10);
        }
        if ((j10 & 25600) != 0) {
            ViewBindingAdapter.setPaddingLeft(this.f12092h, i13);
            ViewBindingAdapter.setPaddingRight(this.f12092h, iJ);
            View root = this.f12093i.getRoot();
            k.m(root, "view");
            if (root.getLayoutParams() instanceof FrameLayout.LayoutParams) {
                ViewGroup.LayoutParams layoutParams = root.getLayoutParams();
                k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
                ((FrameLayout.LayoutParams) layoutParams).setMarginStart(i11);
            }
            View root2 = this.f12093i.getRoot();
            k.m(root2, "view");
            root2.getLayoutParams().height = i12;
            View root3 = this.f12094j.getRoot();
            k.m(root3, "view");
            if (root3.getLayoutParams() instanceof FrameLayout.LayoutParams) {
                ViewGroup.LayoutParams layoutParams2 = root3.getLayoutParams();
                k.k(layoutParams2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
                ((FrameLayout.LayoutParams) layoutParams2).setMarginStart(i11);
            }
            View root4 = this.f12094j.getRoot();
            k.m(root4, "view");
            root4.getLayoutParams().height = i15;
        }
        if ((j10 & 24580) != 0) {
            ViewBindingAdapter.setPaddingTop(this.f12092h, iSafeUnbox2);
        }
        if ((j10 & 24736) != 0) {
            ViewBindingAdapter.setPaddingBottom(this.f12092h, iSafeUnbox6);
        }
        if ((24640 & j10) != 0) {
            ApplistFastRecyclerView applistFastRecyclerView = this.f12092h;
            k.m(applistFastRecyclerView, "view");
            applistFastRecyclerView.updateViewByChildLayoutScaleChanged(fSafeUnbox2);
        }
        if ((25088 & j10) != 0) {
            this.f12093i.getRoot().setVisibility(i6);
        }
        if ((26624 & j10) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
            this.f12093i.getRoot().setTranslationY(fSafeUnbox);
        }
        if ((24704 & j10) != 0) {
            s.e0(this.f12093i.getRoot(), iSafeUnbox);
        }
        if ((20480 & j10) != 0) {
            this.f12093i.setVm(fastRecyclerViewModel);
        }
        if ((24592 & j10) != 0) {
            this.f12094j.getRoot().setVisibility(i14);
        }
        if ((j10 & 24584) != 0) {
            s.e0(this.f12094j.getRoot(), iSafeUnbox3);
            s.e0(this.f12095k, iSafeUnbox4);
        }
        if ((j10 & 24576) != 0) {
            this.f12094j.c(r30);
            FrameLayout frameLayout = this.f12095k;
            k.m(frameLayout, "view");
            if (frameLayout.getLayoutParams() instanceof FrameLayout.LayoutParams) {
                ViewGroup.LayoutParams layoutParams3 = frameLayout.getLayoutParams();
                k.k(layoutParams3, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
                ((FrameLayout.LayoutParams) layoutParams3).rightMargin = iSafeUnbox5;
            }
        }
        ViewDataBinding.executeBindingsOn(this.f12093i);
        ViewDataBinding.executeBindingsOn(this.f12094j);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f12099o != 0) {
                return true;
            }
            return this.f12093i.hasPendingBindings() || this.f12094j.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f12099o = QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED;
        }
        this.f12093i.invalidateAll();
        this.f12094j.invalidateAll();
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
                    this.f12099o |= 1;
                    break;
                }
                return true;
            case 1:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12099o |= 2;
                    break;
                }
                return true;
            case 2:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12099o |= 4;
                    break;
                }
                return true;
            case 3:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12099o |= 8;
                    break;
                }
                return true;
            case 4:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12099o |= 16;
                    break;
                }
                return true;
            case 5:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12099o |= 32;
                    break;
                }
                return true;
            case 6:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12099o |= 64;
                    break;
                }
                return true;
            case 7:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12099o |= 128;
                    break;
                }
                return true;
            case 8:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12099o |= 256;
                    break;
                }
                return true;
            case 9:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12099o |= 512;
                    break;
                }
                return true;
            case 10:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12099o |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                    break;
                }
                return true;
            case 11:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f12099o |= QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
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
        this.f12093i.setLifecycleOwner(lifecycleOwner);
        this.f12094j.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (22 == i6) {
            c((FastRecyclerViewModel) obj);
        } else {
            if (65 != i6) {
                return false;
            }
            d((ApplistViewModel) obj);
        }
        return true;
    }
}
