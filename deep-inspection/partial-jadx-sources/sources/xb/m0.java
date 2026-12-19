package xb;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Trace;
import android.view.DragEvent;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import androidx.lifecycle.ViewModelLazy;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.AppPickerUtils;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.DeviceType;
import com.honeyspace.common.utils.SupportedGridStyle;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.sdk.ActivityResultInfo;
import com.honeyspace.sdk.AddWidgetMode;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.AppTransitionListener;
import com.honeyspace.sdk.BackgroundEffectOperator;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.FinderScreen;
import com.honeyspace.sdk.FolderMode;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyBackground;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.HoneyWindowController;
import com.honeyspace.sdk.KeyEventActionReceiver;
import com.honeyspace.sdk.OpenFolderMode;
import com.honeyspace.sdk.SelectMode;
import com.honeyspace.sdk.WidgetListMode;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.honeyspace.sdk.transition.CloseTarget;
import com.honeyspace.sdk.transition.ContentsAnimation;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.SPayHandler;
import com.honeyspace.ui.common.ScreenChangeListener;
import com.honeyspace.ui.common.Scrollable;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.data.WidgetListOption;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.dex.DexSupportKt;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.gesture.GestureTouchEventTracker;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import com.honeyspace.ui.common.taskbar.TaskbarVisibilityController;
import com.honeyspace.ui.common.touch.TouchController;
import com.honeyspace.ui.common.trace.TraceUtils;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.util.PackageUtils;
import com.honeyspace.ui.common.util.SystemUIControlUtils;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.widget.ResizableFrameHolder;
import com.honeyspace.ui.honeypots.homescreen.pageedit.PageEditPanel;
import com.honeyspace.ui.honeypots.homescreen.presentation.HomeView;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomescreenViewModel;
import com.samsung.android.gtscell.data.FieldName;
import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class m0 extends HoneyPot implements HoneyScreen, View.OnUnhandledKeyEventListener, View.OnDragListener, KeyEventActionReceiver, AppTransitionListener {
    public h A;
    public vb.a B;
    public boolean C;
    public boolean D;
    public boolean E;
    public boolean F;
    public HoneyState G;
    public MultiSelectPanelBinding H;
    public rb.a I;
    public WindowBounds J;

    @Inject
    public ClipDataHelper clipDataHelper;

    @Inject
    public CombinedDexInfo combinedDexInfo;

    @Inject
    public CoroutineDispatcher defaultDispatcher;

    @Inject
    public DisableCandidateAppCache disableCandidateAppCache;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySharedData f25352e;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final wb.d f25353h;

    @Inject
    public ac.i homescreenMultiselectPanel;

    @Inject
    public HoneyDataSource honeyDataSource;

    @Inject
    public HoneySystemController honeySystemController;

    @Inject
    public HoneyWindowController honeyWindowController;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final QuickOptionUtil f25354i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final SystemUiProxy f25355j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ResizableFrameHolder f25356k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final CommonSettingsDataSource f25357l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final WhiteBgColorUpdater f25358m;

    @Inject
    public CoroutineDispatcher mainDispatcher;

    @Inject
    public MinusOnePageUtils minusOnePageUtils;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final CoverSyncHelper f25359n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final SupportedGridStyle f25360o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final TaskbarVisibilityController f25361p;

    @Inject
    public SPayHandler payHandler;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final GestureTouchEventTracker f25362q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final SALogging f25363r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final TaskbarUtil f25364s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final String f25365t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final ViewModelLazy f25366u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final ViewModelLazy f25367v;
    public rb.i w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public HomeView f25368x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f25369y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public HoneyState f25370z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public m0(Context context, HoneySharedData honeySharedData, wb.d dVar, QuickOptionUtil quickOptionUtil, SystemUiProxy systemUiProxy, ResizableFrameHolder resizableFrameHolder, CommonSettingsDataSource commonSettingsDataSource, WhiteBgColorUpdater whiteBgColorUpdater, CoverSyncHelper coverSyncHelper, SupportedGridStyle supportedGridStyle, TaskbarVisibilityController taskbarVisibilityController, GestureTouchEventTracker gestureTouchEventTracker, SALogging sALogging, TaskbarUtil taskbarUtil) {
        super(context, null, 2, null);
        gi.k.m(context, "context");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(dVar, "pageEditPanelManager");
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(systemUiProxy, "systemUiProxy");
        gi.k.m(resizableFrameHolder, "resizableFrameHolder");
        gi.k.m(commonSettingsDataSource, "commonSettingsDataSource");
        gi.k.m(whiteBgColorUpdater, "whiteBgColorUpdater");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        gi.k.m(supportedGridStyle, "supportedGridStyle");
        gi.k.m(taskbarVisibilityController, "taskbarVisibilityController");
        gi.k.m(gestureTouchEventTracker, "gestureTouchEventTracker");
        gi.k.m(sALogging, "saLogging");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f25352e = honeySharedData;
        this.f25353h = dVar;
        this.f25354i = quickOptionUtil;
        this.f25355j = systemUiProxy;
        this.f25356k = resizableFrameHolder;
        this.f25357l = commonSettingsDataSource;
        this.f25358m = whiteBgColorUpdater;
        this.f25359n = coverSyncHelper;
        this.f25360o = supportedGridStyle;
        this.f25361p = taskbarVisibilityController;
        this.f25362q = gestureTouchEventTracker;
        this.f25363r = sALogging;
        this.f25364s = taskbarUtil;
        this.f25365t = "HomescreenPot";
        k0 k0Var = new k0(this);
        this.f25366u = new ViewModelLazy(kotlin.jvm.internal.a0.a(HomescreenViewModel.class), new r9.l(this, 8), k0Var, null, 8, null);
        l0 l0Var = new l0(this);
        r9.l lVar = new r9.l(this, 9);
        this.f25367v = new ViewModelLazy(kotlin.jvm.internal.a0.a(HomeGridViewModel.class), lVar, l0Var, null, 8, null);
        this.f25369y = context.hashCode();
        HomeScreen.Normal normal = HomeScreen.Normal.INSTANCE;
        this.f25370z = normal;
        this.G = normal;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r15v1 */
    /* JADX WARN: Type inference failed for: r15v19 */
    /* JADX WARN: Type inference failed for: r15v2 */
    /* JADX WARN: Type inference failed for: r15v3 */
    /* JADX WARN: Type inference failed for: r15v4 */
    /* JADX WARN: Type inference failed for: r15v5 */
    /* JADX WARN: Type inference failed for: r15v6 */
    /* JADX WARN: Type inference failed for: r15v8 */
    /* JADX WARN: Type inference failed for: r15v9 */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v2, types: [boolean] */
    /* JADX WARN: Type inference failed for: r2v6 */
    public static void a(m0 m0Var, HoneyState honeyState, long j10, boolean z2, float f10, boolean z3, um.f fVar, boolean z9, int i6) {
        ?? r10;
        float f11;
        boolean z10 = (i6 & 4) != 0 ? false : z2;
        float f12 = (i6 & 8) != 0 ? 0.0f : f10;
        boolean z11 = (i6 & 16) != 0 ? false : z3;
        um.f fVar2 = (i6 & 32) != 0 ? null : fVar;
        boolean z12 = (i6 & 64) != 0 ? false : z9;
        m0Var.getClass();
        LogTagBuildersKt.info(m0Var, "changeState, " + honeyState + ", cancelOpen: " + z11 + " reapplyState: " + z10);
        kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
        zVar.f16619e = honeyState;
        if (m0Var.E && (m0Var.f25370z instanceof OpenFolderMode) && gi.k.d(honeyState, HomeScreen.Normal.INSTANCE) && gi.k.d(m0Var.d().f6946p.getValue(), Boolean.TRUE)) {
            zVar.f16619e = HomeScreen.Drag.INSTANCE;
        } else if (gi.k.d(m0Var.f25370z, HomeScreen.OpenFolder.INSTANCE) && gi.k.d(honeyState, HomeScreen.Select.INSTANCE)) {
            zVar.f16619e = HomeScreen.FolderSelect.INSTANCE;
        } else if (gi.k.d(m0Var.f25370z, HomeScreen.OpenPopupFolder.INSTANCE) && gi.k.d(honeyState, HomeScreen.Select.INSTANCE)) {
            zVar.f16619e = HomeScreen.PopupFolderSelect.INSTANCE;
        }
        LogTagBuildersKt.info(m0Var, "updateChangeState? " + (!gi.k.d(honeyState, zVar.f16619e)) + ", changedState = " + zVar.f16619e);
        if (gi.k.d(zVar.f16619e, HomeScreen.AppPicker.INSTANCE)) {
            Intent intent = new Intent("android.intent.action.MAIN");
            intent.setComponent(new ComponentName(m0Var.getContext(), "com.sec.android.app.launcher.apppicker.AppPickerActivity"));
            intent.addFlags(268468224);
            AppPickerUtils.setFolderState$default(AppPickerUtils.INSTANCE, false, 0, null, false, 14, null);
            m0Var.getContext().startActivity(intent);
            return;
        }
        HomeView homeView = m0Var.f25368x;
        if (homeView == null) {
            gi.k.Z("homeView");
            throw null;
        }
        Object obj = zVar.f16619e;
        HomeScreen.Normal normal = HomeScreen.Normal.INSTANCE;
        homeView.setDisallowBackGesture(gi.k.d(obj, normal));
        if (gi.k.d(m0Var.getCurrentChangeState(), zVar.f16619e) && !z10 && !m0Var.D) {
            if (gi.k.d(m0Var.getCurrentChangeState(), normal)) {
                BackgroundEffectOperator.DefaultImpls.checkAndUpdateBackgroundEffect$default(m0Var, false, 1, null);
                return;
            }
            return;
        }
        h hVar = m0Var.A;
        if (hVar != null) {
            ValueAnimator valueAnimator = hVar.f25328c;
            if (valueAnimator.isRunning()) {
                LogTagBuildersKt.info(m0Var, "cancel changing state");
                h hVar2 = m0Var.A;
                if (hVar2 != null && gi.k.d(hVar2.f25326a, normal) && (hVar2.f25327b instanceof OpenFolderMode)) {
                    HoneyState honeyState2 = (HoneyState) zVar.f16619e;
                    gi.k.m(honeyState2, "<set-?>");
                    hVar.f25327b = honeyState2;
                    hVar.f25329d = true;
                    valueAnimator.reverse();
                    return;
                }
                valueAnimator.cancel();
            }
        }
        Object obj2 = zVar.f16619e;
        if (obj2 instanceof SelectMode) {
            boolean z13 = !gi.k.d(obj2, HomeScreen.FolderSelect.INSTANCE);
            MultiSelectPanelBinding multiSelectPanelBindingInflate = MultiSelectPanelBinding.inflate(m0Var.getLayoutInflater());
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -2);
            ac.i iVarC = m0Var.c();
            HoneyState honeyState3 = m0Var.f25370z;
            gi.k.m(honeyState3, "<set-?>");
            iVarC.f379q = honeyState3;
            multiSelectPanelBindingInflate.setVm(iVarC);
            GlobalSettingsDataSource globalSettingsDataSource = m0Var.globalSettingsDataSource;
            if (globalSettingsDataSource == null) {
                gi.k.Z("globalSettingsDataSource");
                throw null;
            }
            Integer num = (Integer) globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getBUTTON_BACKGROUND_ENABLED()).getValue();
            if (num == null || num.intValue() != 0) {
                Rect rect = new Rect(m0Var.getContext().getResources().getDimensionPixelSize(R.dimen.multi_select_panel_bg_textview_padding_left), m0Var.getContext().getResources().getDimensionPixelSize(R.dimen.multi_select_panel_bg_textview_padding_top), m0Var.getContext().getResources().getDimensionPixelSize(R.dimen.multi_select_panel_bg_textview_padding_right), m0Var.getContext().getResources().getDimensionPixelSize(R.dimen.multi_select_panel_bg_textview_padding_bottom));
                multiSelectPanelBindingInflate.multiSelectCreateFolder.semSetButtonShapeEnabled(true);
                multiSelectPanelBindingInflate.multiSelectUninstall.semSetButtonShapeEnabled(true);
                multiSelectPanelBindingInflate.multiSelectRemoveShortcut.semSetButtonShapeEnabled(true);
                TextView textView = multiSelectPanelBindingInflate.multiSelectUninstall;
                gi.k.l(textView, "multiSelectUninstall");
                textView.setPadding(rect.left, rect.top, rect.right, rect.bottom);
                TextView textView2 = multiSelectPanelBindingInflate.multiSelectCreateFolder;
                gi.k.l(textView2, "multiSelectCreateFolder");
                textView2.setPadding(rect.left, rect.top, rect.right, rect.bottom);
                TextView textView3 = multiSelectPanelBindingInflate.multiSelectRemoveShortcut;
                gi.k.l(textView3, "multiSelectRemoveShortcut");
                textView3.setPadding(rect.left, rect.top, rect.right, rect.bottom);
            }
            View view = m0Var.getView();
            View root = multiSelectPanelBindingInflate.getRoot();
            gi.k.l(root, "root");
            ViewExtensionKt.addView(view, root, layoutParams);
            multiSelectPanelBindingInflate.setLifecycleOwner(m0Var);
            if (z13) {
                Rune.Companion companion = Rune.Companion;
                if (companion.getSUPPORT_REALTIME_BLUR()) {
                    m0Var.c().getMultiSelectPanelProgress().observe(m0Var, new com.honeyspace.ui.common.d(5, new j(multiSelectPanelBindingInflate, m0Var)));
                } else if (companion.getSUPPORT_CAPTURED_BLUR()) {
                    View root2 = multiSelectPanelBindingInflate.getRoot();
                    FrameLayout frameLayout = root2 instanceof FrameLayout ? (FrameLayout) root2 : null;
                    if (frameLayout != null) {
                        frameLayout.post(new f.e(27, m0Var, frameLayout));
                    }
                }
            }
            m0Var.H = multiSelectPanelBindingInflate;
        } else {
            z11 = z11;
            normal = normal;
        }
        if (m0Var.D) {
            r10 = 1;
        } else {
            r10 = 1;
            BackgroundManager.DefaultImpls.updateProperties$default(m0Var.getBackgroundManager(), m0Var.f25369y, (HoneyBackground) zVar.f16619e, false, z12, 4, null);
        }
        if (z10) {
            HoneyState honeyState4 = (HoneyState) zVar.f16619e;
            if ((honeyState4 instanceof WidgetListMode ? r10 : honeyState4 instanceof AddWidgetMode) != 0) {
                m(m0Var, honeyState4);
            }
        }
        int iHashCode = m0Var.hashCode();
        if (!m0Var.D) {
            HoneyState honeyState5 = (HoneyState) zVar.f16619e;
            if (((((gi.k.d(m0Var.f25370z, normal) && gi.k.d(honeyState5, HomeScreen.Edit.INSTANCE)) || (gi.k.d(m0Var.f25370z, HomeScreen.Edit.INSTANCE) && gi.k.d(honeyState5, normal))) && f12 > 0.0f && j10 == 0) ? r10 : 0) != 0) {
                m0Var.D = r10;
                m0Var.k((HoneyState) zVar.f16619e, j10, z10);
            }
        }
        if (z10 || j10 != 0) {
            f11 = 0.0f;
        } else {
            f11 = 0.0f;
            if ((f12 == 0.0f ? r10 : 0) == 0) {
                m0Var.r(f12, (HoneyState) zVar.f16619e, fVar2);
                return;
            }
        }
        HoneyState honeyState6 = m0Var.f25370z;
        HoneyState honeyState7 = (HoneyState) zVar.f16619e;
        float[] fArr = new float[2];
        fArr[0] = f12;
        if (!z11) {
            f11 = 1.0f;
        }
        fArr[r10] = f11;
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(fArr);
        valueAnimatorOfFloat.setDuration(j10);
        valueAnimatorOfFloat.addUpdateListener(new com.honeyspace.common.ui.window.a(m0Var, valueAnimatorOfFloat, zVar, fVar2, 2));
        valueAnimatorOfFloat.addListener(new m(m0Var, z11, zVar, j10, z10));
        boolean z14 = z11;
        valueAnimatorOfFloat.addListener(new l(m0Var, zVar, z14, iHashCode));
        valueAnimatorOfFloat.addListener(new k(m0Var, z14, zVar, 0));
        h hVar3 = new h(honeyState6, honeyState7, valueAnimatorOfFloat);
        if (DeviceType.Companion.getIS_DEBUG_DEVICE() && gi.k.d(zVar.f16619e, HomeScreen.Edit.INSTANCE)) {
            Trace.beginAsyncSection("[HS] EnterEditMode", iHashCode);
        }
        hVar3.a().start();
        m0Var.A = hVar3;
    }

    public static /* synthetic */ void m(m0 m0Var, HoneyState honeyState) {
        m0Var.l(new WidgetListOption(null, null, honeyState, false, null, null, 0, null, null, 507, null));
    }

    public final yb.g b() {
        int i6;
        Context context = getContext();
        CoverSyncHelper coverSyncHelper = this.f25359n;
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel()) {
            i6 = 2;
        } else {
            i6 = companion.isFoldModel() ? 3 : 1;
        }
        return new yb.g(context, coverSyncHelper, i6, i(), this.f25364s);
    }

    public final ac.i c() {
        ac.i iVar = this.homescreenMultiselectPanel;
        if (iVar != null) {
            return iVar;
        }
        gi.k.Z("homescreenMultiselectPanel");
        throw null;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void cancelState() {
        HoneyScreen.DefaultImpls.cancelState(this);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void changeState(HoneyState honeyState, boolean z2, float f10, boolean z3, um.f fVar) {
        long j10;
        gi.k.m(honeyState, "honeyState");
        g(honeyState);
        if (z2) {
            j10 = ((honeyState instanceof OpenFolderMode) || (getCurrentChangeState() instanceof OpenFolderMode)) ? 350L : 300L;
        } else {
            j10 = 0;
        }
        a(this, honeyState, j10, false, f10, z3, fVar, false, 68);
    }

    @Override // com.honeyspace.sdk.BackgroundEffectOperator
    public final void checkAndUpdateBackgroundEffect(boolean z2) {
        if (getHoneyScreenManager().getCurrentHoneyScreen() != HoneyScreen.Name.HOME || getHoneyScreenManager().isOnStateTransition()) {
            return;
        }
        getBackgroundManager().checkAndUpdateBackgroundEffect(ContextExtensionKt.getHomeContext(getContext()).getResources(), this.f25369y, this.f25370z, z2);
    }

    @Override // com.honeyspace.sdk.ConfigurationHandler
    public final void configurationChanged(Configuration configuration, int i6, boolean z2) {
        gi.k.m(configuration, FieldName.CONFIG);
        LogTagBuildersKt.info(this, "configurationChanged " + configuration);
        if ((i6 & (-113)) == 0 && (i6 & 48) != 0) {
            LogTagBuildersKt.info(this, "configurationChanged return by keyboard");
            return;
        }
        this.J = ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(getContext()), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(ContextExtensionKt.getHomeContext(getContext()));
        HomeView homeView = this.f25368x;
        if (homeView == null) {
            gi.k.Z("homeView");
            throw null;
        }
        ArrayList arrayList = homeView.f6905h;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (obj instanceof zb.l) {
                arrayList2.add(obj);
            }
        }
        int i10 = 1;
        int i11 = 0;
        if (!arrayList2.isEmpty()) {
            ArrayList arrayList3 = new ArrayList();
            for (Object obj2 : arrayList) {
                if (obj2 instanceof zb.l) {
                    arrayList3.add(obj2);
                }
            }
            zb.l lVar = (zb.l) arrayList3.get(0);
            lVar.getClass();
            vb.d dVar = lVar.f26314u;
            if (dVar == null) {
                gi.k.Z("minusOnePageMover");
                throw null;
            }
            dVar.configurationChanged(configuration);
        }
        if (QuickOptionUtil.Companion.isShowQuickOption()) {
            this.f25354i.close();
        }
        this.f25356k.clearResizeFrameIfExists("Configuration change");
        c().updateLayoutStyle();
        if (i6 == 512 && !gi.k.d(this.f25370z, HomeScreen.WidgetList.INSTANCE) && !(this.f25370z instanceof AddWidgetMode)) {
            LogTagBuildersKt.info(this, "configurationChanged() ActivityInfo.CONFIG_UI_MODE only");
            Iterator<T> it = getHoneys().iterator();
            while (it.hasNext()) {
                ((Honey) it.next()).onUiModeUpdated();
            }
            if (Rune.Companion.getSUPPORT_GOOGLE_DISCOVER()) {
                HomeView homeView2 = this.f25368x;
                if (homeView2 != null) {
                    homeView2.h();
                    return;
                } else {
                    gi.k.Z("homeView");
                    throw null;
                }
            }
            return;
        }
        TraceUtils traceUtils = TraceUtils.INSTANCE;
        traceUtils.setTag("Home clearHoneys", new n(this, i11));
        traceUtils.setTag("Home getView", new n(this, i10));
        h hVar = this.A;
        if (hVar != null) {
            if (!hVar.f25328c.isRunning()) {
                hVar = null;
            }
            if (hVar != null) {
                LogTagBuildersKt.info(this, "configurationChanged, stateChangeAnimationCancel, " + hVar.f25326a + " - " + hVar.f25327b);
                hVar.f25328c.cancel();
            }
        }
        HoneyState honeyState = this.f25370z;
        HomeScreen.Normal normal = HomeScreen.Normal.INSTANCE;
        if (!gi.k.d(honeyState, normal)) {
            HoneyState honeyState2 = this.f25370z;
            gi.k.k(honeyState2, "null cannot be cast to non-null type com.honeyspace.sdk.HomeScreen");
            setCurrentHoneyState(((HomeScreen) honeyState2).getReapplyState());
            boolean z3 = !gi.k.d(this.f25370z, normal);
            if (z2) {
                setCurrentHoneyState(normal);
            }
            if (z3 && gi.k.d(getCurrentChangeState(), HomeScreen.Select.INSTANCE)) {
                c().clearItemView();
            }
            LogTagBuildersKt.info(this, "configurationChanged " + z3 + " " + this.f25370z);
            a(this, this.f25370z, 0L, z3, 0.0f, false, null, true, 56);
        }
        if (Rune.Companion.getSUPPORT_GOOGLE_DISCOVER() && ((i6 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 || (i6 & 128) != 0 || z2)) {
            HomeView homeView3 = this.f25368x;
            if (homeView3 == null) {
                gi.k.Z("homeView");
                throw null;
            }
            homeView3.h();
        }
        if (gi.k.d(this.f25370z, normal) && gi.k.d(d().f6946p.getValue(), Boolean.TRUE)) {
            String str = getContext().getResources().getConfiguration().orientation == 2 ? "1" : "2";
            SALogging.insertEventLog$default(this.f25363r, getContext(), SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.ROTATE_LAUNCHER, 0L, str, null, 40, null);
            GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
            if (globalSettingsDataSource == null) {
                gi.k.Z("globalSettingsDataSource");
                throw null;
            }
            Object value = globalSettingsDataSource.get(new SettingsKey(SettingsKey.Type.SYSTEM, "accelerometer_rotation", SettingsKey.Data.INT, 0)).getValue();
            gi.k.k(value, "null cannot be cast to non-null type kotlin.Int");
            if (((Integer) value).intValue() == 1) {
                SALogging.insertEventLog$default(this.f25363r, getContext(), SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.ROTATE_LAUNCHER_SYSTEM, 0L, str, null, 40, null);
            } else {
                SALogging.insertEventLog$default(this.f25363r, getContext(), SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.ROTATE_LAUNCHER_MANUAL, 0L, str, null, 40, null);
            }
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        int i6 = 0;
        rb.c cVar = (rb.c) DataBindingUtil.inflate(getLayoutInflater(), R.layout.homescreen, null, false);
        cVar.c(d());
        o();
        HomescreenViewModel homescreenViewModel = cVar.f21575h;
        LogTagBuildersKt.info(this, "VMCHECK - Homescreen(" + (homescreenViewModel != null ? homescreenViewModel.hashCode() : 0) + ")");
        cVar.setLifecycleOwner(this);
        cVar.executePendingBindings();
        HomeView homeView = cVar.f21574e;
        gi.k.l(homeView, "homeScreen");
        this.f25368x = homeView;
        homeView.addOnUnhandledKeyEventListener(this);
        HomeView homeView2 = this.f25368x;
        if (homeView2 == null) {
            gi.k.Z("homeView");
            throw null;
        }
        homeView2.setOnDragListener(this);
        HomeView homeView3 = this.f25368x;
        if (homeView3 == null) {
            gi.k.Z("homeView");
            throw null;
        }
        homeView3.setShowWidgetList(new o(this, i6));
        o oVar = new o(this, 1);
        wb.d dVar = this.f25353h;
        dVar.getClass();
        dVar.f25002c = oVar;
        q(this.f25370z);
        if (i()) {
            n(getHoneyScreenManager().isNormalHomescreen());
        }
        View root = cVar.getRoot();
        gi.k.l(root, "root");
        return root;
    }

    public final HomescreenViewModel d() {
        return (HomescreenViewModel) this.f25366u.getValue();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void doOnStateChangeEnd(HoneyState honeyState) {
        Honey child;
        gi.k.m(honeyState, "honeyState");
        super.doOnStateChangeEnd(honeyState);
        HomescreenViewModel homescreenViewModelD = d();
        HoneyState honeyState2 = this.f25370z;
        homescreenViewModelD.getClass();
        gi.k.m(honeyState2, "currentState");
        LogTagBuildersKt.info(homescreenViewModelD, "doOnStateChangeEnd, " + honeyState2 + " -> " + honeyState);
        HomeScreen.Normal normal = HomeScreen.Normal.INSTANCE;
        if (gi.k.d(honeyState, normal)) {
            homescreenViewModelD.c();
        }
        HoneyState honeyState3 = this.f25370z;
        Object obj = null;
        if ((honeyState3 instanceof WidgetListMode ? true : honeyState3 instanceof AddWidgetMode) && !gi.k.d(honeyState3, honeyState) && (child = getChild(HoneyType.WIDGETLIST.getType())) != null) {
            HoneyPot.removeHoney$default(this, child, false, 2, null);
            LogTagBuildersKt.info(this, "hideWidgetListHoney prevState=" + honeyState3 + " currentState=" + honeyState);
        }
        this.f25370z = honeyState;
        if (!(getCurrentChangeState() instanceof SelectMode)) {
            MultiSelectPanelBinding multiSelectPanelBinding = this.H;
            if (multiSelectPanelBinding != null) {
                c().destroy();
                View view = getView();
                View root = multiSelectPanelBinding.getRoot();
                gi.k.l(root, "it.root");
                ViewExtensionKt.removeView(view, root);
            }
            this.H = null;
        }
        this.A = null;
        this.D = false;
        q(honeyState);
        if (gi.k.d(this.f25370z, normal)) {
            BackgroundEffectOperator.DefaultImpls.checkAndUpdateBackgroundEffect$default(this, false, 1, null);
        }
        if (gi.k.d(this.f25370z, HomeScreen.Edit.INSTANCE)) {
            return;
        }
        HomeView homeView = this.f25368x;
        if (homeView == null) {
            gi.k.Z("homeView");
            throw null;
        }
        for (Object obj2 : k9.a.B(homeView)) {
            if (((View) obj2) instanceof PageEditPanel) {
                obj = obj2;
                break;
            }
        }
        View view2 = (View) obj;
        if (view2 != null) {
            ViewExtensionKt.removeFromParent(view2);
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void dump(String str, PrintWriter printWriter, boolean z2) {
        gi.k.m(str, "prefix");
        gi.k.m(printWriter, "writer");
        List<Honey> honeys = getHoneys();
        ArrayList arrayList = new ArrayList();
        for (Object obj : honeys) {
            if (obj instanceof HoneyPot) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((HoneyPot) it.next()).dump(str, printWriter, z2);
        }
    }

    public final boolean e() {
        Bundle bundle;
        MutableStateFlow state = HoneySharedDataKt.getState(this.f25352e, SharedDataConstants.WORKSPACE_SHARED_STATE);
        return (state == null || (bundle = (Bundle) state.getValue()) == null || !bundle.getBoolean(SharedDataConstants.WORKSPACE_IS_MINUSONE_PAGE)) ? false : true;
    }

    public final SPayHandler f() {
        SPayHandler sPayHandler = this.payHandler;
        if (sPayHandler != null) {
            return sPayHandler;
        }
        gi.k.Z("payHandler");
        throw null;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.transition.CloseTarget
    public final CloseTarget.Value findCloseTarget(CloseTarget.Key key, boolean z2) {
        gi.k.m(key, "key");
        Iterator<T> it = getHoneys().iterator();
        while (it.hasNext()) {
            CloseTarget.Value valueFindCloseTarget = ((Honey) it.next()).findCloseTarget(key, getCurrentChangeState() instanceof OpenFolderMode);
            if (valueFindCloseTarget != null) {
                return valueFindCloseTarget;
            }
        }
        return null;
    }

    public final void g(HoneyState honeyState) {
        vb.a aVar;
        Bundle bundle;
        HoneySystemController honeySystemController = this.honeySystemController;
        if (honeySystemController == null) {
            gi.k.Z("honeySystemController");
            throw null;
        }
        boolean z2 = !honeySystemController.isRunning(HoneySystemController.RunningTransition.CONTENT);
        if (!gi.k.d(honeyState, HomeScreen.Transition.INSTANCE)) {
            if (gi.k.d(honeyState, HomeScreen.Normal.INSTANCE) && z2) {
                LogTagBuildersKt.info(this, "handleTransitionState, alpha 1");
                d().f6951u.setValue(Float.valueOf(1.0f));
                return;
            }
            return;
        }
        if (z2) {
            LogTagBuildersKt.info(this, "handleTransitionState, alpha 0");
            d().f6951u.setValue(Float.valueOf(0.0f));
        }
        MutableStateFlow state = HoneySharedDataKt.getState(this.f25352e, SharedDataConstants.WORKSPACE_SHARED_STATE);
        if (!((state == null || (bundle = (Bundle) state.getValue()) == null || !bundle.getBoolean(SharedDataConstants.WORKSPACE_IS_DISCOVER_PAGE_TOTALLY_SHOWN)) ? false : true) || (aVar = this.B) == null) {
            return;
        }
        aVar.b(1);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final int getContextHash() {
        return this.f25369y;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final HoneyState getCurrentChangeState() {
        HoneyState honeyState;
        h hVar = this.A;
        return (hVar == null || (honeyState = hVar.f25327b) == null) ? this.f25370z : honeyState;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final HoneyState getCurrentHoneyState() {
        return this.f25370z;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View getMonitoringView() {
        return getRootView();
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final HoneyScreen.Name getName() {
        return this.f25370z.getScreenName();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f25365t;
    }

    public final boolean h() {
        List<Honey> honeys = getHoneys();
        if ((honeys instanceof Collection) && honeys.isEmpty()) {
            return false;
        }
        for (Honey honey : honeys) {
            if ((honey instanceof Scrollable) && ((Scrollable) honey).isScrolling()) {
                return true;
            }
        }
        return false;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void hide() {
        LogTagBuildersKt.info(this, "hide screenShow: " + d().f6946p.getValue());
        HomescreenViewModel homescreenViewModelD = d();
        homescreenViewModelD.N = false;
        homescreenViewModelD.f6945o.setValue(Boolean.FALSE);
        List<Honey> honeys = getHoneys();
        ArrayList arrayList = new ArrayList();
        for (Object obj : honeys) {
            if (obj instanceof Scrollable) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((Scrollable) it.next()).cancelScroll();
        }
        SPayHandler.updateSpayHandler$default(f(), false, false, 2, null);
    }

    public final boolean i() {
        MutableStateFlow state = HoneySharedDataKt.getState(this.f25352e, "IsNewDex");
        return state != null && ((Boolean) state.getValue()).booleanValue();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void invokeSkipScroll() {
        List<Honey> honeys = getHoneys();
        ArrayList arrayList = new ArrayList();
        for (Object obj : honeys) {
            if (obj instanceof Scrollable) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((Scrollable) it.next()).skipScroll();
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final boolean isChildPotScrolling() {
        if (h()) {
            return true;
        }
        Honey child = getChild(HoneyType.WORKSPACE.getType());
        Scrollable scrollable = child instanceof Scrollable ? (Scrollable) child : null;
        return scrollable != null && scrollable.isChildItemScrolling();
    }

    public final void j() {
        SALoggingUtils.INSTANCE.sendEvent(SALogging.Constants.Screen.FINDER_PAGE, (12 & 2) != 0 ? "" : SALogging.Constants.Event.START_FINDER_FROM, (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : nm.u.v0(new mm.f("det", "ETC")));
    }

    /* JADX WARN: Code duplicated, block: B:29:0x008e  */
    public final void k(HoneyState honeyState, long j10, boolean z2) {
        boolean z3;
        boolean z9;
        doOnStateChangeStart(honeyState, j10, z2);
        HomescreenViewModel homescreenViewModelD = d();
        homescreenViewModelD.getClass();
        gi.k.m(honeyState, "changedState");
        LogTagBuildersKt.info(homescreenViewModelD, "doOnStateChangeStart, " + honeyState);
        HomeScreen.Edit edit = HomeScreen.Edit.INSTANCE;
        if (gi.k.d(honeyState, edit) ? true : gi.k.d(honeyState, HomeScreen.Normal.INSTANCE)) {
            homescreenViewModelD.E.setValue(Float.valueOf(0.0f));
            homescreenViewModelD.G.setValue(8);
        } else {
            if (gi.k.d(honeyState, HomeScreen.Grid.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.Drag.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.WidgetList.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.Transition.INSTANCE)) {
                homescreenViewModelD.c();
            }
        }
        HomeScreen.Normal normal = HomeScreen.Normal.INSTANCE;
        if (gi.k.d(honeyState, normal)) {
            HomeView homeView = this.f25368x;
            if (homeView == null) {
                gi.k.Z("homeView");
                throw null;
            }
            if (homeView.isShown()) {
                z3 = false;
            } else {
                z3 = true;
            }
        } else {
            z3 = false;
        }
        setHasChangedToNormalWhileHomeIsNotShown(z3);
        if (honeyState instanceof SelectMode) {
            c().changeSelectStateStart();
        }
        if (gi.k.d(honeyState, normal) && i()) {
            n(true);
        }
        if (gi.k.d(honeyState, edit)) {
            if (i()) {
                n(false);
            }
            HomeView homeView2 = this.f25368x;
            if (homeView2 == null) {
                gi.k.Z("homeView");
                throw null;
            }
            Iterator it = k9.a.B(homeView2).iterator();
            while (true) {
                if (!it.hasNext()) {
                    z9 = false;
                    break;
                } else if (((View) it.next()) instanceof PageEditPanel) {
                    z9 = true;
                    break;
                }
            }
            if (z9) {
                return;
            }
            LayoutInflater layoutInflater = getLayoutInflater();
            HomeView homeView3 = this.f25368x;
            if (homeView3 == null) {
                gi.k.Z("homeView");
                throw null;
            }
            rb.e eVar = (rb.e) DataBindingUtil.inflate(layoutInflater, R.layout.page_edit_panel, homeView3, true);
            eVar.c(d());
            eVar.setLifecycleOwner(this);
            ((rb.f) eVar).f21579i = this.f25353h;
        }
        if (gi.k.d(honeyState, HomeScreen.Grid.INSTANCE)) {
            rb.i iVar = this.w;
            if (iVar != null) {
                View view = getView();
                View root = iVar.getRoot();
                gi.k.l(root, "it.root");
                ViewExtensionKt.removeView(view, root);
            }
            this.w = null;
            LayoutInflater layoutInflater2 = getLayoutInflater();
            int i6 = rb.i.f21591o;
            rb.i iVar2 = (rb.i) ViewDataBinding.inflateInternal(layoutInflater2, R.layout.screen_grid_panel, null, false, DataBindingUtil.getDefaultComponent());
            iVar2.setLifecycleOwner(this);
            iVar2.d(d());
            HomeGridViewModel homeGridViewModel = (HomeGridViewModel) this.f25367v.getValue();
            yb.g gVarB = b();
            homeGridViewModel.f6933r = gVarB;
            homeGridViewModel.f6934s.setValue(gVarB.f26031c);
            iVar2.c(homeGridViewModel);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
            View view2 = getView();
            View root2 = iVar2.getRoot();
            gi.k.l(root2, "root");
            ViewExtensionKt.addView(view2, root2, layoutParams);
            LinearLayout linearLayout = iVar2.f21593h;
            gi.k.l(linearLayout, "screenGridButtons");
            iVar2.f21595j.b(linearLayout, this, this.f25360o);
            if (!z2) {
                HomeGridViewModel homeGridViewModel2 = iVar2.f21599n;
                if (homeGridViewModel2 != null) {
                    Point pointA = homeGridViewModel2.a();
                    homeGridViewModel2.f6929n.setValue(homeGridViewModel2.b(pointA.x, pointA.y));
                }
                HomeGridViewModel homeGridViewModel3 = iVar2.f21599n;
                if (homeGridViewModel3 != null) {
                    homeGridViewModel3.c();
                }
            }
            this.w = iVar2;
        } else {
            rb.i iVar3 = this.w;
            if (iVar3 != null) {
                View view3 = getView();
                View root3 = iVar3.getRoot();
                gi.k.l(root3, "it.root");
                ViewExtensionKt.removeView(view3, root3);
            }
            this.w = null;
        }
        if (gi.k.d(honeyState, HomeScreen.AddWidget.INSTANCE) && i()) {
            n(true);
        }
    }

    public final void l(WidgetListOption widgetListOption) {
        getHoneyScreenManager().setWillGoToWidgetList(true);
        if (gi.k.d(getCurrentChangeState(), HomeScreen.Normal.INSTANCE) && gi.k.d(this.f25370z, HomeScreen.Edit.INSTANCE)) {
            LogTagBuildersKt.warn(this, "skip showWidgetListHoney from edit to normal");
            return;
        }
        HoneyType honeyType = HoneyType.WIDGETLIST;
        Honey child = getChild(honeyType.getType());
        if (child == null) {
            child = HoneyPot.createHoney$default(this, null, honeyType.getType(), 0, uh.a.O(widgetListOption), 5, null);
        }
        if (child != null) {
            View view = child.getView();
            if (gi.k.d(view.getParent(), getRootView())) {
                return;
            }
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
            View rootView = getRootView();
            if (rootView != null) {
                ViewExtensionKt.addView(rootView, view, layoutParams);
            }
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void layoutHoney(String str, String str2, int i6, HoneyPositionData honeyPositionData) {
        Honey honeyCreateHoney$default;
        gi.k.m(str2, SALogging.Constants.Detail.KEY_TYPE);
        gi.k.m(honeyPositionData, "positionData");
        LogTagBuildersKt.info(this, "layoutHoney() honeyGroup=" + str2 + ", " + i6);
        CombinedDexInfo combinedDexInfo = this.combinedDexInfo;
        if (combinedDexInfo == null) {
            gi.k.Z("combinedDexInfo");
            throw null;
        }
        if ((combinedDexInfo.isDockedTaskbar().getValue().booleanValue() && gi.k.d(str2, HoneyType.HOTSEAT.getType())) || (honeyCreateHoney$default = HoneyPot.createHoney$default(this, str, str2, i6, null, 8, null)) == null) {
            return;
        }
        View view = honeyCreateHoney$default.getView();
        LogTagBuildersKt.info(this, "layoutHoney() honey=" + honeyCreateHoney$default + " view=" + view);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        if (!gi.k.d(str2, HoneyType.HOTSEAT.getType()) && !gi.k.d(str2, HoneyType.WORKSPACE.getType())) {
            WindowBounds windowBounds = this.J;
            if (windowBounds == null) {
                gi.k.Z("windowBounds");
                throw null;
            }
            layoutParams.leftMargin = (int) (honeyPositionData.getMarginLeft() * windowBounds.getWidth());
            WindowBounds windowBounds2 = this.J;
            if (windowBounds2 == null) {
                gi.k.Z("windowBounds");
                throw null;
            }
            layoutParams.rightMargin = (int) (honeyPositionData.getMarginRight() * windowBounds2.getWidth());
            WindowBounds windowBounds3 = this.J;
            if (windowBounds3 == null) {
                gi.k.Z("windowBounds");
                throw null;
            }
            layoutParams.topMargin = (int) (honeyPositionData.getMarginTop() * windowBounds3.getHeight());
            WindowBounds windowBounds4 = this.J;
            if (windowBounds4 == null) {
                gi.k.Z("windowBounds");
                throw null;
            }
            layoutParams.bottomMargin = (int) (honeyPositionData.getMarginBottom() * windowBounds4.getHeight());
        }
        View rootView = getRootView();
        if (rootView != null) {
            ViewExtensionKt.addView(rootView, view, layoutParams);
        }
    }

    public final mm.n n(boolean z2) {
        Window window;
        Context context = getContext();
        Activity activity = context instanceof Activity ? (Activity) context : null;
        if (activity == null || (window = activity.getWindow()) == null) {
            return null;
        }
        WindowManager.LayoutParams attributes = window.getAttributes();
        LogTagBuildersKt.info(this, "updateFreeFormVisibility, show? " + z2);
        if (z2) {
            attributes.semClearExtensionFlags(67108864);
        } else {
            attributes.semAddExtensionFlags(67108864);
        }
        window.setAttributes(attributes);
        return mm.n.f17980a;
    }

    public final void o() {
        HomescreenViewModel homescreenViewModelD = d();
        sb.g gVar = new sb.g(getContext(), homescreenViewModelD.I, this.f25359n, i(), this.f25364s);
        homescreenViewModelD.f6942l = gVar;
        MutableStateFlow mutableStateFlow = (MutableStateFlow) homescreenViewModelD.f6943m.getValue();
        sb.f fVar = gVar.f22398c;
        mutableStateFlow.setValue(fVar);
        homescreenViewModelD.Q = fVar.j();
        HomeGridViewModel homeGridViewModel = (HomeGridViewModel) this.f25367v.getValue();
        yb.g gVarB = b();
        homeGridViewModel.f6933r = gVarB;
        homeGridViewModel.f6934s.setValue(gVarB.f26031c);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onActivityResult(ActivityResultInfo activityResultInfo) {
        gi.k.m(activityResultInfo, "activityResultInfo");
        LogTagBuildersKt.info(this, "onActivityResult: " + activityResultInfo);
        Honey child = getChild(HoneyType.WORKSPACE.getType());
        HoneyPot honeyPot = child instanceof HoneyPot ? (HoneyPot) child : null;
        if (honeyPot != null) {
            honeyPot.handleActivityResult(activityResultInfo);
        }
        Honey child2 = getChild(HoneyType.HOTSEAT.getType());
        HoneyPot honeyPot2 = child2 instanceof HoneyPot ? (HoneyPot) child2 : null;
        if (honeyPot2 != null) {
            honeyPot2.handleActivityResult(activityResultInfo);
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onCancelScreenAnimation() {
        q(this.f25370z);
        BackgroundManager.DefaultImpls.updateProperties$default(getBackgroundManager(), this.f25369y, this.f25370z, false, false, 12, null);
        getBackgroundManager().checkAndUpdateBackgroundEffect(ContextExtensionKt.getHomeContext(getContext()).getResources(), this.f25369y, this.f25370z, false);
        if (i() && gi.k.d(this.f25370z, HomeScreen.Normal.INSTANCE)) {
            n(true);
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onCreate() {
        Flow flowOnEach;
        Flow flowOnEach2;
        Flow flowOnEach3;
        Flow flowOnEach4;
        Flow flowOnEach5;
        Flow flowDrop;
        Flow flowOnEach6;
        super.onCreate();
        this.J = ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(getContext()), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(ContextExtensionKt.getHomeContext(getContext()));
        HoneySharedData honeySharedData = this.f25352e;
        MutableStateFlow state = HoneySharedDataKt.getState(honeySharedData, "IsShowDropTargetBar");
        if (state != null && (flowDrop = FlowKt.drop(state, 1)) != null && (flowOnEach6 = FlowKt.onEach(flowDrop, new v(this, null))) != null) {
            FlowKt.launchIn(flowOnEach6, getHoneyPotScope());
        }
        MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "StartMinusOnePage");
        if (event != null && (flowOnEach5 = FlowKt.onEach(event, new y(this, null))) != null) {
            FlowKt.launchIn(flowOnEach5, getHoneyPotScope());
        }
        MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "LocateWidget");
        if (event2 != null && (flowOnEach4 = FlowKt.onEach(event2, new x(this, null))) != null) {
            FlowKt.launchIn(flowOnEach4, getHoneyPotScope());
        }
        MutableSharedFlow event3 = HoneySharedDataKt.getEvent(honeySharedData, "StartPageReorder");
        if (event3 != null && (flowOnEach3 = FlowKt.onEach(event3, new z(this, null))) != null) {
            FlowKt.launchIn(flowOnEach3, getHoneyPotScope());
        }
        MutableSharedFlow event4 = HoneySharedDataKt.getEvent(honeySharedData, "NotifyGridPanelOnConfigChange");
        if (event4 != null && (flowOnEach2 = FlowKt.onEach(event4, new w(this, null))) != null) {
            FlowKt.launchIn(flowOnEach2, getHoneyPotScope());
        }
        MutableSharedFlow event5 = HoneySharedDataKt.getEvent(honeySharedData, "OpenWidgetGlobalOptions");
        if (event5 != null && (flowOnEach = FlowKt.onEach(event5, new a0(this, null))) != null) {
            FlowKt.launchIn(flowOnEach, getHoneyPotScope());
        }
        MinusOnePageUtils minusOnePageUtils = this.minusOnePageUtils;
        if (minusOnePageUtils != null) {
            minusOnePageUtils.updateMetadata();
        } else {
            gi.k.Z("minusOnePageUtils");
            throw null;
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public final void onDestroy() {
        try {
            try {
                HomeView homeView = this.f25368x;
                if (homeView == null) {
                    gi.k.Z("homeView");
                    throw null;
                }
                homeView.f();
                this.B = null;
                super.onDestroy();
            } catch (Exception e3) {
                LogTagBuildersKt.warn(this, e3.toString());
            }
        } catch (Throwable th2) {
            this.B = null;
            throw th2;
        }
    }

    @Override // android.view.View.OnDragListener
    public final boolean onDrag(View view, DragEvent dragEvent) {
        Integer numValueOf = dragEvent != null ? Integer.valueOf(dragEvent.getAction()) : null;
        int i6 = 0;
        if (numValueOf != null && numValueOf.intValue() == 1) {
            ClipDataHelper clipDataHelper = this.clipDataHelper;
            if (clipDataHelper == null) {
                gi.k.Z("clipDataHelper");
                throw null;
            }
            if (!clipDataHelper.isInterestingData(dragEvent, HoneyType.WORKSPACE)) {
                ClipDataHelper clipDataHelper2 = this.clipDataHelper;
                if (clipDataHelper2 == null) {
                    gi.k.Z("clipDataHelper");
                    throw null;
                }
                if (!clipDataHelper2.isInterestingData(dragEvent, HoneyType.HOTSEAT)) {
                    ClipDataHelper clipDataHelper3 = this.clipDataHelper;
                    if (clipDataHelper3 == null) {
                        gi.k.Z("clipDataHelper");
                        throw null;
                    }
                    if (!clipDataHelper3.isInterestingData(dragEvent, HoneyType.FOLDER)) {
                        return false;
                    }
                }
            }
            LogTagBuildersKt.info(this, "ACTION_DRAG_STARTED");
            this.E = true;
            if (this.f25370z instanceof HomeScreen.StackedWidgetEdit) {
                p(false);
            }
            ResizableFrameHolder.clearResizeFrameIfExists$default(this.f25356k, null, 1, null);
            HoneyState honeyState = this.f25370z;
            if ((honeyState instanceof HomeScreen.Normal) || (honeyState instanceof HomeScreen.Select)) {
                HoneyScreen.DefaultImpls.changeState$default(this, HomeScreen.Drag.INSTANCE, false, 0.0f, false, null, 30, null);
            }
        } else {
            if (numValueOf == null || numValueOf.intValue() != 4) {
                return false;
            }
            LogTagBuildersKt.info(this, "ACTION_DRAG_ENDED");
            this.E = false;
            if (this.f25370z instanceof HomeScreen.StackedWidgetEdit) {
                p(true);
            }
            if (gi.k.d(getCurrentChangeState(), HomeScreen.Drag.INSTANCE)) {
                HomeView homeView = this.f25368x;
                if (homeView == null) {
                    gi.k.Z("homeView");
                    throw null;
                }
                homeView.post(new g(this, i6));
            }
            this.f25354i.resetDrag();
            ClipDataHelper clipDataHelper4 = this.clipDataHelper;
            if (clipDataHelper4 == null) {
                gi.k.Z("clipDataHelper");
                throw null;
            }
            ClipDataHelper.clearDragItem$default(clipDataHelper4, null, 1, null);
        }
        return true;
    }

    @Override // com.honeyspace.sdk.KeyEventActionReceiver
    public final void onHomeKeyClick() {
        LogTagBuildersKt.info(this, "onHomeKeyClick");
        HomeView homeView = this.f25368x;
        if (homeView == null) {
            gi.k.Z("homeView");
            throw null;
        }
        TouchController touchController = homeView.f6906i;
        if (touchController != null) {
            touchController.clearTouchOperation();
        }
        boolean z2 = false;
        boolean z3 = getContext().getResources().getConfiguration().getLayoutDirection() == 1;
        HomeView homeView2 = this.f25368x;
        if (homeView2 == null) {
            gi.k.Z("homeView");
            throw null;
        }
        if (homeView2.getX() >= 0.0f || z3) {
            HomeView homeView3 = this.f25368x;
            if (homeView3 == null) {
                gi.k.Z("homeView");
                throw null;
            }
            homeView3.d(true);
            HoneyState currentChangeState = getCurrentChangeState();
            if (gi.k.d(currentChangeState, HomeScreen.Normal.INSTANCE)) {
                View rootView = getRootView();
                if ((rootView != null && rootView.hasWindowFocus()) && getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.HOME) {
                    z2 = true;
                }
                m0 m0Var = z2 ? this : null;
                if (m0Var != null) {
                    BuildersKt__Builders_commonKt.launch$default(m0Var.getHoneyPotScope(), null, null, new p(m0Var, "MoveHomePage", mm.n.f17980a, null), 3, null);
                }
            } else if (gi.k.d(currentChangeState, HomeScreen.Edit.INSTANCE)) {
                m0 m0Var2 = e() ? this : null;
                if (m0Var2 != null) {
                    HomeView homeView4 = m0Var2.f25368x;
                    if (homeView4 == null) {
                        gi.k.Z("homeView");
                        throw null;
                    }
                    homeView4.i();
                }
            } else if (gi.k.d(currentChangeState, HomeScreen.WidgetList.INSTANCE) ? true : gi.k.d(currentChangeState, HomeScreen.CreateStackWidgetList.INSTANCE) ? true : gi.k.d(currentChangeState, HomeScreen.EditStackWidgetList.INSTANCE) ? true : currentChangeState instanceof AddWidgetMode) {
                boolean z9 = getCurrentChangeState() instanceof AddWidgetMode;
                SALogging.insertEventLog$default(this.f25363r, getContext(), z9 ? SALogging.Constants.Screen.WIDGET_FOLDER : SALogging.Constants.Screen.WIDGET_LIST, SALogging.Constants.Event.WIDGET_CLOSE_SCREEN, 0L, z9 ? "3" : "2", null, 40, null);
            }
            List<Honey> honeys = getHoneys();
            ArrayList arrayList = new ArrayList();
            for (Object obj : honeys) {
                if (obj instanceof KeyEventActionReceiver) {
                    arrayList.add(obj);
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                ((KeyEventActionReceiver) it.next()).onHomeKeyClick();
            }
            if (getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.HOME && (this.f25370z instanceof SelectMode)) {
                c().setRemoveReason(MultiSelectPanel.RemoveReason.HOME_KEY);
            }
            if (getCurrentChangeState() instanceof FolderMode) {
                BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new q(this, null), 3, null);
            }
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onPlayStarted(HoneyState honeyState, long j10) {
        gi.k.m(honeyState, "honeyState");
        List<Honey> honeys = getHoneys();
        ArrayList arrayList = new ArrayList();
        for (Object obj : honeys) {
            if (obj instanceof ScreenChangeListener) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((ScreenChangeListener) it.next()).onScreenChangeStarted();
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onSaveInstanceState(Bundle bundle) {
        HoneyScreen.DefaultImpls.onSaveInstanceState(this, bundle);
    }

    @Override // com.honeyspace.sdk.KeyEventActionReceiver
    public final void onSearchKeyClick() {
        HomeView homeView = this.f25368x;
        if (homeView != null) {
            homeView.d(true);
        } else {
            gi.k.Z("homeView");
            throw null;
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onShown() {
        LogTagBuildersKt.info(this, "onShown, showHoneyState = " + this.G);
        f().updateSpayHandler();
        d().N = false;
        HoneyState honeyState = this.G;
        if (honeyState instanceof HomeScreen.Normal ? true : honeyState instanceof HomeScreen.Drag) {
            d().e();
        }
        getBackgroundManager().checkAndUpdateBackgroundEffect(getContext().getResources(), this.f25369y, getCurrentChangeState(), false);
        if (i() && gi.k.d(this.f25370z, HomeScreen.Normal.INSTANCE)) {
            n(true);
        }
        Iterator<T> it = getHoneys().iterator();
        while (it.hasNext()) {
            ((Honey) it.next()).notifyOnShown();
        }
    }

    @Override // com.honeyspace.sdk.AppTransitionListener
    public final void onTransitionAnimEnd() {
        List<Honey> honeys = getHoneys();
        ArrayList arrayList = new ArrayList();
        for (Object obj : honeys) {
            if (obj instanceof AppTransitionListener) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((AppTransitionListener) it.next()).onTransitionAnimEnd();
        }
    }

    @Override // android.view.View.OnUnhandledKeyEventListener
    public final boolean onUnhandledKeyEvent(View view, KeyEvent keyEvent) {
        if (keyEvent == null) {
            return false;
        }
        if (gi.k.d(getCurrentChangeState(), HomeScreen.Edit.INSTANCE) && e() && keyEvent.getKeyCode() == 4 && keyEvent.getAction() == 1) {
            HomeView homeView = this.f25368x;
            if (homeView == null) {
                gi.k.Z("homeView");
                throw null;
            }
            homeView.i();
        }
        if (getHoneyScreenManager().getCurrentHoneyScreen() != getName()) {
            return false;
        }
        int keyCode = keyEvent.getKeyCode();
        int action = keyEvent.getAction();
        int flags = keyEvent.getFlags();
        StringBuilder sbS = android.support.v4.media.e.s("UnhandledKeyEvent code: ", keyCode, " action: ", action, " flag: ");
        sbS.append(flags);
        LogTagBuildersKt.info(this, sbS.toString());
        if (keyEvent.getAction() == 1 && (keyEvent.getFlags() & 32) == 0 && KeyEvent.metaStateHasNoModifiers(keyEvent.getMetaState())) {
            int keyCode2 = keyEvent.getKeyCode();
            if (keyCode2 != 4) {
                if (keyCode2 == 84) {
                    Context homeContext = ContextExtensionKt.getHomeContext(getContext());
                    Activity activity = homeContext instanceof Activity ? (Activity) homeContext : null;
                    if (activity != null) {
                        activity.startSearch(null, false, null, true);
                    }
                    return true;
                }
                if (keyCode2 != 111) {
                    if (keyCode2 == 131) {
                        Context homeContext2 = ContextExtensionKt.getHomeContext(getContext());
                        Activity activity2 = homeContext2 instanceof Activity ? (Activity) homeContext2 : null;
                        if (activity2 != null) {
                            activity2.requestShowKeyboardShortcuts();
                        }
                        return true;
                    }
                }
            }
            boolean zIsShowQuickOption = QuickOptionUtil.Companion.isShowQuickOption();
            ResizableFrameHolder resizableFrameHolder = this.f25356k;
            if (zIsShowQuickOption) {
                this.f25354i.close();
                resizableFrameHolder.clearResizeFrameIfExists("1");
                return true;
            }
            if (gi.k.d(getCurrentChangeState(), HomeScreen.Grid.INSTANCE)) {
                HomeGridViewModel homeGridViewModel = (HomeGridViewModel) this.f25367v.getValue();
                Point pointA = homeGridViewModel.a();
                homeGridViewModel.f6929n.setValue(homeGridViewModel.b(pointA.x, pointA.y));
                HomescreenViewModel homescreenViewModelD = d();
                Context context = getContext();
                homescreenViewModelD.getClass();
                gi.k.m(context, "context");
                PackageUtils.INSTANCE.startHomeSettingActivity(context, homescreenViewModelD.f6939i.getSettingsValue());
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(homescreenViewModelD), null, null, new ac.l(homescreenViewModelD, null), 3, null);
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(homescreenViewModelD), null, null, new ac.m(homescreenViewModelD, null), 3, null);
                return true;
            }
            if (this.f25370z instanceof SelectMode) {
                c().setRemoveReason(MultiSelectPanel.RemoveReason.BACK_KEY);
            }
            resizableFrameHolder.clearResizeFrameIfExists("1");
            if (getHoneyScreenManager().isDexAppsPanelOpen()) {
                DexSupportKt.toggleAppsForDex(this, getHoneyPotScope(), this.f25352e);
            }
            HomeView homeView2 = this.f25368x;
            if (homeView2 == null) {
                gi.k.Z("homeView");
                throw null;
            }
            TouchController touchController = homeView2.f6906i;
            if (!(touchController != null ? touchController.isTouchOperation() : false) && !gi.k.d(getCurrentChangeState(), HomeScreen.Normal.INSTANCE) && !this.E && !getAccessibilityUtils().isMoveMode()) {
                if (gi.k.d(getCurrentChangeState(), HomeScreen.OpenFolder.INSTANCE)) {
                    BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new r(this, null), 3, null);
                }
                HoneyScreenManager honeyScreenManager = getHoneyScreenManager();
                HoneyState honeyState = this.f25370z;
                gi.k.k(honeyState, "null cannot be cast to non-null type com.honeyspace.sdk.HomeScreen");
                HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(honeyScreenManager, ((HomeScreen) honeyState).getStateToBack(), 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
            }
            if (getAccessibilityUtils().isMoveMode()) {
                BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new s(this, null), 3, null);
            }
            return true;
        }
        if (keyEvent.getAction() != 0 || KeyEvent.metaStateHasNoModifiers(keyEvent.getMetaState()) || keyEvent.getRepeatCount() != 0 || KeyEvent.isModifierKey(keyEvent.getKeyCode())) {
            return false;
        }
        ra.o oVar = new ra.o(1, keyEvent);
        Object objInvoke = oVar.invoke((Object) 2);
        Boolean bool = Boolean.TRUE;
        if (gi.k.d(objInvoke, bool)) {
            if (keyEvent.getKeyCode() != 29) {
                return false;
            }
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(getHoneyScreenManager(), AppScreen.Normal.INSTANCE, 0.0f, true, false, false, false, false, 100L, 0.0f, 378, null);
        } else if (gi.k.d(oVar.invoke((Object) 8), bool)) {
            if (keyEvent.getKeyCode() != 84) {
                return false;
            }
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(getHoneyScreenManager(), FinderScreen.Normal.INSTANCE, 0.0f, true, false, false, false, false, 100L, 0.0f, 378, null);
            j();
        } else {
            if (!gi.k.d(oVar.invoke(Integer.valueOf(AppTransitionParams.TransitionParams.FLAG_SCALE)), bool) || keyEvent.getKeyCode() != 34) {
                return false;
            }
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(getHoneyScreenManager(), FinderScreen.Normal.INSTANCE, 0.0f, true, false, false, false, false, 100L, 0.0f, 378, null);
            j();
        }
        return true;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onUpdateWindowBounds() {
        super.onUpdateWindowBounds();
        LogTagBuildersKt.info(this, "onUpdateWindowBounds");
        o();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void onViewCreated() {
        super.onViewCreated();
        BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new t(this, null), 3, null);
        TraceUtils.INSTANCE.setTag("setUiLifecycleObserver", new n(this, 3));
    }

    public final mm.n p(boolean z2) {
        HoneyWindowController honeyWindowController = this.honeyWindowController;
        if (honeyWindowController == null) {
            gi.k.Z("honeyWindowController");
            throw null;
        }
        Window windowInfo = honeyWindowController.getWindowInfo(getContext());
        if (windowInfo == null) {
            return null;
        }
        if (z2) {
            SystemUIControlUtils systemUIControlUtils = SystemUIControlUtils.INSTANCE;
            systemUIControlUtils.showStatusBar(windowInfo);
            systemUIControlUtils.showNavigationBar(windowInfo);
        } else {
            SystemUIControlUtils systemUIControlUtils2 = SystemUIControlUtils.INSTANCE;
            systemUIControlUtils2.hideStatusBar(windowInfo);
            systemUIControlUtils2.hideNavigationBar(windowInfo);
        }
        return mm.n.f17980a;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void play(HoneyState honeyState, float f10, boolean z2, boolean z3, um.g gVar) {
        gi.k.m(honeyState, "honeyState");
        if (i.f25333a[getHoneyScreenManager().getCurrentHoneyScreen().ordinal()] != 1 && z3) {
            HomescreenViewModel homescreenViewModelD = d();
            float interpolation = homescreenViewModelD.O.getInterpolation(f10);
            float f11 = (0.060000002f * interpolation) + 0.94f;
            homescreenViewModelD.f6947q.setValue(Float.valueOf(f11));
            homescreenViewModelD.f6949s.setValue(Float.valueOf(f11));
            homescreenViewModelD.f6951u.setValue(Float.valueOf(interpolation));
            homescreenViewModelD.w.setValue(z2 ? Integer.valueOf(homescreenViewModelD.b() - ((int) (homescreenViewModelD.b() * f10))) : Integer.valueOf(((int) (homescreenViewModelD.b() * f10)) - homescreenViewModelD.b()));
        } else {
            d().d(f10, z2);
        }
        if (gVar != null) {
            Resources resources = ContextExtensionKt.getHomeContext(getContext()).getResources();
            gi.k.l(resources, "context.getHomeContext().resources");
            gVar.invoke(resources, honeyState, Float.valueOf(f10), Boolean.valueOf(z3));
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void playContentAnimator(ContentsAnimation.Type type, float f10, boolean z2, boolean z3) {
        gi.k.m(type, SALogging.Constants.Detail.KEY_TYPE);
        Float fValueOf = Float.valueOf(1.0f);
        if (z2) {
            boolean z9 = type == ContentsAnimation.Type.AppLaunch && gi.k.d(this.f25370z, HomeScreen.Transition.INSTANCE);
            LogTagBuildersKt.info(this, "playContentAnimator end, skip alpha: " + z9);
            HomescreenViewModel homescreenViewModelD = d();
            if (homescreenViewModelD.N) {
                return;
            }
            homescreenViewModelD.f6947q.setValue(fValueOf);
            homescreenViewModelD.f6949s.setValue(fValueOf);
            if (z9) {
                return;
            }
            homescreenViewModelD.f6951u.setValue(fValueOf);
            return;
        }
        int i6 = i.f25334b[type.ordinal()];
        if (i6 == 1) {
            HomescreenViewModel homescreenViewModelD2 = d();
            float f11 = 1.0f - (0.100000024f * f10);
            homescreenViewModelD2.f6947q.setValue(Float.valueOf(f11));
            homescreenViewModelD2.f6949s.setValue(Float.valueOf(f11));
            homescreenViewModelD2.f6951u.setValue(Float.valueOf(1.0f - f10));
            return;
        }
        if (i6 != 2) {
            if (i6 != 3) {
                return;
            }
            HomescreenViewModel homescreenViewModelD3 = d();
            float f12 = 1.0f - (0.19999999f * f10);
            homescreenViewModelD3.f6947q.setValue(Float.valueOf(f12));
            homescreenViewModelD3.f6949s.setValue(Float.valueOf(f12));
            homescreenViewModelD3.f6951u.setValue(Float.valueOf(1.0f - f10));
            return;
        }
        HomescreenViewModel homescreenViewModelD4 = d();
        if (homescreenViewModelD4.N) {
            return;
        }
        if (z3) {
            homescreenViewModelD4.f6951u.setValue(Float.valueOf(f10));
        }
        float f13 = (f10 * 0.100000024f) + 0.9f;
        homescreenViewModelD4.f6947q.setValue(Float.valueOf(f13));
        homescreenViewModelD4.f6949s.setValue(Float.valueOf(f13));
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void preHide() {
        Lifecycle lifecycle = getUiLifecycleProvider().get();
        if ((lifecycle != null ? lifecycle.getCurrentState() : null) != Lifecycle.State.RESUMED) {
            d().N = true;
        }
        SPayHandler.updateSpayHandler$default(f(), false, false, 2, null);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void preShown(boolean z2) {
        HoneyScreen.DefaultImpls.preShown(this, z2);
    }

    public final void q(HoneyState honeyState) {
        if (gi.k.d(d().f6946p.getValue(), Boolean.FALSE)) {
            return;
        }
        HoneyWindowController honeyWindowController = this.honeyWindowController;
        if (honeyWindowController == null) {
            gi.k.Z("honeyWindowController");
            throw null;
        }
        Window windowInfo = honeyWindowController.getWindowInfo(getContext());
        if (windowInfo != null) {
            if (gi.k.d(honeyState, HomeScreen.Normal.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.Grid.INSTANCE)) {
                if (this.I == null) {
                    SystemUIControlUtils systemUIControlUtils = SystemUIControlUtils.INSTANCE;
                    systemUIControlUtils.showStatusBar(windowInfo);
                    systemUIControlUtils.showNavigationBar(windowInfo);
                }
            } else if (gi.k.d(honeyState, HomeScreen.Drag.INSTANCE)) {
                SystemUIControlUtils systemUIControlUtils2 = SystemUIControlUtils.INSTANCE;
                systemUIControlUtils2.hideStatusBar(windowInfo);
                CombinedDexInfo combinedDexInfo = this.combinedDexInfo;
                if (combinedDexInfo == null) {
                    gi.k.Z("combinedDexInfo");
                    throw null;
                }
                if (!combinedDexInfo.isDockedTaskbar().getValue().booleanValue()) {
                    systemUIControlUtils2.hideNavigationBar(windowInfo);
                }
            } else {
                if (gi.k.d(honeyState, HomeScreen.Edit.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.Select.INSTANCE)) {
                    SystemUIControlUtils.INSTANCE.hideStatusBar(windowInfo);
                } else if (gi.k.d(honeyState, HomeScreen.WidgetList.INSTANCE)) {
                    SystemUIControlUtils.INSTANCE.showStatusBar(windowInfo);
                }
            }
            HomeScreen homeScreen = honeyState instanceof HomeScreen ? (HomeScreen) honeyState : null;
            boolean supportWhiteBg = homeScreen != null ? homeScreen.getSupportWhiteBg() : true;
            HoneyWindowController honeyWindowController2 = this.honeyWindowController;
            if (honeyWindowController2 == null) {
                gi.k.Z("honeyWindowController");
                throw null;
            }
            Window windowInfo2 = honeyWindowController2.getWindowInfo(getContext());
            View decorView = windowInfo2 != null ? windowInfo2.getDecorView() : null;
            WhiteBgColorUpdater whiteBgColorUpdater = this.f25358m;
            HoneyType honeyType = HoneyType.HOME_SCREEN;
            View view = decorView;
            boolean z2 = supportWhiteBg;
            WhiteBgColorUpdater.changeWhiteBgSystemUIColor$default(whiteBgColorUpdater, view, 2, z2, false, honeyType.getType(), 8, null);
            WhiteBgColorUpdater.changeWhiteBgSystemUIColor$default(this.f25358m, view, 3, z2, false, honeyType.getType(), 8, null);
        }
    }

    public final void r(float f10, HoneyState honeyState, um.f fVar) {
        gi.k.m(honeyState, "honeyState");
        Iterator<T> it = getHoneys().iterator();
        while (it.hasNext()) {
            ((Honey) it.next()).changeState(honeyState, f10);
        }
        if (gi.k.d(honeyState, HomeScreen.Normal.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.Edit.INSTANCE)) {
            d().a(honeyState, this.f25370z, f10);
        } else {
            if (gi.k.d(honeyState, HomeScreen.Drag.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.Grid.INSTANCE)) {
                d().a(honeyState, this.f25370z, f10);
                BackgroundManager backgroundManager = getBackgroundManager();
                Resources resources = ContextExtensionKt.getHomeContext(getContext()).getResources();
                gi.k.l(resources, "context.getHomeContext().resources");
                BackgroundManager.DefaultImpls.setProgress$default(backgroundManager, resources, honeyState, f10, this.f25369y, false, 16, null);
            }
        }
        c().changeSelectStateProgress(this.f25370z, honeyState, f10);
        if (fVar != null) {
            Resources resources2 = ContextExtensionKt.getHomeContext(getContext()).getResources();
            gi.k.l(resources2, "context.getHomeContext().resources");
            fVar.invoke(resources2, honeyState, Float.valueOf(f10));
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void refresh(int i6) {
        List<Honey> honeys = getHoneys();
        ArrayList arrayList = new ArrayList();
        for (Object obj : honeys) {
            if (obj instanceof HoneyPot) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((HoneyPot) it.next()).refresh(i6);
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void setCurrentHoneyState(HoneyState honeyState) {
        gi.k.m(honeyState, "<set-?>");
        this.f25370z = honeyState;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void show(HoneyState honeyState, boolean z2, um.f fVar) {
        boolean z3;
        Object next;
        gi.k.m(honeyState, "honeyState");
        LogTagBuildersKt.info(this, "show state: " + honeyState + "  screenShow: " + d().f6946p.getValue());
        HomescreenViewModel homescreenViewModelD = d();
        MutableLiveData mutableLiveData = homescreenViewModelD.f6945o;
        if (gi.k.d(mutableLiveData.getValue(), Boolean.FALSE)) {
            if (z2) {
                homescreenViewModelD.e();
            }
            mutableLiveData.setValue(Boolean.TRUE);
            z3 = true;
        } else {
            z3 = false;
        }
        if (z3) {
            if (getAccessibilityUtils().isScreenReaderEnabled()) {
                Iterator<T> it = getHoneys().iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!gi.k.d(((Honey) next).getType(), HoneyType.WORKSPACE.getType()));
                Honey honey = (Honey) next;
                if (honey != null) {
                    honey.announceForShow();
                }
            }
            q(this.f25370z);
            this.G = honeyState;
            g(honeyState);
            if (fVar != null) {
                Resources resources = ContextExtensionKt.getHomeContext(getContext()).getResources();
                gi.k.l(resources, "context.getHomeContext().resources");
                fVar.invoke(resources, honeyState, Float.valueOf(1.0f));
            }
        }
        if (gi.k.d(this.f25370z, honeyState)) {
            return;
        }
        a(this, honeyState, 0L, false, 0.0f, false, fVar, false, 92);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void updateData(HoneyData honeyData) {
        gi.k.m(honeyData, "honeyData");
        Bundle bundleData = honeyData.getBundleData();
        boolean z2 = false;
        if (bundleData != null && bundleData.getBoolean(BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_PREVIEW)) {
            z2 = true;
        }
        this.C = z2;
        LogTagBuildersKt.info(this, "updateData " + getHoneyData());
        getHoneyData().setBundleData(honeyData.getBundleData());
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void changeState(HoneyState honeyState, float f10) {
        gi.k.m(honeyState, "honeyState");
        Iterator<T> it = getHoneys().iterator();
        while (it.hasNext()) {
            ((Honey) it.next()).changeState(honeyState, f10);
        }
    }
}
