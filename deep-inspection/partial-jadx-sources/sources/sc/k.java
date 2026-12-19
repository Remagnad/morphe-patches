package sc;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Insets;
import android.graphics.RectF;
import android.util.SparseIntArray;
import android.util.TypedValue;
import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.adapters.ViewBindingAdapter;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import com.honeyspace.ui.honeypots.recentscreen.viewmodel.RecentscreenViewModel;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends j {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final ViewDataBinding.IncludedLayouts f22457q;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f22458p;

    static {
        ViewDataBinding.IncludedLayouts includedLayouts = new ViewDataBinding.IncludedLayouts(8);
        f22457q = includedLayouts;
        includedLayouts.setIncludes(0, new String[]{"hand_off_layout"}, new int[]{7}, new int[]{R.layout.hand_off_layout});
        includedLayouts.setIncludes(1, new String[]{"search_layout", "search_layout_tablet", "more_option_layout", "more_option_layout_tablet", "fgs_button_layout"}, new int[]{2, 3, 4, 5, 6}, new int[]{R.layout.search_layout, R.layout.search_layout_tablet, R.layout.more_option_layout, R.layout.more_option_layout_tablet, R.layout.fgs_button_layout});
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public k(DataBindingComponent dataBindingComponent, View view) {
        Object[] objArrMapBindings = ViewDataBinding.mapBindings(dataBindingComponent, view, 8, f22457q, (SparseIntArray) null);
        super(dataBindingComponent, view, (a) objArrMapBindings[6], (c) objArrMapBindings[7], (e) objArrMapBindings[4], (h) objArrMapBindings[5], (FrameLayout) objArrMapBindings[0], (l) objArrMapBindings[2], (o) objArrMapBindings[3], (FrameLayout) objArrMapBindings[1]);
        this.f22458p = -1L;
        setContainedBinding(this.f22448e);
        setContainedBinding(this.f22449h);
        setContainedBinding(this.f22450i);
        setContainedBinding(this.f22451j);
        this.f22452k.setTag(null);
        setContainedBinding(this.f22453l);
        setContainedBinding(this.f22454m);
        this.f22455n.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // sc.j
    public final void c(RecentscreenViewModel recentscreenViewModel) {
        this.f22456o = recentscreenViewModel;
        synchronized (this) {
            this.f22458p |= QuickStepContract.SYSUI_STATE_IME_SWITCHER_SHOWING;
        }
        notifyPropertyChanged(67);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:100:0x01c0  */
    /* JADX WARN: Code duplicated, block: B:104:0x01d0  */
    /* JADX WARN: Code duplicated, block: B:107:0x01d9  */
    /* JADX WARN: Code duplicated, block: B:108:0x01f2  */
    /* JADX WARN: Code duplicated, block: B:110:0x01fa  */
    /* JADX WARN: Code duplicated, block: B:112:0x0207  */
    /* JADX WARN: Code duplicated, block: B:113:0x021b  */
    /* JADX WARN: Code duplicated, block: B:116:0x0236  */
    /* JADX WARN: Code duplicated, block: B:118:0x0244  */
    /* JADX WARN: Code duplicated, block: B:119:0x024d  */
    /* JADX WARN: Code duplicated, block: B:123:0x0261 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:124:0x0263  */
    /* JADX WARN: Code duplicated, block: B:125:0x0268  */
    /* JADX WARN: Code duplicated, block: B:127:0x026c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:128:0x026e  */
    /* JADX WARN: Code duplicated, block: B:129:0x0274  */
    /* JADX WARN: Code duplicated, block: B:133:0x0285 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:134:0x0287  */
    /* JADX WARN: Code duplicated, block: B:135:0x028b  */
    /* JADX WARN: Code duplicated, block: B:138:0x0294  */
    /* JADX WARN: Code duplicated, block: B:141:0x02a3 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:142:0x02a5  */
    /* JADX WARN: Code duplicated, block: B:143:0x02ac  */
    /* JADX WARN: Code duplicated, block: B:146:0x02b8  */
    /* JADX WARN: Code duplicated, block: B:147:0x02bf  */
    /* JADX WARN: Code duplicated, block: B:149:0x02c7  */
    /* JADX WARN: Code duplicated, block: B:152:0x02d3 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:153:0x02d5  */
    /* JADX WARN: Code duplicated, block: B:154:0x02da  */
    /* JADX WARN: Code duplicated, block: B:157:0x02e4  */
    /* JADX WARN: Code duplicated, block: B:158:0x02eb  */
    /* JADX WARN: Code duplicated, block: B:161:0x02f2 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:162:0x02f4  */
    /* JADX WARN: Code duplicated, block: B:163:0x02f7  */
    /* JADX WARN: Code duplicated, block: B:164:0x02fd  */
    /* JADX WARN: Code duplicated, block: B:167:0x030b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:168:0x030d  */
    /* JADX WARN: Code duplicated, block: B:169:0x0310  */
    /* JADX WARN: Code duplicated, block: B:16:0x0050  */
    /* JADX WARN: Code duplicated, block: B:172:0x0318  */
    /* JADX WARN: Code duplicated, block: B:173:0x031f  */
    /* JADX WARN: Code duplicated, block: B:176:0x032b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:177:0x032d  */
    /* JADX WARN: Code duplicated, block: B:178:0x0332  */
    /* JADX WARN: Code duplicated, block: B:181:0x033c  */
    /* JADX WARN: Code duplicated, block: B:182:0x0343  */
    /* JADX WARN: Code duplicated, block: B:186:0x0351 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:187:0x0353  */
    /* JADX WARN: Code duplicated, block: B:188:0x0358  */
    /* JADX WARN: Code duplicated, block: B:191:0x0362  */
    /* JADX WARN: Code duplicated, block: B:192:0x0369  */
    /* JADX WARN: Code duplicated, block: B:267:0x04a9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:268:0x04ab  */
    /* JADX WARN: Code duplicated, block: B:269:0x04b0  */
    /* JADX WARN: Code duplicated, block: B:272:0x04b9  */
    /* JADX WARN: Code duplicated, block: B:273:0x04c0  */
    /* JADX WARN: Code duplicated, block: B:275:0x04c8  */
    /* JADX WARN: Code duplicated, block: B:278:0x04d3 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:279:0x04d5  */
    /* JADX WARN: Code duplicated, block: B:280:0x04d7  */
    /* JADX WARN: Code duplicated, block: B:283:0x04db  */
    /* JADX WARN: Code duplicated, block: B:285:0x04de A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:286:0x04e0  */
    /* JADX WARN: Code duplicated, block: B:287:0x04e6  */
    /* JADX WARN: Code duplicated, block: B:291:0x04f5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:292:0x04f7  */
    /* JADX WARN: Code duplicated, block: B:293:0x04fb  */
    /* JADX WARN: Code duplicated, block: B:296:0x0502  */
    /* JADX WARN: Code duplicated, block: B:297:0x0504  */
    /* JADX WARN: Code duplicated, block: B:29:0x0072 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:300:0x0509  */
    /* JADX WARN: Code duplicated, block: B:301:0x050c  */
    /* JADX WARN: Code duplicated, block: B:305:0x0517  */
    /* JADX WARN: Code duplicated, block: B:308:0x053b  */
    /* JADX WARN: Code duplicated, block: B:30:0x0074  */
    /* JADX WARN: Code duplicated, block: B:311:0x0546  */
    /* JADX WARN: Code duplicated, block: B:314:0x0565  */
    /* JADX WARN: Code duplicated, block: B:317:0x0576  */
    /* JADX WARN: Code duplicated, block: B:31:0x0077  */
    /* JADX WARN: Code duplicated, block: B:320:0x05ac  */
    /* JADX WARN: Code duplicated, block: B:323:0x05b9  */
    /* JADX WARN: Code duplicated, block: B:326:0x05c4  */
    /* JADX WARN: Code duplicated, block: B:329:0x05d4  */
    /* JADX WARN: Code duplicated, block: B:334:0x05e9  */
    /* JADX WARN: Code duplicated, block: B:337:0x05f6  */
    /* JADX WARN: Code duplicated, block: B:340:0x0610  */
    /* JADX WARN: Code duplicated, block: B:343:0x0622  */
    /* JADX WARN: Code duplicated, block: B:346:0x064c  */
    /* JADX WARN: Code duplicated, block: B:34:0x007e  */
    /* JADX WARN: Code duplicated, block: B:35:0x0085  */
    /* JADX WARN: Code duplicated, block: B:38:0x008c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:39:0x008e  */
    /* JADX WARN: Code duplicated, block: B:40:0x0091  */
    /* JADX WARN: Code duplicated, block: B:43:0x0098  */
    /* JADX WARN: Code duplicated, block: B:44:0x009f  */
    /* JADX WARN: Code duplicated, block: B:46:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:47:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:50:0x00b5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:51:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:52:0x00ba  */
    /* JADX WARN: Code duplicated, block: B:55:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:56:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:59:0x00cf A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:60:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:61:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:64:0x00db  */
    /* JADX WARN: Code duplicated, block: B:65:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:67:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:70:0x00f0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:71:0x00f2  */
    /* JADX WARN: Code duplicated, block: B:72:0x00f5  */
    /* JADX WARN: Code duplicated, block: B:75:0x00fd  */
    /* JADX WARN: Code duplicated, block: B:76:0x0104  */
    /* JADX WARN: Code duplicated, block: B:79:0x010b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:80:0x010d  */
    /* JADX WARN: Code duplicated, block: B:81:0x0113  */
    /* JADX WARN: Code duplicated, block: B:85:0x011d  */
    /* JADX WARN: Code duplicated, block: B:86:0x0120 A[PHI: r2
      0x0120: PHI (r2v21 long) = (r2v0 long), (r2v37 long) binds: [B:69:0x00ee, B:83:0x011a] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:89:0x012c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:90:0x012e  */
    /* JADX WARN: Code duplicated, block: B:92:0x0145  */
    /* JADX WARN: Code duplicated, block: B:95:0x0153  */
    /* JADX WARN: Code duplicated, block: B:96:0x0165  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float f10;
        float f11;
        float f12;
        Float f13;
        int i6;
        Integer num;
        tc.a aVar;
        boolean z2;
        Float f14;
        Integer num2;
        Float f15;
        Boolean bool;
        int i10;
        Integer num3;
        int i11;
        int i12;
        int i13;
        Boolean bool2;
        boolean z3;
        MutableLiveData mutableLiveData;
        boolean zC;
        boolean z9;
        int i14;
        Boolean bool3;
        boolean zSafeUnbox;
        boolean zSafeUnbox2;
        boolean z10;
        int i15;
        int i16;
        boolean z11;
        long j11;
        int i17;
        int i18;
        boolean z12;
        long j12;
        long j13;
        MutableLiveData mutableLiveData2;
        Boolean bool4;
        Float f16;
        Boolean bool5;
        int i19;
        int i20;
        int i21;
        int i22;
        Float f17;
        float fSafeUnbox;
        long j14;
        int i23;
        int i24;
        Float f18;
        Integer num4;
        Integer num5;
        long j15;
        long j16;
        boolean z13;
        long j17;
        boolean zSafeUnbox3;
        tc.a aVar2;
        MutableLiveData mutableLiveData3;
        MutableLiveData mutableLiveData4;
        MutableLiveData mutableLiveData5;
        MutableLiveData mutableLiveData6;
        Boolean bool6;
        MutableLiveData mutableLiveData7;
        Float f19;
        long j18;
        long j19;
        mm.f fVar;
        Resources resources;
        float dimensionPixelSize;
        boolean z14;
        ModelFeature.Companion companion;
        float f20;
        boolean z15;
        MutableLiveData mutableLiveData8;
        Boolean bool7;
        boolean zSafeUnbox4;
        long j20;
        MutableLiveData mutableLiveData9;
        Float f21;
        MutableLiveData mutableLiveData10;
        MutableLiveData mutableLiveData11;
        Insets insets;
        MutableLiveData mutableLiveData12;
        synchronized (this) {
            j10 = this.f22458p;
            this.f22458p = 0L;
        }
        RecentscreenViewModel recentscreenViewModel = this.f22456o;
        float fSafeUnbox2 = 0.0f;
        if ((4147935 & j10) != 0) {
            if ((j10 & 3145729) == 0) {
                f16 = null;
            } else {
                MutableLiveData mutableLiveData13 = recentscreenViewModel != null ? recentscreenViewModel.Q : null;
                updateLiveDataRegistration(0, mutableLiveData13);
                if (mutableLiveData13 != null) {
                    f16 = (Float) mutableLiveData13.getValue();
                } else {
                    f16 = null;
                }
            }
            if ((j10 & 3145730) != 0) {
                mutableLiveData = recentscreenViewModel != null ? recentscreenViewModel.K : null;
                updateLiveDataRegistration(1, mutableLiveData);
                Boolean bool8 = mutableLiveData != null ? (Boolean) mutableLiveData.getValue() : null;
                if ((j10 & 3145736) == 0) {
                    bool5 = null;
                } else {
                    if (recentscreenViewModel != null) {
                        mutableLiveData12 = recentscreenViewModel.E;
                    } else {
                        mutableLiveData12 = null;
                    }
                    updateLiveDataRegistration(3, mutableLiveData12);
                    if (mutableLiveData12 != null) {
                        bool5 = (Boolean) mutableLiveData12.getValue();
                    } else {
                        bool5 = null;
                    }
                }
                if ((j10 & 3145744) == 0) {
                    i19 = 0;
                    i20 = 0;
                    i21 = 0;
                    i22 = 0;
                } else {
                    if (recentscreenViewModel != null) {
                        mutableLiveData11 = recentscreenViewModel.Y;
                    } else {
                        mutableLiveData11 = null;
                    }
                    updateLiveDataRegistration(4, mutableLiveData11);
                    if (mutableLiveData11 != null) {
                        insets = (Insets) mutableLiveData11.getValue();
                    } else {
                        insets = null;
                    }
                    if (insets != null) {
                        i21 = insets.right;
                        i22 = insets.top;
                        i19 = insets.bottom;
                        i20 = insets.left;
                    } else {
                        i19 = 0;
                        i20 = 0;
                        i21 = 0;
                        i22 = 0;
                    }
                }
                if ((j10 & 3145792) == 0) {
                    f17 = null;
                } else {
                    if (recentscreenViewModel != null) {
                        mutableLiveData10 = recentscreenViewModel.S;
                    } else {
                        mutableLiveData10 = null;
                    }
                    updateLiveDataRegistration(6, mutableLiveData10);
                    if (mutableLiveData10 != null) {
                        f17 = (Float) mutableLiveData10.getValue();
                    } else {
                        f17 = null;
                    }
                }
                if ((j10 & 3145856) != 0) {
                    if (recentscreenViewModel != null) {
                        mutableLiveData9 = recentscreenViewModel.f7081u;
                    } else {
                        mutableLiveData9 = null;
                    }
                    updateLiveDataRegistration(7, mutableLiveData9);
                    if (mutableLiveData9 != null) {
                        f21 = (Float) mutableLiveData9.getValue();
                    } else {
                        f21 = null;
                    }
                    fSafeUnbox = ViewDataBinding.safeUnbox(f21);
                } else {
                    fSafeUnbox = 0.0f;
                }
                j14 = j10 & 3146240;
                if (j14 == 0) {
                    i23 = 0;
                } else {
                    if (recentscreenViewModel != null) {
                        mutableLiveData8 = recentscreenViewModel.U;
                    } else {
                        mutableLiveData8 = null;
                    }
                    updateLiveDataRegistration(9, mutableLiveData8);
                    if (mutableLiveData8 != null) {
                        bool7 = (Boolean) mutableLiveData8.getValue();
                    } else {
                        bool7 = null;
                    }
                    zSafeUnbox4 = ViewDataBinding.safeUnbox(bool7);
                    if (j14 != 0) {
                        if (zSafeUnbox4) {
                            j20 = QuickStepContract.SYSUI_STATE_NAV_BAR_VIS_GONE;
                        } else {
                            j20 = QuickStepContract.SYSUI_STATE_REQUESTED_HOME_KEY;
                        }
                        j10 |= j20;
                    }
                    if (zSafeUnbox4) {
                        i23 = 0;
                    } else {
                        i23 = 8;
                    }
                }
                if ((j10 & 3145728) != 0) {
                    if (recentscreenViewModel != null) {
                        Context context = getRoot().getContext();
                        gi.k.m(context, "context");
                        resources = context.getResources();
                        if (recentscreenViewModel.c()) {
                            i24 = i23;
                            f18 = f16;
                        } else {
                            i24 = i23;
                            f18 = f16;
                            if (resources.getConfiguration().orientation == 1) {
                                TypedValue typedValue = new TypedValue();
                                resources.getValue(R.integer.fgs_button_width_ratio, typedValue, true);
                                dimensionPixelSize = typedValue.getFloat();
                            }
                            z14 = recentscreenViewModel.f7066a0;
                            Context context2 = getRoot().getContext();
                            gi.k.m(context2, "context");
                            if (!recentscreenViewModel.c() || context2.getResources().getConfiguration().orientation == 2) {
                                i14 = 1;
                            } else {
                                i14 = 2;
                            }
                            companion = ModelFeature.Companion;
                            if (companion.isTabletModel()) {
                                f20 = dimensionPixelSize;
                                fVar = new mm.f(Integer.valueOf(R.integer.hand_off_container_guideline_start_percent_tablet), Integer.valueOf(R.integer.hand_off_container_guideline_end_percent_tablet));
                                z15 = z14;
                            } else {
                                f20 = dimensionPixelSize;
                                if (companion.isFoldModel()) {
                                    z15 = z14;
                                    if (DeviceStatusSource.DefaultImpls.isMainState$default(recentscreenViewModel.f7071k, false, 1, null)) {
                                        fVar = new mm.f(Integer.valueOf(R.integer.hand_off_container_guideline_start_percent_fold_main), Integer.valueOf(R.integer.hand_off_container_guideline_end_percent_fold_main));
                                    }
                                } else {
                                    z15 = z14;
                                }
                                fVar = new mm.f(Integer.valueOf(R.integer.hand_off_container_guideline_start_percent), Integer.valueOf(R.integer.hand_off_container_guideline_end_percent));
                            }
                            z9 = z15;
                            f11 = f20;
                        }
                        WindowBounds windowBound = recentscreenViewModel.f7073m.getWindowBound(context);
                        recentscreenViewModel.Z = windowBound;
                        windowBound.update(context);
                        RecentStyler recentStyler = (RecentStyler) recentscreenViewModel.f7079s.getValue();
                        recentStyler.setRecentStyleData(recentStyler.getRecent(), ViewModelKt.getViewModelScope(recentscreenViewModel), context);
                        RectF rectF = TaskSceneExtensionKt.toRectF(recentscreenViewModel.Z.getInsets());
                        float width = (recentscreenViewModel.Z.getWidth() - rectF.left) - rectF.right;
                        dimensionPixelSize = (width - resources.getDimensionPixelSize(R.dimen.fgs_button_margin_end)) / width;
                        z14 = recentscreenViewModel.f7066a0;
                        Context context3 = getRoot().getContext();
                        gi.k.m(context3, "context");
                        if (recentscreenViewModel.c()) {
                            i14 = 1;
                        } else {
                            i14 = 1;
                        }
                        companion = ModelFeature.Companion;
                        if (companion.isTabletModel()) {
                            f20 = dimensionPixelSize;
                            fVar = new mm.f(Integer.valueOf(R.integer.hand_off_container_guideline_start_percent_tablet), Integer.valueOf(R.integer.hand_off_container_guideline_end_percent_tablet));
                            z15 = z14;
                        } else {
                            f20 = dimensionPixelSize;
                            if (companion.isFoldModel()) {
                                z15 = z14;
                                if (DeviceStatusSource.DefaultImpls.isMainState$default(recentscreenViewModel.f7071k, false, 1, null)) {
                                    fVar = new mm.f(Integer.valueOf(R.integer.hand_off_container_guideline_start_percent_fold_main), Integer.valueOf(R.integer.hand_off_container_guideline_end_percent_fold_main));
                                }
                            } else {
                                z15 = z14;
                            }
                            fVar = new mm.f(Integer.valueOf(R.integer.hand_off_container_guideline_start_percent), Integer.valueOf(R.integer.hand_off_container_guideline_end_percent));
                        }
                        z9 = z15;
                        f11 = f20;
                    } else {
                        i24 = i23;
                        f18 = f16;
                        mutableLiveData = mutableLiveData;
                        z9 = false;
                        i14 = 0;
                        f11 = 0.0f;
                        fVar = null;
                    }
                    if (fVar != null) {
                        num5 = (Integer) fVar.f17966e;
                        num4 = (Integer) fVar.f17967h;
                    }
                    j15 = j10 & 3145734;
                    if (j15 != 0) {
                        if (recentscreenViewModel != null) {
                            zC = recentscreenViewModel.c();
                        } else {
                            zC = false;
                        }
                        if (j15 != 0) {
                            if (zC) {
                                j19 = 2199023255552L;
                            } else {
                                j19 = 1099511627776L;
                            }
                            j10 |= j19;
                        }
                        z13 = !zC;
                        if ((j10 & 3145734) != 0) {
                            if (z13) {
                                j18 = QuickStepContract.SYSUI_STATE_VOICE_INTERACTION_WINDOW_SHOWING;
                            } else {
                                j18 = QuickStepContract.SYSUI_STATE_IMMERSIVE_MODE;
                            }
                            j10 |= j18;
                        }
                        j16 = 3147776;
                    } else {
                        j16 = 3147776;
                        z13 = false;
                        zC = false;
                    }
                    if ((j10 & j16) != 0) {
                        if (recentscreenViewModel != null) {
                            mutableLiveData7 = recentscreenViewModel.w;
                        } else {
                            mutableLiveData7 = null;
                        }
                        updateLiveDataRegistration(11, mutableLiveData7);
                        if (mutableLiveData7 != null) {
                            f19 = (Float) mutableLiveData7.getValue();
                        } else {
                            f19 = null;
                        }
                        fSafeUnbox2 = ViewDataBinding.safeUnbox(f19);
                    } else {
                        f11 = f11;
                        z9 = z9;
                    }
                    j17 = j10 & 3227648;
                    if (j17 != 0) {
                        if (recentscreenViewModel != null) {
                            mutableLiveData6 = recentscreenViewModel.I;
                        } else {
                            mutableLiveData6 = null;
                        }
                        updateLiveDataRegistration(14, mutableLiveData6);
                        if (mutableLiveData6 != null) {
                            bool6 = (Boolean) mutableLiveData6.getValue();
                        } else {
                            bool6 = null;
                        }
                        zSafeUnbox3 = ViewDataBinding.safeUnbox(bool6);
                        if (j17 != 0) {
                            if (zSafeUnbox3) {
                                j10 |= QuickStepContract.SYSUI_STATE_BUBBLES_MANAGE_MENU_EXPANDED;
                            } else {
                                j10 |= QuickStepContract.SYSUI_STATE_BACK_DISABLED;
                            }
                        }
                    } else {
                        i14 = i14;
                        zSafeUnbox3 = false;
                    }
                    if ((j10 & 3276800) == 0) {
                        aVar2 = null;
                    } else {
                        if (recentscreenViewModel != null) {
                            mutableLiveData5 = recentscreenViewModel.C;
                        } else {
                            mutableLiveData5 = null;
                        }
                        updateLiveDataRegistration(17, mutableLiveData5);
                        if (mutableLiveData5 != null) {
                            aVar2 = (tc.a) mutableLiveData5.getValue();
                        } else {
                            aVar2 = null;
                        }
                    }
                    if ((j10 & 3407872) != 0) {
                        if (recentscreenViewModel != null) {
                            mutableLiveData4 = recentscreenViewModel.f7084y;
                        } else {
                            mutableLiveData4 = null;
                        }
                        updateLiveDataRegistration(18, mutableLiveData4);
                        Integer num6 = mutableLiveData4 != null ? (Integer) mutableLiveData4.getValue() : null;
                        if ((j10 & 3670016) != 0) {
                            if (recentscreenViewModel != null) {
                                mutableLiveData3 = recentscreenViewModel.O;
                            } else {
                                mutableLiveData3 = null;
                            }
                            updateLiveDataRegistration(19, mutableLiveData3);
                            Float f22 = mutableLiveData3 != null ? (Float) mutableLiveData3.getValue() : null;
                            num = num6;
                            f12 = fSafeUnbox2;
                            f13 = f22;
                            i11 = i19;
                            j10 = j10;
                            z2 = zSafeUnbox3;
                            i6 = i24;
                            bool2 = bool8;
                            i12 = i21;
                            f15 = f17;
                            i10 = i20;
                            num2 = num4;
                            aVar = aVar2;
                            int i25 = i22;
                            bool = bool5;
                            f14 = f18;
                            z3 = z13;
                            i13 = i25;
                            Integer num7 = num5;
                            f10 = fSafeUnbox;
                            num3 = num7;
                        } else {
                            j10 = j10;
                        }
                        num = num6;
                        f12 = fSafeUnbox2;
                        f13 = f22;
                        i11 = i19;
                        j10 = j10;
                        z2 = zSafeUnbox3;
                        i6 = i24;
                        bool2 = bool8;
                        i12 = i21;
                        f15 = f17;
                        i10 = i20;
                        num2 = num4;
                        aVar = aVar2;
                        int i26 = i22;
                        bool = bool5;
                        f14 = f18;
                        z3 = z13;
                        i13 = i26;
                        Integer num8 = num5;
                        f10 = fSafeUnbox;
                        num3 = num8;
                    } else {
                        aVar2 = aVar2;
                    }
                    if ((j10 & 3670016) != 0) {
                        if (recentscreenViewModel != null) {
                            mutableLiveData3 = recentscreenViewModel.O;
                        } else {
                            mutableLiveData3 = null;
                        }
                        updateLiveDataRegistration(19, mutableLiveData3);
                        if (mutableLiveData3 != null) {
                        }
                        num = num6;
                        f12 = fSafeUnbox2;
                        f13 = f22;
                        i11 = i19;
                        j10 = j10;
                        z2 = zSafeUnbox3;
                        i6 = i24;
                        bool2 = bool8;
                        i12 = i21;
                        f15 = f17;
                        i10 = i20;
                        num2 = num4;
                        aVar = aVar2;
                        int i27 = i22;
                        bool = bool5;
                        f14 = f18;
                        z3 = z13;
                        i13 = i27;
                        Integer num9 = num5;
                        f10 = fSafeUnbox;
                        num3 = num9;
                    } else {
                        j10 = j10;
                    }
                    num = num6;
                    f12 = fSafeUnbox2;
                    f13 = f22;
                    i11 = i19;
                    j10 = j10;
                    z2 = zSafeUnbox3;
                    i6 = i24;
                    bool2 = bool8;
                    i12 = i21;
                    f15 = f17;
                    i10 = i20;
                    num2 = num4;
                    aVar = aVar2;
                    int i28 = i22;
                    bool = bool5;
                    f14 = f18;
                    z3 = z13;
                    i13 = i28;
                    Integer num10 = num5;
                    f10 = fSafeUnbox;
                    num3 = num10;
                } else {
                    i24 = i23;
                    f18 = f16;
                    mutableLiveData = mutableLiveData;
                    f11 = 0.0f;
                    z9 = false;
                    i14 = 0;
                }
                num4 = null;
                num5 = null;
                j15 = j10 & 3145734;
                if (j15 != 0) {
                    if (recentscreenViewModel != null) {
                        zC = recentscreenViewModel.c();
                    } else {
                        zC = false;
                    }
                    if (j15 != 0) {
                        if (zC) {
                            j19 = 2199023255552L;
                        } else {
                            j19 = 1099511627776L;
                        }
                        j10 |= j19;
                    }
                    z13 = !zC;
                    if ((j10 & 3145734) != 0) {
                        if (z13) {
                            j18 = QuickStepContract.SYSUI_STATE_VOICE_INTERACTION_WINDOW_SHOWING;
                        } else {
                            j18 = QuickStepContract.SYSUI_STATE_IMMERSIVE_MODE;
                        }
                        j10 |= j18;
                    }
                    j16 = 3147776;
                } else {
                    j16 = 3147776;
                    z13 = false;
                    zC = false;
                }
                if ((j10 & j16) != 0) {
                    if (recentscreenViewModel != null) {
                        mutableLiveData7 = recentscreenViewModel.w;
                    } else {
                        mutableLiveData7 = null;
                    }
                    updateLiveDataRegistration(11, mutableLiveData7);
                    if (mutableLiveData7 != null) {
                        f19 = (Float) mutableLiveData7.getValue();
                    } else {
                        f19 = null;
                    }
                    fSafeUnbox2 = ViewDataBinding.safeUnbox(f19);
                } else {
                    f11 = f11;
                    z9 = z9;
                }
                j17 = j10 & 3227648;
                if (j17 != 0) {
                    if (recentscreenViewModel != null) {
                        mutableLiveData6 = recentscreenViewModel.I;
                    } else {
                        mutableLiveData6 = null;
                    }
                    updateLiveDataRegistration(14, mutableLiveData6);
                    if (mutableLiveData6 != null) {
                        bool6 = (Boolean) mutableLiveData6.getValue();
                    } else {
                        bool6 = null;
                    }
                    zSafeUnbox3 = ViewDataBinding.safeUnbox(bool6);
                    if (j17 != 0) {
                        if (zSafeUnbox3) {
                            j10 |= QuickStepContract.SYSUI_STATE_BUBBLES_MANAGE_MENU_EXPANDED;
                        } else {
                            j10 |= QuickStepContract.SYSUI_STATE_BACK_DISABLED;
                        }
                    }
                } else {
                    i14 = i14;
                    zSafeUnbox3 = false;
                }
                if ((j10 & 3276800) == 0) {
                    aVar2 = null;
                } else {
                    if (recentscreenViewModel != null) {
                        mutableLiveData5 = recentscreenViewModel.C;
                    } else {
                        mutableLiveData5 = null;
                    }
                    updateLiveDataRegistration(17, mutableLiveData5);
                    if (mutableLiveData5 != null) {
                        aVar2 = (tc.a) mutableLiveData5.getValue();
                    } else {
                        aVar2 = null;
                    }
                }
                if ((j10 & 3407872) != 0) {
                    if (recentscreenViewModel != null) {
                        mutableLiveData4 = recentscreenViewModel.f7084y;
                    } else {
                        mutableLiveData4 = null;
                    }
                    updateLiveDataRegistration(18, mutableLiveData4);
                    if (mutableLiveData4 != null) {
                    }
                    if ((j10 & 3670016) != 0) {
                        if (recentscreenViewModel != null) {
                            mutableLiveData3 = recentscreenViewModel.O;
                        } else {
                            mutableLiveData3 = null;
                        }
                        updateLiveDataRegistration(19, mutableLiveData3);
                        if (mutableLiveData3 != null) {
                        }
                        num = num6;
                        f12 = fSafeUnbox2;
                        f13 = f22;
                        i11 = i19;
                        j10 = j10;
                        z2 = zSafeUnbox3;
                        i6 = i24;
                        bool2 = bool8;
                        i12 = i21;
                        f15 = f17;
                        i10 = i20;
                        num2 = num4;
                        aVar = aVar2;
                        int i29 = i22;
                        bool = bool5;
                        f14 = f18;
                        z3 = z13;
                        i13 = i29;
                        Integer num11 = num5;
                        f10 = fSafeUnbox;
                        num3 = num11;
                    } else {
                        j10 = j10;
                    }
                    num = num6;
                    f12 = fSafeUnbox2;
                    f13 = f22;
                    i11 = i19;
                    j10 = j10;
                    z2 = zSafeUnbox3;
                    i6 = i24;
                    bool2 = bool8;
                    i12 = i21;
                    f15 = f17;
                    i10 = i20;
                    num2 = num4;
                    aVar = aVar2;
                    int i210 = i22;
                    bool = bool5;
                    f14 = f18;
                    z3 = z13;
                    i13 = i210;
                    Integer num12 = num5;
                    f10 = fSafeUnbox;
                    num3 = num12;
                } else {
                    aVar2 = aVar2;
                }
                if ((j10 & 3670016) != 0) {
                    if (recentscreenViewModel != null) {
                        mutableLiveData3 = recentscreenViewModel.O;
                    } else {
                        mutableLiveData3 = null;
                    }
                    updateLiveDataRegistration(19, mutableLiveData3);
                    if (mutableLiveData3 != null) {
                    }
                    num = num6;
                    f12 = fSafeUnbox2;
                    f13 = f22;
                    i11 = i19;
                    j10 = j10;
                    z2 = zSafeUnbox3;
                    i6 = i24;
                    bool2 = bool8;
                    i12 = i21;
                    f15 = f17;
                    i10 = i20;
                    num2 = num4;
                    aVar = aVar2;
                    int i211 = i22;
                    bool = bool5;
                    f14 = f18;
                    z3 = z13;
                    i13 = i211;
                    Integer num13 = num5;
                    f10 = fSafeUnbox;
                    num3 = num13;
                } else {
                    j10 = j10;
                }
                num = num6;
                f12 = fSafeUnbox2;
                f13 = f22;
                i11 = i19;
                j10 = j10;
                z2 = zSafeUnbox3;
                i6 = i24;
                bool2 = bool8;
                i12 = i21;
                f15 = f17;
                i10 = i20;
                num2 = num4;
                aVar = aVar2;
                int i212 = i22;
                bool = bool5;
                f14 = f18;
                z3 = z13;
                i13 = i212;
                Integer num14 = num5;
                f10 = fSafeUnbox;
                num3 = num14;
            } else {
                mutableLiveData = null;
            }
            if ((j10 & 3145736) == 0) {
                bool5 = null;
            } else {
                if (recentscreenViewModel != null) {
                    mutableLiveData12 = recentscreenViewModel.E;
                } else {
                    mutableLiveData12 = null;
                }
                updateLiveDataRegistration(3, mutableLiveData12);
                if (mutableLiveData12 != null) {
                    bool5 = (Boolean) mutableLiveData12.getValue();
                } else {
                    bool5 = null;
                }
            }
            if ((j10 & 3145744) == 0) {
                i19 = 0;
                i20 = 0;
                i21 = 0;
                i22 = 0;
            } else {
                if (recentscreenViewModel != null) {
                    mutableLiveData11 = recentscreenViewModel.Y;
                } else {
                    mutableLiveData11 = null;
                }
                updateLiveDataRegistration(4, mutableLiveData11);
                if (mutableLiveData11 != null) {
                    insets = (Insets) mutableLiveData11.getValue();
                } else {
                    insets = null;
                }
                if (insets != null) {
                    i21 = insets.right;
                    i22 = insets.top;
                    i19 = insets.bottom;
                    i20 = insets.left;
                } else {
                    i19 = 0;
                    i20 = 0;
                    i21 = 0;
                    i22 = 0;
                }
            }
            if ((j10 & 3145792) == 0) {
                f17 = null;
            } else {
                if (recentscreenViewModel != null) {
                    mutableLiveData10 = recentscreenViewModel.S;
                } else {
                    mutableLiveData10 = null;
                }
                updateLiveDataRegistration(6, mutableLiveData10);
                if (mutableLiveData10 != null) {
                    f17 = (Float) mutableLiveData10.getValue();
                } else {
                    f17 = null;
                }
            }
            if ((j10 & 3145856) != 0) {
                if (recentscreenViewModel != null) {
                    mutableLiveData9 = recentscreenViewModel.f7081u;
                } else {
                    mutableLiveData9 = null;
                }
                updateLiveDataRegistration(7, mutableLiveData9);
                if (mutableLiveData9 != null) {
                    f21 = (Float) mutableLiveData9.getValue();
                } else {
                    f21 = null;
                }
                fSafeUnbox = ViewDataBinding.safeUnbox(f21);
            } else {
                fSafeUnbox = 0.0f;
            }
            j14 = j10 & 3146240;
            if (j14 == 0) {
                i23 = 0;
            } else {
                if (recentscreenViewModel != null) {
                    mutableLiveData8 = recentscreenViewModel.U;
                } else {
                    mutableLiveData8 = null;
                }
                updateLiveDataRegistration(9, mutableLiveData8);
                if (mutableLiveData8 != null) {
                    bool7 = (Boolean) mutableLiveData8.getValue();
                } else {
                    bool7 = null;
                }
                zSafeUnbox4 = ViewDataBinding.safeUnbox(bool7);
                if (j14 != 0) {
                    if (zSafeUnbox4) {
                        j20 = QuickStepContract.SYSUI_STATE_NAV_BAR_VIS_GONE;
                    } else {
                        j20 = QuickStepContract.SYSUI_STATE_REQUESTED_HOME_KEY;
                    }
                    j10 |= j20;
                }
                if (zSafeUnbox4) {
                    i23 = 0;
                } else {
                    i23 = 8;
                }
            }
            if ((j10 & 3145728) != 0) {
                if (recentscreenViewModel != null) {
                    Context context4 = getRoot().getContext();
                    gi.k.m(context4, "context");
                    resources = context4.getResources();
                    if (recentscreenViewModel.c()) {
                        i24 = i23;
                        f18 = f16;
                        if (resources.getConfiguration().orientation == 1) {
                            TypedValue typedValue2 = new TypedValue();
                            resources.getValue(R.integer.fgs_button_width_ratio, typedValue2, true);
                            dimensionPixelSize = typedValue2.getFloat();
                        }
                        z14 = recentscreenViewModel.f7066a0;
                        Context context5 = getRoot().getContext();
                        gi.k.m(context5, "context");
                        if (recentscreenViewModel.c()) {
                            i14 = 1;
                        } else {
                            i14 = 1;
                        }
                        companion = ModelFeature.Companion;
                        if (companion.isTabletModel()) {
                            f20 = dimensionPixelSize;
                            fVar = new mm.f(Integer.valueOf(R.integer.hand_off_container_guideline_start_percent_tablet), Integer.valueOf(R.integer.hand_off_container_guideline_end_percent_tablet));
                            z15 = z14;
                        } else {
                            f20 = dimensionPixelSize;
                            if (companion.isFoldModel()) {
                                z15 = z14;
                                if (DeviceStatusSource.DefaultImpls.isMainState$default(recentscreenViewModel.f7071k, false, 1, null)) {
                                    fVar = new mm.f(Integer.valueOf(R.integer.hand_off_container_guideline_start_percent_fold_main), Integer.valueOf(R.integer.hand_off_container_guideline_end_percent_fold_main));
                                }
                            } else {
                                z15 = z14;
                            }
                            fVar = new mm.f(Integer.valueOf(R.integer.hand_off_container_guideline_start_percent), Integer.valueOf(R.integer.hand_off_container_guideline_end_percent));
                        }
                        z9 = z15;
                        f11 = f20;
                    } else {
                        i24 = i23;
                        f18 = f16;
                    }
                    WindowBounds windowBound2 = recentscreenViewModel.f7073m.getWindowBound(context4);
                    recentscreenViewModel.Z = windowBound2;
                    windowBound2.update(context4);
                    RecentStyler recentStyler2 = (RecentStyler) recentscreenViewModel.f7079s.getValue();
                    recentStyler2.setRecentStyleData(recentStyler2.getRecent(), ViewModelKt.getViewModelScope(recentscreenViewModel), context4);
                    RectF rectF2 = TaskSceneExtensionKt.toRectF(recentscreenViewModel.Z.getInsets());
                    float width2 = (recentscreenViewModel.Z.getWidth() - rectF2.left) - rectF2.right;
                    dimensionPixelSize = (width2 - resources.getDimensionPixelSize(R.dimen.fgs_button_margin_end)) / width2;
                    z14 = recentscreenViewModel.f7066a0;
                    Context context6 = getRoot().getContext();
                    gi.k.m(context6, "context");
                    if (recentscreenViewModel.c()) {
                        i14 = 1;
                    } else {
                        i14 = 1;
                    }
                    companion = ModelFeature.Companion;
                    if (companion.isTabletModel()) {
                        f20 = dimensionPixelSize;
                        fVar = new mm.f(Integer.valueOf(R.integer.hand_off_container_guideline_start_percent_tablet), Integer.valueOf(R.integer.hand_off_container_guideline_end_percent_tablet));
                        z15 = z14;
                    } else {
                        f20 = dimensionPixelSize;
                        if (companion.isFoldModel()) {
                            z15 = z14;
                            if (DeviceStatusSource.DefaultImpls.isMainState$default(recentscreenViewModel.f7071k, false, 1, null)) {
                                fVar = new mm.f(Integer.valueOf(R.integer.hand_off_container_guideline_start_percent_fold_main), Integer.valueOf(R.integer.hand_off_container_guideline_end_percent_fold_main));
                            }
                        } else {
                            z15 = z14;
                        }
                        fVar = new mm.f(Integer.valueOf(R.integer.hand_off_container_guideline_start_percent), Integer.valueOf(R.integer.hand_off_container_guideline_end_percent));
                    }
                    z9 = z15;
                    f11 = f20;
                } else {
                    i24 = i23;
                    f18 = f16;
                    mutableLiveData = mutableLiveData;
                    z9 = false;
                    i14 = 0;
                    f11 = 0.0f;
                    fVar = null;
                }
                if (fVar != null) {
                    num5 = (Integer) fVar.f17966e;
                    num4 = (Integer) fVar.f17967h;
                }
                j15 = j10 & 3145734;
                if (j15 != 0) {
                    if (recentscreenViewModel != null) {
                        zC = recentscreenViewModel.c();
                    } else {
                        zC = false;
                    }
                    if (j15 != 0) {
                        if (zC) {
                            j19 = 2199023255552L;
                        } else {
                            j19 = 1099511627776L;
                        }
                        j10 |= j19;
                    }
                    z13 = !zC;
                    if ((j10 & 3145734) != 0) {
                        if (z13) {
                            j18 = QuickStepContract.SYSUI_STATE_VOICE_INTERACTION_WINDOW_SHOWING;
                        } else {
                            j18 = QuickStepContract.SYSUI_STATE_IMMERSIVE_MODE;
                        }
                        j10 |= j18;
                    }
                    j16 = 3147776;
                } else {
                    j16 = 3147776;
                    z13 = false;
                    zC = false;
                }
                if ((j10 & j16) != 0) {
                    if (recentscreenViewModel != null) {
                        mutableLiveData7 = recentscreenViewModel.w;
                    } else {
                        mutableLiveData7 = null;
                    }
                    updateLiveDataRegistration(11, mutableLiveData7);
                    if (mutableLiveData7 != null) {
                        f19 = (Float) mutableLiveData7.getValue();
                    } else {
                        f19 = null;
                    }
                    fSafeUnbox2 = ViewDataBinding.safeUnbox(f19);
                } else {
                    f11 = f11;
                    z9 = z9;
                }
                j17 = j10 & 3227648;
                if (j17 != 0) {
                    if (recentscreenViewModel != null) {
                        mutableLiveData6 = recentscreenViewModel.I;
                    } else {
                        mutableLiveData6 = null;
                    }
                    updateLiveDataRegistration(14, mutableLiveData6);
                    if (mutableLiveData6 != null) {
                        bool6 = (Boolean) mutableLiveData6.getValue();
                    } else {
                        bool6 = null;
                    }
                    zSafeUnbox3 = ViewDataBinding.safeUnbox(bool6);
                    if (j17 != 0) {
                        if (zSafeUnbox3) {
                            j10 |= QuickStepContract.SYSUI_STATE_BUBBLES_MANAGE_MENU_EXPANDED;
                        } else {
                            j10 |= QuickStepContract.SYSUI_STATE_BACK_DISABLED;
                        }
                    }
                } else {
                    i14 = i14;
                    zSafeUnbox3 = false;
                }
                if ((j10 & 3276800) == 0) {
                    aVar2 = null;
                } else {
                    if (recentscreenViewModel != null) {
                        mutableLiveData5 = recentscreenViewModel.C;
                    } else {
                        mutableLiveData5 = null;
                    }
                    updateLiveDataRegistration(17, mutableLiveData5);
                    if (mutableLiveData5 != null) {
                        aVar2 = (tc.a) mutableLiveData5.getValue();
                    } else {
                        aVar2 = null;
                    }
                }
                if ((j10 & 3407872) != 0) {
                    if (recentscreenViewModel != null) {
                        mutableLiveData4 = recentscreenViewModel.f7084y;
                    } else {
                        mutableLiveData4 = null;
                    }
                    updateLiveDataRegistration(18, mutableLiveData4);
                    if (mutableLiveData4 != null) {
                    }
                    if ((j10 & 3670016) != 0) {
                        if (recentscreenViewModel != null) {
                            mutableLiveData3 = recentscreenViewModel.O;
                        } else {
                            mutableLiveData3 = null;
                        }
                        updateLiveDataRegistration(19, mutableLiveData3);
                        if (mutableLiveData3 != null) {
                        }
                        num = num6;
                        f12 = fSafeUnbox2;
                        f13 = f22;
                        i11 = i19;
                        j10 = j10;
                        z2 = zSafeUnbox3;
                        i6 = i24;
                        bool2 = bool8;
                        i12 = i21;
                        f15 = f17;
                        i10 = i20;
                        num2 = num4;
                        aVar = aVar2;
                        int i213 = i22;
                        bool = bool5;
                        f14 = f18;
                        z3 = z13;
                        i13 = i213;
                        Integer num15 = num5;
                        f10 = fSafeUnbox;
                        num3 = num15;
                    } else {
                        j10 = j10;
                    }
                    num = num6;
                    f12 = fSafeUnbox2;
                    f13 = f22;
                    i11 = i19;
                    j10 = j10;
                    z2 = zSafeUnbox3;
                    i6 = i24;
                    bool2 = bool8;
                    i12 = i21;
                    f15 = f17;
                    i10 = i20;
                    num2 = num4;
                    aVar = aVar2;
                    int i214 = i22;
                    bool = bool5;
                    f14 = f18;
                    z3 = z13;
                    i13 = i214;
                    Integer num16 = num5;
                    f10 = fSafeUnbox;
                    num3 = num16;
                } else {
                    aVar2 = aVar2;
                }
                if ((j10 & 3670016) != 0) {
                    if (recentscreenViewModel != null) {
                        mutableLiveData3 = recentscreenViewModel.O;
                    } else {
                        mutableLiveData3 = null;
                    }
                    updateLiveDataRegistration(19, mutableLiveData3);
                    if (mutableLiveData3 != null) {
                    }
                    num = num6;
                    f12 = fSafeUnbox2;
                    f13 = f22;
                    i11 = i19;
                    j10 = j10;
                    z2 = zSafeUnbox3;
                    i6 = i24;
                    bool2 = bool8;
                    i12 = i21;
                    f15 = f17;
                    i10 = i20;
                    num2 = num4;
                    aVar = aVar2;
                    int i215 = i22;
                    bool = bool5;
                    f14 = f18;
                    z3 = z13;
                    i13 = i215;
                    Integer num17 = num5;
                    f10 = fSafeUnbox;
                    num3 = num17;
                } else {
                    j10 = j10;
                }
                num = num6;
                f12 = fSafeUnbox2;
                f13 = f22;
                i11 = i19;
                j10 = j10;
                z2 = zSafeUnbox3;
                i6 = i24;
                bool2 = bool8;
                i12 = i21;
                f15 = f17;
                i10 = i20;
                num2 = num4;
                aVar = aVar2;
                int i216 = i22;
                bool = bool5;
                f14 = f18;
                z3 = z13;
                i13 = i216;
                Integer num18 = num5;
                f10 = fSafeUnbox;
                num3 = num18;
            } else {
                i24 = i23;
                f18 = f16;
                mutableLiveData = mutableLiveData;
                f11 = 0.0f;
                z9 = false;
                i14 = 0;
            }
            num4 = null;
            num5 = null;
            j15 = j10 & 3145734;
            if (j15 != 0) {
                if (recentscreenViewModel != null) {
                    zC = recentscreenViewModel.c();
                } else {
                    zC = false;
                }
                if (j15 != 0) {
                    if (zC) {
                        j19 = 2199023255552L;
                    } else {
                        j19 = 1099511627776L;
                    }
                    j10 |= j19;
                }
                z13 = !zC;
                if ((j10 & 3145734) != 0) {
                    if (z13) {
                        j18 = QuickStepContract.SYSUI_STATE_VOICE_INTERACTION_WINDOW_SHOWING;
                    } else {
                        j18 = QuickStepContract.SYSUI_STATE_IMMERSIVE_MODE;
                    }
                    j10 |= j18;
                }
                j16 = 3147776;
            } else {
                j16 = 3147776;
                z13 = false;
                zC = false;
            }
            if ((j10 & j16) != 0) {
                if (recentscreenViewModel != null) {
                    mutableLiveData7 = recentscreenViewModel.w;
                } else {
                    mutableLiveData7 = null;
                }
                updateLiveDataRegistration(11, mutableLiveData7);
                if (mutableLiveData7 != null) {
                    f19 = (Float) mutableLiveData7.getValue();
                } else {
                    f19 = null;
                }
                fSafeUnbox2 = ViewDataBinding.safeUnbox(f19);
            } else {
                f11 = f11;
                z9 = z9;
            }
            j17 = j10 & 3227648;
            if (j17 != 0) {
                if (recentscreenViewModel != null) {
                    mutableLiveData6 = recentscreenViewModel.I;
                } else {
                    mutableLiveData6 = null;
                }
                updateLiveDataRegistration(14, mutableLiveData6);
                if (mutableLiveData6 != null) {
                    bool6 = (Boolean) mutableLiveData6.getValue();
                } else {
                    bool6 = null;
                }
                zSafeUnbox3 = ViewDataBinding.safeUnbox(bool6);
                if (j17 != 0) {
                    if (zSafeUnbox3) {
                        j10 |= QuickStepContract.SYSUI_STATE_BUBBLES_MANAGE_MENU_EXPANDED;
                    } else {
                        j10 |= QuickStepContract.SYSUI_STATE_BACK_DISABLED;
                    }
                }
            } else {
                i14 = i14;
                zSafeUnbox3 = false;
            }
            if ((j10 & 3276800) == 0) {
                aVar2 = null;
            } else {
                if (recentscreenViewModel != null) {
                    mutableLiveData5 = recentscreenViewModel.C;
                } else {
                    mutableLiveData5 = null;
                }
                updateLiveDataRegistration(17, mutableLiveData5);
                if (mutableLiveData5 != null) {
                    aVar2 = (tc.a) mutableLiveData5.getValue();
                } else {
                    aVar2 = null;
                }
            }
            if ((j10 & 3407872) != 0) {
                if (recentscreenViewModel != null) {
                    mutableLiveData4 = recentscreenViewModel.f7084y;
                } else {
                    mutableLiveData4 = null;
                }
                updateLiveDataRegistration(18, mutableLiveData4);
                if (mutableLiveData4 != null) {
                }
                if ((j10 & 3670016) != 0) {
                    if (recentscreenViewModel != null) {
                        mutableLiveData3 = recentscreenViewModel.O;
                    } else {
                        mutableLiveData3 = null;
                    }
                    updateLiveDataRegistration(19, mutableLiveData3);
                    if (mutableLiveData3 != null) {
                    }
                    num = num6;
                    f12 = fSafeUnbox2;
                    f13 = f22;
                    i11 = i19;
                    j10 = j10;
                    z2 = zSafeUnbox3;
                    i6 = i24;
                    bool2 = bool8;
                    i12 = i21;
                    f15 = f17;
                    i10 = i20;
                    num2 = num4;
                    aVar = aVar2;
                    int i217 = i22;
                    bool = bool5;
                    f14 = f18;
                    z3 = z13;
                    i13 = i217;
                    Integer num19 = num5;
                    f10 = fSafeUnbox;
                    num3 = num19;
                } else {
                    j10 = j10;
                }
                num = num6;
                f12 = fSafeUnbox2;
                f13 = f22;
                i11 = i19;
                j10 = j10;
                z2 = zSafeUnbox3;
                i6 = i24;
                bool2 = bool8;
                i12 = i21;
                f15 = f17;
                i10 = i20;
                num2 = num4;
                aVar = aVar2;
                int i218 = i22;
                bool = bool5;
                f14 = f18;
                z3 = z13;
                i13 = i218;
                Integer num110 = num5;
                f10 = fSafeUnbox;
                num3 = num110;
            } else {
                aVar2 = aVar2;
            }
            if ((j10 & 3670016) != 0) {
                if (recentscreenViewModel != null) {
                    mutableLiveData3 = recentscreenViewModel.O;
                } else {
                    mutableLiveData3 = null;
                }
                updateLiveDataRegistration(19, mutableLiveData3);
                if (mutableLiveData3 != null) {
                }
                num = num6;
                f12 = fSafeUnbox2;
                f13 = f22;
                i11 = i19;
                j10 = j10;
                z2 = zSafeUnbox3;
                i6 = i24;
                bool2 = bool8;
                i12 = i21;
                f15 = f17;
                i10 = i20;
                num2 = num4;
                aVar = aVar2;
                int i219 = i22;
                bool = bool5;
                f14 = f18;
                z3 = z13;
                i13 = i219;
                Integer num111 = num5;
                f10 = fSafeUnbox;
                num3 = num111;
            } else {
                j10 = j10;
            }
            num = num6;
            f12 = fSafeUnbox2;
            f13 = f22;
            i11 = i19;
            j10 = j10;
            z2 = zSafeUnbox3;
            i6 = i24;
            bool2 = bool8;
            i12 = i21;
            f15 = f17;
            i10 = i20;
            num2 = num4;
            aVar = aVar2;
            int i2110 = i22;
            bool = bool5;
            f14 = f18;
            z3 = z13;
            i13 = i2110;
            Integer num112 = num5;
            f10 = fSafeUnbox;
            num3 = num112;
        } else {
            f10 = 0.0f;
            f11 = 0.0f;
            f12 = 0.0f;
            f13 = null;
            i6 = 0;
            num = null;
            aVar = null;
            z2 = false;
            f14 = null;
            num2 = null;
            f15 = null;
            bool = null;
            i10 = 0;
            num3 = null;
            i11 = 0;
            i12 = 0;
            i13 = 0;
            bool2 = null;
            z3 = false;
            mutableLiveData = null;
            zC = false;
            z9 = false;
            i14 = 0;
        }
        if ((j10 & 2199056809984L) != 0) {
            MutableLiveData mutableLiveData14 = recentscreenViewModel != null ? recentscreenViewModel.K : mutableLiveData;
            updateLiveDataRegistration(1, mutableLiveData14);
            if (mutableLiveData14 != null) {
                bool2 = (Boolean) mutableLiveData14.getValue();
            }
            zSafeUnbox = ViewDataBinding.safeUnbox(bool2);
            bool3 = bool2;
        } else {
            i10 = i10;
            bool3 = bool2;
            zSafeUnbox = false;
        }
        if ((j10 & QuickStepContract.SYSUI_STATE_BUBBLES_MANAGE_MENU_EXPANDED) != 0) {
            MutableLiveData mutableLiveData15 = recentscreenViewModel != null ? recentscreenViewModel.G : null;
            updateLiveDataRegistration(16, mutableLiveData15);
            zSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData15 != null ? (Boolean) mutableLiveData15.getValue() : null);
        } else {
            zSafeUnbox = zSafeUnbox;
            i6 = i6;
            zSafeUnbox2 = false;
        }
        if ((j10 & 3227648) == 0 || !z2) {
            zSafeUnbox2 = false;
        }
        if ((j10 & 3145734) != 0) {
            z10 = z3 ? zSafeUnbox : false;
            if (!zC) {
                zSafeUnbox = false;
            }
            if ((j10 & 3145730) != 0) {
                j10 |= z10 ? QuickStepContract.SYSUI_STATE_DEVICE_DREAMING : QuickStepContract.SYSUI_STATE_FREEFORM_ACTIVE_IN_DESKTOP_MODE;
            }
            if ((j10 & 3145734) != 0) {
                j10 |= z10 ? QuickStepContract.SYSUI_STATE_STATUS_BAR_KEYGUARD_GOING_AWAY : QuickStepContract.SYSUI_STATE_NOTIFICATION_PANEL_VISIBLE;
            }
            if ((j10 & 3145730) != 0) {
                j10 |= zSafeUnbox ? 137438953472L : QuickStepContract.SYSUI_STATE_KNOX_HARD_KEY_INTENT;
            }
            if ((j10 & 3145734) != 0) {
                j10 |= zSafeUnbox ? 549755813888L : 274877906944L;
            }
            if ((j10 & 3145730) != 0) {
                i15 = z10 ? 0 : 8;
                if (!zSafeUnbox) {
                    i16 = 8;
                }
                if ((j10 & 551903297536L) != 0) {
                    if (recentscreenViewModel != null) {
                        mutableLiveData2 = recentscreenViewModel.W;
                    } else {
                        mutableLiveData2 = null;
                    }
                    updateLiveDataRegistration(2, mutableLiveData2);
                    if (mutableLiveData2 != null) {
                        bool4 = (Boolean) mutableLiveData2.getValue();
                    } else {
                        bool4 = null;
                    }
                    z11 = !ViewDataBinding.safeUnbox(bool4);
                } else {
                    f10 = f10;
                    z11 = false;
                }
                j11 = j10 & 3145734;
                if (j11 != 0) {
                    if (z10) {
                        z12 = z11;
                    } else {
                        z12 = false;
                    }
                    if (!zSafeUnbox) {
                        z11 = false;
                    }
                    if (j11 != 0) {
                        if (z12) {
                            j13 = QuickStepContract.SYSUI_STATE_REQUESTED_RECENT_KEY;
                        } else {
                            j13 = QuickStepContract.SYSUI_STATE_GAME_TOOLS_SHOWING;
                        }
                        j10 |= j13;
                    }
                    if ((j10 & 3145734) != 0) {
                        if (z11) {
                            j12 = 536870912;
                        } else {
                            j12 = 268435456;
                        }
                        j10 |= j12;
                    }
                    if (z12) {
                        i17 = 0;
                    } else {
                        i17 = 8;
                    }
                    if (z11) {
                        i18 = 8;
                    }
                    if ((j10 & 3145736) != 0) {
                        this.f22448e.c(bool);
                        this.f22450i.c(bool);
                        this.f22451j.c(bool);
                        this.f22453l.c(bool);
                        this.f22454m.c(bool);
                    }
                    if ((j10 & 3407872) != 0) {
                        this.f22448e.d(num);
                    }
                    if ((j10 & 3145730) != 0) {
                        this.f22448e.h(bool3);
                        this.f22450i.e(Integer.valueOf(i15));
                        this.f22451j.e(Integer.valueOf(i16));
                    }
                    if ((j10 & 3227648) != 0) {
                        this.f22448e.i(Boolean.valueOf(zSafeUnbox2));
                    }
                    if ((3145728 & j10) != 0) {
                        this.f22448e.k(Float.valueOf(f11));
                        this.f22448e.g(Integer.valueOf(i14));
                        this.f22448e.e(Boolean.valueOf(zC));
                        this.f22448e.f(Boolean.valueOf(z9));
                        this.f22449h.e(num3);
                        this.f22449h.d(num2);
                    }
                    if ((j10 & 3145792) != 0) {
                        this.f22448e.j(f15);
                    }
                    if ((3276800 & j10) != 0) {
                        this.f22449h.c(aVar);
                    }
                    if ((j10 & 3145729) != 0) {
                        this.f22450i.d(f14);
                        this.f22451j.d(f14);
                    }
                    if ((j10 & 3145856) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                        this.f22452k.setAlpha(f10);
                    }
                    if ((j10 & 3146240) != 0) {
                        this.f22452k.setVisibility(i6);
                    }
                    if ((j10 & 3145734) != 0) {
                        this.f22453l.e(Integer.valueOf(i17));
                        this.f22454m.e(Integer.valueOf(i18));
                    }
                    if ((3670016 & j10) != 0) {
                        Float f23 = f13;
                        this.f22453l.d(f23);
                        this.f22454m.d(f23);
                    }
                    if ((j10 & 3145744) != 0) {
                        ViewBindingAdapter.setPaddingStart(this.f22455n, i10);
                        ViewBindingAdapter.setPaddingTop(this.f22455n, i13);
                        ViewBindingAdapter.setPaddingEnd(this.f22455n, i12);
                        ViewBindingAdapter.setPaddingBottom(this.f22455n, i11);
                    }
                    if ((j10 & 3147776) != 0 && ViewDataBinding.getBuildSdkInt() >= 11) {
                        this.f22455n.setAlpha(f12);
                    }
                    ViewDataBinding.executeBindingsOn(this.f22453l);
                    ViewDataBinding.executeBindingsOn(this.f22454m);
                    ViewDataBinding.executeBindingsOn(this.f22450i);
                    ViewDataBinding.executeBindingsOn(this.f22451j);
                    ViewDataBinding.executeBindingsOn(this.f22448e);
                    ViewDataBinding.executeBindingsOn(this.f22449h);
                }
                i17 = 0;
                i18 = 0;
                if ((j10 & 3145736) != 0) {
                    this.f22448e.c(bool);
                    this.f22450i.c(bool);
                    this.f22451j.c(bool);
                    this.f22453l.c(bool);
                    this.f22454m.c(bool);
                }
                if ((j10 & 3407872) != 0) {
                    this.f22448e.d(num);
                }
                if ((j10 & 3145730) != 0) {
                    this.f22448e.h(bool3);
                    this.f22450i.e(Integer.valueOf(i15));
                    this.f22451j.e(Integer.valueOf(i16));
                }
                if ((j10 & 3227648) != 0) {
                    this.f22448e.i(Boolean.valueOf(zSafeUnbox2));
                }
                if ((3145728 & j10) != 0) {
                    this.f22448e.k(Float.valueOf(f11));
                    this.f22448e.g(Integer.valueOf(i14));
                    this.f22448e.e(Boolean.valueOf(zC));
                    this.f22448e.f(Boolean.valueOf(z9));
                    this.f22449h.e(num3);
                    this.f22449h.d(num2);
                }
                if ((j10 & 3145792) != 0) {
                    this.f22448e.j(f15);
                }
                if ((3276800 & j10) != 0) {
                    this.f22449h.c(aVar);
                }
                if ((j10 & 3145729) != 0) {
                    this.f22450i.d(f14);
                    this.f22451j.d(f14);
                }
                if ((j10 & 3145856) != 0) {
                    this.f22452k.setAlpha(f10);
                }
                if ((j10 & 3146240) != 0) {
                    this.f22452k.setVisibility(i6);
                }
                if ((j10 & 3145734) != 0) {
                    this.f22453l.e(Integer.valueOf(i17));
                    this.f22454m.e(Integer.valueOf(i18));
                }
                if ((3670016 & j10) != 0) {
                    Float f24 = f13;
                    this.f22453l.d(f24);
                    this.f22454m.d(f24);
                }
                if ((j10 & 3145744) != 0) {
                    ViewBindingAdapter.setPaddingStart(this.f22455n, i10);
                    ViewBindingAdapter.setPaddingTop(this.f22455n, i13);
                    ViewBindingAdapter.setPaddingEnd(this.f22455n, i12);
                    ViewBindingAdapter.setPaddingBottom(this.f22455n, i11);
                }
                if ((j10 & 3147776) != 0) {
                    this.f22455n.setAlpha(f12);
                }
                ViewDataBinding.executeBindingsOn(this.f22453l);
                ViewDataBinding.executeBindingsOn(this.f22454m);
                ViewDataBinding.executeBindingsOn(this.f22450i);
                ViewDataBinding.executeBindingsOn(this.f22451j);
                ViewDataBinding.executeBindingsOn(this.f22448e);
                ViewDataBinding.executeBindingsOn(this.f22449h);
            }
            i15 = 0;
        } else {
            z10 = false;
            i15 = 0;
            zSafeUnbox = false;
        }
        i16 = 0;
        if ((j10 & 551903297536L) != 0) {
            if (recentscreenViewModel != null) {
                mutableLiveData2 = recentscreenViewModel.W;
            } else {
                mutableLiveData2 = null;
            }
            updateLiveDataRegistration(2, mutableLiveData2);
            if (mutableLiveData2 != null) {
                bool4 = (Boolean) mutableLiveData2.getValue();
            } else {
                bool4 = null;
            }
            z11 = !ViewDataBinding.safeUnbox(bool4);
        } else {
            f10 = f10;
            z11 = false;
        }
        j11 = j10 & 3145734;
        if (j11 != 0) {
            if (z10) {
                z12 = z11;
            } else {
                z12 = false;
            }
            if (!zSafeUnbox) {
                z11 = false;
            }
            if (j11 != 0) {
                if (z12) {
                    j13 = QuickStepContract.SYSUI_STATE_REQUESTED_RECENT_KEY;
                } else {
                    j13 = QuickStepContract.SYSUI_STATE_GAME_TOOLS_SHOWING;
                }
                j10 |= j13;
            }
            if ((j10 & 3145734) != 0) {
                if (z11) {
                    j12 = 536870912;
                } else {
                    j12 = 268435456;
                }
                j10 |= j12;
            }
            if (z12) {
                i17 = 0;
            } else {
                i17 = 8;
            }
            if (z11) {
                i18 = 8;
            }
            if ((j10 & 3145736) != 0) {
                this.f22448e.c(bool);
                this.f22450i.c(bool);
                this.f22451j.c(bool);
                this.f22453l.c(bool);
                this.f22454m.c(bool);
            }
            if ((j10 & 3407872) != 0) {
                this.f22448e.d(num);
            }
            if ((j10 & 3145730) != 0) {
                this.f22448e.h(bool3);
                this.f22450i.e(Integer.valueOf(i15));
                this.f22451j.e(Integer.valueOf(i16));
            }
            if ((j10 & 3227648) != 0) {
                this.f22448e.i(Boolean.valueOf(zSafeUnbox2));
            }
            if ((3145728 & j10) != 0) {
                this.f22448e.k(Float.valueOf(f11));
                this.f22448e.g(Integer.valueOf(i14));
                this.f22448e.e(Boolean.valueOf(zC));
                this.f22448e.f(Boolean.valueOf(z9));
                this.f22449h.e(num3);
                this.f22449h.d(num2);
            }
            if ((j10 & 3145792) != 0) {
                this.f22448e.j(f15);
            }
            if ((3276800 & j10) != 0) {
                this.f22449h.c(aVar);
            }
            if ((j10 & 3145729) != 0) {
                this.f22450i.d(f14);
                this.f22451j.d(f14);
            }
            if ((j10 & 3145856) != 0) {
                this.f22452k.setAlpha(f10);
            }
            if ((j10 & 3146240) != 0) {
                this.f22452k.setVisibility(i6);
            }
            if ((j10 & 3145734) != 0) {
                this.f22453l.e(Integer.valueOf(i17));
                this.f22454m.e(Integer.valueOf(i18));
            }
            if ((3670016 & j10) != 0) {
                Float f25 = f13;
                this.f22453l.d(f25);
                this.f22454m.d(f25);
            }
            if ((j10 & 3145744) != 0) {
                ViewBindingAdapter.setPaddingStart(this.f22455n, i10);
                ViewBindingAdapter.setPaddingTop(this.f22455n, i13);
                ViewBindingAdapter.setPaddingEnd(this.f22455n, i12);
                ViewBindingAdapter.setPaddingBottom(this.f22455n, i11);
            }
            if ((j10 & 3147776) != 0) {
                this.f22455n.setAlpha(f12);
            }
            ViewDataBinding.executeBindingsOn(this.f22453l);
            ViewDataBinding.executeBindingsOn(this.f22454m);
            ViewDataBinding.executeBindingsOn(this.f22450i);
            ViewDataBinding.executeBindingsOn(this.f22451j);
            ViewDataBinding.executeBindingsOn(this.f22448e);
            ViewDataBinding.executeBindingsOn(this.f22449h);
        }
        i17 = 0;
        i18 = 0;
        if ((j10 & 3145736) != 0) {
            this.f22448e.c(bool);
            this.f22450i.c(bool);
            this.f22451j.c(bool);
            this.f22453l.c(bool);
            this.f22454m.c(bool);
        }
        if ((j10 & 3407872) != 0) {
            this.f22448e.d(num);
        }
        if ((j10 & 3145730) != 0) {
            this.f22448e.h(bool3);
            this.f22450i.e(Integer.valueOf(i15));
            this.f22451j.e(Integer.valueOf(i16));
        }
        if ((j10 & 3227648) != 0) {
            this.f22448e.i(Boolean.valueOf(zSafeUnbox2));
        }
        if ((3145728 & j10) != 0) {
            this.f22448e.k(Float.valueOf(f11));
            this.f22448e.g(Integer.valueOf(i14));
            this.f22448e.e(Boolean.valueOf(zC));
            this.f22448e.f(Boolean.valueOf(z9));
            this.f22449h.e(num3);
            this.f22449h.d(num2);
        }
        if ((j10 & 3145792) != 0) {
            this.f22448e.j(f15);
        }
        if ((3276800 & j10) != 0) {
            this.f22449h.c(aVar);
        }
        if ((j10 & 3145729) != 0) {
            this.f22450i.d(f14);
            this.f22451j.d(f14);
        }
        if ((j10 & 3145856) != 0) {
            this.f22452k.setAlpha(f10);
        }
        if ((j10 & 3146240) != 0) {
            this.f22452k.setVisibility(i6);
        }
        if ((j10 & 3145734) != 0) {
            this.f22453l.e(Integer.valueOf(i17));
            this.f22454m.e(Integer.valueOf(i18));
        }
        if ((3670016 & j10) != 0) {
            Float f26 = f13;
            this.f22453l.d(f26);
            this.f22454m.d(f26);
        }
        if ((j10 & 3145744) != 0) {
            ViewBindingAdapter.setPaddingStart(this.f22455n, i10);
            ViewBindingAdapter.setPaddingTop(this.f22455n, i13);
            ViewBindingAdapter.setPaddingEnd(this.f22455n, i12);
            ViewBindingAdapter.setPaddingBottom(this.f22455n, i11);
        }
        if ((j10 & 3147776) != 0) {
            this.f22455n.setAlpha(f12);
        }
        ViewDataBinding.executeBindingsOn(this.f22453l);
        ViewDataBinding.executeBindingsOn(this.f22454m);
        ViewDataBinding.executeBindingsOn(this.f22450i);
        ViewDataBinding.executeBindingsOn(this.f22451j);
        ViewDataBinding.executeBindingsOn(this.f22448e);
        ViewDataBinding.executeBindingsOn(this.f22449h);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            if (this.f22458p != 0) {
                return true;
            }
            return this.f22453l.hasPendingBindings() || this.f22454m.hasPendingBindings() || this.f22450i.hasPendingBindings() || this.f22451j.hasPendingBindings() || this.f22448e.hasPendingBindings() || this.f22449h.hasPendingBindings();
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f22458p = QuickStepContract.SYSUI_STATE_DEVICE_DOZING;
        }
        this.f22453l.invalidateAll();
        this.f22454m.invalidateAll();
        this.f22450i.invalidateAll();
        this.f22451j.invalidateAll();
        this.f22448e.invalidateAll();
        this.f22449h.invalidateAll();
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
                    this.f22458p |= 1;
                    break;
                }
                return true;
            case 1:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= 2;
                    break;
                }
                return true;
            case 2:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= 4;
                    break;
                }
                return true;
            case 3:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= 8;
                    break;
                }
                return true;
            case 4:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= 16;
                    break;
                }
                return true;
            case 5:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= 32;
                    break;
                }
                return true;
            case 6:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= 64;
                    break;
                }
                return true;
            case 7:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= 128;
                    break;
                }
                return true;
            case 8:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= 256;
                    break;
                }
                return true;
            case 9:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= 512;
                    break;
                }
                return true;
            case 10:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= QuickStepContract.SYSUI_STATE_SEARCH_DISABLED;
                    break;
                }
                return true;
            case 11:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED;
                    break;
                }
                return true;
            case 12:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= 4096;
                    break;
                }
                return true;
            case 13:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
                    break;
                }
                return true;
            case 14:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED;
                    break;
                }
                return true;
            case 15:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= QuickStepContract.SYSUI_STATE_DIALOG_SHOWING;
                    break;
                }
                return true;
            case 16:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE;
                    break;
                }
                return true;
            case 17:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= QuickStepContract.SYSUI_STATE_ALLOW_GESTURE_IGNORING_BAR_VISIBILITY;
                    break;
                }
                return true;
            case 18:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= QuickStepContract.SYSUI_STATE_IME_SHOWING;
                    break;
                }
                return true;
            case 19:
                if (i10 != 0) {
                    return false;
                }
                synchronized (this) {
                    this.f22458p |= QuickStepContract.SYSUI_STATE_MAGNIFICATION_OVERLAP;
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
        this.f22453l.setLifecycleOwner(lifecycleOwner);
        this.f22454m.setLifecycleOwner(lifecycleOwner);
        this.f22450i.setLifecycleOwner(lifecycleOwner);
        this.f22451j.setLifecycleOwner(lifecycleOwner);
        this.f22448e.setLifecycleOwner(lifecycleOwner);
        this.f22449h.setLifecycleOwner(lifecycleOwner);
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (67 != i6) {
            return false;
        }
        c((RecentscreenViewModel) obj);
        return true;
    }
}
