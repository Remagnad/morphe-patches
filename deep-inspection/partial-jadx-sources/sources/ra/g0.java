package ra;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Dialog;
import android.app.DialogFragment;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.text.SpannableString;
import android.text.style.ImageSpan;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.DragEvent;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.appcompat.widget.f2;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelLazy;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.di.HoneyComponent;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.performance.JankWrapper;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.SupportedGridStyle;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.sdk.ActivityResultInfo;
import com.honeyspace.sdk.AddWidgetMode;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.AppTransitionListener;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.FinderScreen;
import com.honeyspace.sdk.FolderMode;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyBackground;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.HoneyWindowController;
import com.honeyspace.sdk.ItemSearchable;
import com.honeyspace.sdk.KeyEventActionReceiver;
import com.honeyspace.sdk.MaintainingUIMode;
import com.honeyspace.sdk.MultiSelectModel;
import com.honeyspace.sdk.MultiSelectModelSupplier;
import com.honeyspace.sdk.OpenFolderMode;
import com.honeyspace.sdk.SelectMode;
import com.honeyspace.sdk.SupportAlphabeticOrderOnly;
import com.honeyspace.sdk.SupportAppscreenGrid;
import com.honeyspace.sdk.VerticalSwipeable;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.sdk.source.entity.ThemeItem;
import com.honeyspace.sdk.transition.CloseTarget;
import com.honeyspace.sdk.transition.ContentsAnimation;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.transition.utils.GraphicsUtils;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.Scrollable;
import com.honeyspace.ui.common.data.WidgetListOption;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.dex.DexSupportKt;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.entity.UiLifecycleObserver;
import com.honeyspace.ui.common.touch.TouchController;
import com.honeyspace.ui.common.util.SystemUIControlUtils;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.honeypots.appscreen.presentation.AppsSearchBar;
import com.honeyspace.ui.honeypots.appscreen.presentation.AppscreenContainerView;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.ScreenGridViewModel;
import com.samsung.android.gtscell.data.FieldName;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import gi.k;
import java.io.PrintWriter;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import javax.inject.Inject;
import ka.t1;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import ra.g0;
import ra.y;
import ra.z;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class g0 extends HoneyPot implements HoneyScreen, KeyEventActionReceiver, View.OnUnhandledKeyEventListener, View.OnDragListener, AppTransitionListener, MultiSelectModelSupplier {
    public MultiSelectPanelBinding A;
    public oa.i B;
    public oa.m C;
    public oa.k D;
    public oa.e E;
    public oa.c F;
    public oa.a G;
    public AppscreenContainerView H;
    public boolean I;
    public final e J;
    public final e K;

    @Inject
    public ta.c appscreenMultiselectPanel;

    @Inject
    public ta.d appscreenSALogging;

    @Inject
    public CombinedDexInfo combinedDexInfo;

    @Inject
    public CoroutineDispatcher defaultDispatcher;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySharedData f21483e;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final QuickOptionUtil f21484h;

    @Inject
    public HoneyDataSource honeyDataSource;

    @Inject
    public HoneyWindowController honeyWindowController;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final PreferenceDataSource f21485i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final WhiteBgColorUpdater f21486j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CoverSyncHelper f21487k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final CommonSettingsDataSource f21488l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final DeviceStatusSource f21489m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final SupportedGridStyle f21490n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final TaskbarUtil f21491o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f21492p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f21493q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public HoneyState f21494r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final ViewModelLazy f21495s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final ViewModelLazy f21496t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f21497u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public h f21498v;
    public p0 w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public f2 f21499x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public String f21500y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public oa.g f21501z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Type inference failed for: r1v7, types: [ra.e] */
    /* JADX WARN: Type inference failed for: r1v8, types: [ra.e] */
    @Inject
    public g0(Context context, HoneySharedData honeySharedData, QuickOptionUtil quickOptionUtil, PreferenceDataSource preferenceDataSource, WhiteBgColorUpdater whiteBgColorUpdater, CoverSyncHelper coverSyncHelper, CommonSettingsDataSource commonSettingsDataSource, DeviceStatusSource deviceStatusSource, SupportedGridStyle supportedGridStyle, TaskbarUtil taskbarUtil) {
        super(context, null, 2, null);
        gi.k.m(context, "context");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        gi.k.m(whiteBgColorUpdater, "whiteBgColorUpdater");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        gi.k.m(commonSettingsDataSource, "commonSettingsDataSource");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        gi.k.m(supportedGridStyle, "supportedGridStyle");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f21483e = honeySharedData;
        this.f21484h = quickOptionUtil;
        this.f21485i = preferenceDataSource;
        this.f21486j = whiteBgColorUpdater;
        this.f21487k = coverSyncHelper;
        this.f21488l = commonSettingsDataSource;
        this.f21489m = deviceStatusSource;
        this.f21490n = supportedGridStyle;
        this.f21491o = taskbarUtil;
        this.f21492p = "AppscreenPot";
        this.f21493q = context.hashCode();
        this.f21494r = AppScreen.Normal.INSTANCE;
        d0 d0Var = new d0(this);
        this.f21495s = new ViewModelLazy(kotlin.jvm.internal.a0.a(AppscreenViewModel.class), new r9.l(this, 3), d0Var, null, 8, null);
        e0 e0Var = new e0(this);
        this.f21496t = new ViewModelLazy(kotlin.jvm.internal.a0.a(ScreenGridViewModel.class), new r9.l(this, 4), e0Var, null, 8, null);
        this.f21500y = PreferenceDataSource.SortType.CUSTOM_GRID.name();
        final int i6 = 0;
        this.J = new View.OnKeyListener(this) { // from class: ra.e

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ g0 f21474h;

            {
                this.f21474h = this;
            }

            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i10, KeyEvent keyEvent) {
                oa.q qVar;
                ImageButton imageButton;
                int i11 = i6;
                g0 g0Var = this.f21474h;
                switch (i11) {
                    case 0:
                        gi.k.m(g0Var, "this$0");
                        gi.k.m(keyEvent, "event");
                        if (keyEvent.getAction() == 1 || i10 == 4 || i10 == 61 || i10 == 82 || i10 == 111 || i10 == 24 || i10 == 25) {
                            return false;
                        }
                        switch (i10) {
                            case 19:
                            case 21:
                                break;
                            case 20:
                            case 22:
                                return false;
                            default:
                                switch (i10) {
                                    case 268:
                                    case 269:
                                    case 270:
                                    case 271:
                                        break;
                                    default:
                                        g0Var.q();
                                        break;
                                }
                                break;
                        }
                        return true;
                    default:
                        gi.k.m(g0Var, "this$0");
                        gi.k.m(keyEvent, "event");
                        if (keyEvent.getAction() == 1 || i10 != 22) {
                            return false;
                        }
                        oa.a aVar = g0Var.G;
                        return aVar != null && (qVar = aVar.f18764j) != null && (imageButton = qVar.f18831h) != null && imageButton.hasFocus();
                }
            }
        };
        final int i10 = 1;
        this.K = new View.OnKeyListener(this) { // from class: ra.e

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ g0 f21474h;

            {
                this.f21474h = this;
            }

            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i11, KeyEvent keyEvent) {
                oa.q qVar;
                ImageButton imageButton;
                int i12 = i10;
                g0 g0Var = this.f21474h;
                switch (i12) {
                    case 0:
                        gi.k.m(g0Var, "this$0");
                        gi.k.m(keyEvent, "event");
                        if (keyEvent.getAction() == 1 || i11 == 4 || i11 == 61 || i11 == 82 || i11 == 111 || i11 == 24 || i11 == 25) {
                            return false;
                        }
                        switch (i11) {
                            case 19:
                            case 21:
                                break;
                            case 20:
                            case 22:
                                return false;
                            default:
                                switch (i11) {
                                    case 268:
                                    case 269:
                                    case 270:
                                    case 271:
                                        break;
                                    default:
                                        g0Var.q();
                                        break;
                                }
                                break;
                        }
                        return true;
                    default:
                        gi.k.m(g0Var, "this$0");
                        gi.k.m(keyEvent, "event");
                        if (keyEvent.getAction() == 1 || i11 != 22) {
                            return false;
                        }
                        oa.a aVar = g0Var.G;
                        return aVar != null && (qVar = aVar.f18764j) != null && (imageButton = qVar.f18831h) != null && imageButton.hasFocus();
                }
            }
        };
    }

    /* JADX WARN: Code duplicated, block: B:157:0x0440  */
    /* JADX WARN: Code duplicated, block: B:162:0x0451  */
    /* JADX WARN: Code duplicated, block: B:164:0x0454  */
    /* JADX WARN: Code duplicated, block: B:165:0x0467  */
    /* JADX WARN: Code duplicated, block: B:180:0x04e1  */
    public static void b(final g0 g0Var, HoneyState honeyState, long j10, boolean z2, um.f fVar, boolean z3, int i6) {
        int iC;
        int i10;
        pa.c cVar;
        pa.c cVar2;
        oa.u uVar;
        AppsSearchBar appsSearchBar;
        h hVar;
        int i11;
        h hVar2;
        SupportedGridStyle supportedGridStyle;
        SupportedGridStyle supportedGridStyle2;
        String strK;
        SupportedGridStyle supportedGridStyle3;
        SupportedGridStyle supportedGridStyle4;
        SupportedGridStyle supportedGridStyle5;
        SupportedGridStyle supportedGridStyle6;
        boolean z9 = (i6 & 4) != 0 ? false : z2;
        um.f fVar2 = (i6 & 8) != 0 ? null : fVar;
        boolean z10 = (i6 & 16) != 0 ? false : z3;
        g0Var.getClass();
        kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
        zVar.f16619e = honeyState;
        if (g0Var.f21497u && (g0Var.f21494r instanceof OpenFolderMode) && gi.k.d(honeyState, AppScreen.Normal.INSTANCE) && gi.k.d(g0Var.g().f6729l.getValue(), Boolean.TRUE)) {
            zVar.f16619e = AppScreen.Drag.INSTANCE;
        } else if (gi.k.d(g0Var.f21494r, AppScreen.OpenFolder.INSTANCE) && gi.k.d(honeyState, AppScreen.Select.INSTANCE)) {
            zVar.f16619e = AppScreen.FolderSelect.INSTANCE;
        } else if (gi.k.d(g0Var.f21494r, AppScreen.OpenPopupFolder.INSTANCE) && gi.k.d(honeyState, AppScreen.Select.INSTANCE)) {
            zVar.f16619e = AppScreen.PopupFolderSelect.INSTANCE;
        }
        LogTagBuildersKt.info(g0Var, "changeState currentHoneyState: " + g0Var.f21494r + " changedState: " + zVar.f16619e);
        HoneyState honeyState2 = (HoneyState) zVar.f16619e;
        h hVar3 = g0Var.f21498v;
        if (!(hVar3 != null ? gi.k.d(hVar3.f21503b, honeyState2) : gi.k.d(g0Var.f21494r, honeyState2)) || z9) {
            if (gi.k.d(g0Var.g().f6729l.getValue(), Boolean.TRUE)) {
                BackgroundManager.DefaultImpls.updateProperties$default(g0Var.getBackgroundManager(), g0Var.f21493q, (HoneyBackground) zVar.f16619e, false, z10, 4, null);
            }
            HoneyState honeyState3 = (HoneyState) zVar.f16619e;
            final int i12 = 1;
            if (gi.k.d(honeyState3, AppScreen.Grid.INSTANCE)) {
                g0Var.o();
                LayoutInflater layoutInflater = g0Var.getLayoutInflater();
                int i13 = oa.g.f18787m;
                oa.g gVar = (oa.g) ViewDataBinding.inflateInternal(layoutInflater, R.layout.appscreen_grid_panel, null, false, DataBindingUtil.getDefaultComponent());
                FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
                gVar.c(g0Var.i());
                gVar.setLifecycleOwner(g0Var);
                View view = g0Var.getView();
                View root = gVar.getRoot();
                gi.k.l(root, "root");
                ViewExtensionKt.addView(view, root, layoutParams);
                ta.l lVar = g0Var.i().f6754r;
                if (lVar != null) {
                    ta.k kVar = lVar.f22989g;
                    Iterator it = kVar.f22982c.iterator();
                    while (it.hasNext()) {
                        g0Var.a((String) it.next(), gVar, false);
                    }
                    ScreenGridViewModel screenGridViewModelI = g0Var.i();
                    Point pointC = screenGridViewModelI.c();
                    int i14 = pointC.x;
                    int i15 = pointC.y;
                    boolean zE = screenGridViewModelI.e();
                    Locale locale = screenGridViewModelI.f6755s;
                    if (zE) {
                        ta.l lVar2 = screenGridViewModelI.f6754r;
                        String localeDigits = (lVar2 == null || (supportedGridStyle6 = lVar2.f22984b) == null) ? null : supportedGridStyle6.toLocaleDigits(i15, locale);
                        ta.l lVar3 = screenGridViewModelI.f6754r;
                        strK = com.honeyspace.ui.common.parser.a.k(localeDigits, "x", (lVar3 == null || (supportedGridStyle5 = lVar3.f22984b) == null) ? null : supportedGridStyle5.toLocaleDigits(i14, locale));
                    } else {
                        ta.l lVar4 = screenGridViewModelI.f6754r;
                        String localeDigits2 = (lVar4 == null || (supportedGridStyle4 = lVar4.f22984b) == null) ? null : supportedGridStyle4.toLocaleDigits(i14, locale);
                        ta.l lVar5 = screenGridViewModelI.f6754r;
                        strK = com.honeyspace.ui.common.parser.a.k(localeDigits2, "x", (lVar5 == null || (supportedGridStyle3 = lVar5.f22984b) == null) ? null : supportedGridStyle3.toLocaleDigits(i15, locale));
                    }
                    if (!kVar.f22982c.contains(strK)) {
                        g0Var.a(strK, gVar, true);
                    }
                }
                if (!z9) {
                    g0Var.i().f6750n.setValue("");
                }
                ScreenGridViewModel screenGridViewModelI2 = g0Var.i();
                Point pointC2 = screenGridViewModelI2.c();
                screenGridViewModelI2.f6756t = pointC2.x;
                screenGridViewModelI2.f6757u = pointC2.y;
                MutableLiveData mutableLiveData = screenGridViewModelI2.f6750n;
                if (String.valueOf(mutableLiveData.getValue()).length() == 0) {
                    if (screenGridViewModelI2.e()) {
                        ta.l lVar6 = screenGridViewModelI2.f6754r;
                        Locale locale2 = screenGridViewModelI2.f6755s;
                        String localeDigits3 = (lVar6 == null || (supportedGridStyle2 = lVar6.f22984b) == null) ? null : supportedGridStyle2.toLocaleDigits(screenGridViewModelI2.f6757u, locale2);
                        ta.l lVar7 = screenGridViewModelI2.f6754r;
                        mutableLiveData.setValue(localeDigits3 + "x" + ((lVar7 == null || (supportedGridStyle = lVar7.f22984b) == null) ? null : supportedGridStyle.toLocaleDigits(screenGridViewModelI2.f6756t, locale2)));
                    } else {
                        mutableLiveData.setValue(screenGridViewModelI2.d());
                    }
                    screenGridViewModelI2.f6752p.setValue(Boolean.FALSE);
                }
                if (g0Var.l()) {
                    gVar.f18791j.setBackgroundResource(R.drawable.panel_btn_bg);
                    gVar.f18790i.setBackgroundResource(R.drawable.panel_btn_bg);
                }
                g0Var.f21501z = gVar;
            } else if (honeyState3 instanceof SelectMode) {
                MultiSelectPanelBinding multiSelectPanelBindingInflate = MultiSelectPanelBinding.inflate(g0Var.getLayoutInflater());
                FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, -2);
                multiSelectPanelBindingInflate.setVm(g0Var.e());
                if (g0Var.l()) {
                    Rect rect = new Rect(g0Var.getContext().getResources().getDimensionPixelSize(R.dimen.multi_select_panel_bg_textview_padding_left), g0Var.getContext().getResources().getDimensionPixelSize(R.dimen.multi_select_panel_bg_textview_padding_top), g0Var.getContext().getResources().getDimensionPixelSize(R.dimen.multi_select_panel_bg_textview_padding_right), g0Var.getContext().getResources().getDimensionPixelSize(R.dimen.multi_select_panel_bg_textview_padding_bottom));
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
                View view2 = g0Var.getView();
                View root2 = multiSelectPanelBindingInflate.getRoot();
                gi.k.l(root2, "root");
                ViewExtensionKt.addView(view2, root2, layoutParams2);
                multiSelectPanelBindingInflate.setLifecycleOwner(g0Var);
                g0Var.A = multiSelectPanelBindingInflate;
            } else {
                if (!gi.k.d(honeyState3, AppScreen.CleanUp.INSTANCE)) {
                    if (gi.k.d(honeyState3, AppScreen.Drag.INSTANCE) && !g0Var.f21488l.getWorkspaceLock().getValue().booleanValue() && g0Var.g().a()) {
                        LayoutInflater layoutInflater2 = g0Var.getLayoutInflater();
                        int i16 = oa.m.f18814k;
                        oa.m mVar = (oa.m) ViewDataBinding.inflateInternal(layoutInflater2, R.layout.drag_guide_top_panel, null, false, DataBindingUtil.getDefaultComponent());
                        FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(-1, -1);
                        pa.d dVar = g0Var.g().J;
                        if (dVar == null || (cVar2 = dVar.f19933f) == null) {
                            iC = 0;
                        } else {
                            iC = cVar2.c();
                            oa.e eVar = g0Var.E;
                            int height = (eVar == null || (uVar = eVar.f18783h) == null || (appsSearchBar = uVar.f18841e) == null) ? 0 : appsSearchBar.getHeight();
                            if (iC > height) {
                                iC = height;
                            }
                        }
                        layoutParams3.height = iC;
                        mVar.d(g0Var.g());
                        mVar.c(pa.a.TOP);
                        View view3 = g0Var.getView();
                        View root3 = mVar.getRoot();
                        gi.k.l(root3, "root");
                        ViewExtensionKt.addView(view3, root3, layoutParams3);
                        mVar.setLifecycleOwner(g0Var);
                        g0Var.C = mVar;
                        LayoutInflater layoutInflater3 = g0Var.getLayoutInflater();
                        int i17 = oa.k.f18806j;
                        i10 = 0;
                        oa.k kVar2 = (oa.k) ViewDataBinding.inflateInternal(layoutInflater3, R.layout.drag_guide_bottom_panel, null, false, DataBindingUtil.getDefaultComponent());
                        FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams(-1, -1);
                        layoutParams4.gravity = 80;
                        pa.d dVar2 = g0Var.g().J;
                        layoutParams4.height = (dVar2 == null || (cVar = dVar2.f19933f) == null) ? 0 : cVar.f19927d;
                        kVar2.d(g0Var.g());
                        kVar2.c(pa.a.BOTTOM);
                        View view4 = g0Var.getView();
                        View root4 = kVar2.getRoot();
                        gi.k.l(root4, "root");
                        ViewExtensionKt.addView(view4, root4, layoutParams4);
                        kVar2.setLifecycleOwner(g0Var);
                        g0Var.D = kVar2;
                    }
                    g0Var.s((HoneyState) zVar.f16619e);
                    hVar = g0Var.f21498v;
                    if (hVar != null && hVar.a().isRunning()) {
                        LogTagBuildersKt.info(g0Var, "cancel changing state");
                        hVar2 = g0Var.f21498v;
                        if (hVar2 != null) {
                            i12 = (gi.k.d(hVar2.f21502a, AppScreen.Normal.INSTANCE) || !(hVar2.f21503b instanceof OpenFolderMode)) ? i10 : 1;
                        }
                        if (i12 != 0) {
                            hVar.c((HoneyState) zVar.f16619e);
                            hVar.b();
                            hVar.a().reverse();
                            return;
                        }
                        hVar.a().cancel();
                    }
                    if (z9 || !(honeyState instanceof AddWidgetMode)) {
                        zVar = zVar;
                        fVar2 = fVar2;
                    } else {
                        HoneyType honeyType = HoneyType.WIDGETLIST;
                        Honey child = g0Var.getChild(honeyType.getType());
                        if (child == null) {
                            i11 = -1;
                            child = HoneyPot.createHoney$default(g0Var, null, honeyType.getType(), 0, uh.a.O(new WidgetListOption(null, null, honeyState, false, null, null, 0, null, null, 507, null)), 5, null);
                        } else {
                            i11 = -1;
                        }
                        if (child != null) {
                            View view5 = child.getView();
                            if (!gi.k.d(view5.getParent(), g0Var.getRootView())) {
                                FrameLayout.LayoutParams layoutParams5 = new FrameLayout.LayoutParams(i11, i11);
                                View rootView = g0Var.getRootView();
                                if (rootView != null) {
                                    ViewExtensionKt.addView(rootView, view5, layoutParams5);
                                }
                            }
                        }
                    }
                    HoneyState honeyState4 = g0Var.f21494r;
                    HoneyState honeyState5 = (HoneyState) zVar.f16619e;
                    int i18 = 2;
                    ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
                    valueAnimatorOfFloat.setDuration(j10);
                    kotlin.jvm.internal.z zVar2 = zVar;
                    valueAnimatorOfFloat.addUpdateListener(new com.honeyspace.common.ui.window.a(g0Var, zVar2, valueAnimatorOfFloat, fVar2, 1));
                    valueAnimatorOfFloat.addListener(new t1(g0Var, zVar2, j10, 1));
                    valueAnimatorOfFloat.addListener(new r8.h(g0Var, zVar, i18, fVar2));
                    valueAnimatorOfFloat.addListener(new r8.j(i18, g0Var, zVar));
                    h hVar4 = new h(honeyState4, honeyState5, valueAnimatorOfFloat);
                    hVar4.a().start();
                    g0Var.f21498v = hVar4;
                }
                LayoutInflater layoutInflater4 = g0Var.getLayoutInflater();
                int i19 = oa.i.f18799k;
                final int i20 = 0;
                oa.i iVar = (oa.i) ViewDataBinding.inflateInternal(layoutInflater4, R.layout.clean_up_button, null, false, DataBindingUtil.getDefaultComponent());
                LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
                iVar.c(g0Var.g());
                View view6 = g0Var.getView();
                View root5 = iVar.getRoot();
                gi.k.l(root5, "root");
                ViewExtensionKt.addView(view6, root5, layoutParams6);
                View.OnClickListener onClickListener = new View.OnClickListener(g0Var) { // from class: ra.g

                    /* JADX INFO: renamed from: h, reason: collision with root package name */
                    public final /* synthetic */ g0 f21482h;

                    {
                        this.f21482h = g0Var;
                    }

                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view7) {
                        int i21 = i20;
                        g0 g0Var2 = this.f21482h;
                        switch (i21) {
                            case 0:
                                gi.k.m(g0Var2, "this$0");
                                BuildersKt__Builders_commonKt.launch$default(g0Var2.getHoneyPotScope(), null, null, new q(g0Var2, null), 3, null);
                                break;
                            default:
                                gi.k.m(g0Var2, "this$0");
                                BuildersKt__Builders_commonKt.launch$default(g0Var2.getHoneyPotScope(), null, null, new r(g0Var2, null), 3, null);
                                break;
                        }
                    }
                };
                TextView textView4 = iVar.f18802i;
                textView4.setOnClickListener(onClickListener);
                View.OnClickListener onClickListener2 = new View.OnClickListener(g0Var) { // from class: ra.g

                    /* JADX INFO: renamed from: h, reason: collision with root package name */
                    public final /* synthetic */ g0 f21482h;

                    {
                        this.f21482h = g0Var;
                    }

                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view7) {
                        int i21 = i12;
                        g0 g0Var2 = this.f21482h;
                        switch (i21) {
                            case 0:
                                gi.k.m(g0Var2, "this$0");
                                BuildersKt__Builders_commonKt.launch$default(g0Var2.getHoneyPotScope(), null, null, new q(g0Var2, null), 3, null);
                                break;
                            default:
                                gi.k.m(g0Var2, "this$0");
                                BuildersKt__Builders_commonKt.launch$default(g0Var2.getHoneyPotScope(), null, null, new r(g0Var2, null), 3, null);
                                break;
                        }
                    }
                };
                TextView textView5 = iVar.f18800e;
                textView5.setOnClickListener(onClickListener2);
                if (g0Var.l()) {
                    textView5.setBackgroundResource(R.drawable.panel_btn_bg);
                    textView4.setBackgroundResource(R.drawable.panel_btn_bg);
                }
                iVar.setLifecycleOwner(g0Var);
                g0Var.B = iVar;
            }
            i10 = 0;
            g0Var.s((HoneyState) zVar.f16619e);
            hVar = g0Var.f21498v;
            if (hVar != null) {
                LogTagBuildersKt.info(g0Var, "cancel changing state");
                hVar2 = g0Var.f21498v;
                if (hVar2 != null) {
                    if (gi.k.d(hVar2.f21502a, AppScreen.Normal.INSTANCE)) {
                    }
                }
                if (i12 != 0) {
                    hVar.c((HoneyState) zVar.f16619e);
                    hVar.b();
                    hVar.a().reverse();
                    return;
                }
                hVar.a().cancel();
            }
            if (z9) {
                zVar = zVar;
                fVar2 = fVar2;
            } else {
                zVar = zVar;
                fVar2 = fVar2;
            }
            HoneyState honeyState6 = g0Var.f21494r;
            HoneyState honeyState7 = (HoneyState) zVar.f16619e;
            int i110 = 2;
            ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(0.0f, 1.0f);
            valueAnimatorOfFloat2.setDuration(j10);
            kotlin.jvm.internal.z zVar3 = zVar;
            valueAnimatorOfFloat2.addUpdateListener(new com.honeyspace.common.ui.window.a(g0Var, zVar3, valueAnimatorOfFloat2, fVar2, 1));
            valueAnimatorOfFloat2.addListener(new t1(g0Var, zVar3, j10, 1));
            valueAnimatorOfFloat2.addListener(new r8.h(g0Var, zVar, i110, fVar2));
            valueAnimatorOfFloat2.addListener(new r8.j(i110, g0Var, zVar));
            h hVar5 = new h(honeyState6, honeyState7, valueAnimatorOfFloat2);
            hVar5.a().start();
            g0Var.f21498v = hVar5;
        }
    }

    public static void n(String str) {
        SALoggingUtils.INSTANCE.sendEvent(SALogging.Constants.Screen.FINDER_PAGE, (12 & 2) != 0 ? "" : SALogging.Constants.Event.START_FINDER_FROM, (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : nm.u.v0(new mm.f("det", str)));
    }

    public final void a(String str, oa.g gVar, boolean z2) {
        LayoutInflater layoutInflater = getLayoutInflater();
        int i6 = oa.o.f18823j;
        oa.o oVar = (oa.o) ViewDataBinding.inflateInternal(layoutInflater, R.layout.grid_button, null, false, DataBindingUtil.getDefaultComponent());
        oVar.c(str);
        oVar.d(i());
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -1);
        layoutParams.weight = 1.0f;
        CharSequence charSequence = str;
        if (z2) {
            SpannableString spannableString = new SpannableString(android.support.v4.media.e.q(" ", str));
            Drawable drawable = getContext().getResources().getDrawable(R.drawable.homescreen_ic_navi_grid_homeup, null);
            int dimensionPixelSize = getContext().getResources().getDimensionPixelSize(R.dimen.screen_grid_panel_grid_button_text_size);
            drawable.setBounds(0, 0, dimensionPixelSize, dimensionPixelSize);
            spannableString.setSpan(new ImageSpan(drawable, 2), 0, 1, 33);
            charSequence = spannableString;
        }
        oVar.f18824e.setText(charSequence);
        oVar.setLifecycleOwner(this);
        gVar.f18789h.addView(oVar.getRoot(), layoutParams);
    }

    public final void c(View view) {
        p0 p0Var = this.w;
        if (p0Var != null) {
            PopupWindow popupWindow = p0Var.f21549g;
            if (popupWindow.isShowing()) {
                popupWindow.dismiss();
            }
        }
        final int i6 = 0;
        final p0 p0Var2 = new p0(view, getLayoutInflater(), this.f21485i, f(), getAccessibilityUtils(), new j(this, 0));
        this.w = p0Var2;
        int i10 = oa.y.f18847m;
        final oa.y yVar = (oa.y) ViewDataBinding.inflateInternal(p0Var2.f21544b, R.layout.sort_popup, null, false, DataBindingUtil.getDefaultComponent());
        gi.k.l(yVar, "inflate(layoutInflater)");
        View view2 = p0Var2.f21543a;
        Context context = view2.getContext();
        gi.k.l(context, "parent.context");
        PreferenceDataSource preferenceDataSource = p0Var2.f21545c;
        String value = preferenceDataSource.getApplistSortType().getValue();
        PreferenceDataSource.SortType sortType = PreferenceDataSource.SortType.ALPHABETIC_GRID;
        TextView textView = gi.k.d(value, sortType.name()) ? yVar.f18851j : yVar.f18853l;
        Resources resources = textView.getResources();
        TypedValue typedValue = new TypedValue();
        final int i11 = 1;
        context.getTheme().resolveAttribute(android.R.attr.colorPrimaryDark, typedValue, true);
        textView.setTextColor(resources.getColor(typedValue.resourceId, context.getTheme()));
        mm.j jVar = p0Var2.f21550h;
        boolean zIsDefaultTheme = ((OpenThemeDataSource) jVar.getValue()).isDefaultTheme();
        ThemeItem themeItem = ThemeItem.TW_DROPDOWN_IC_CHECK;
        boolean z2 = ((OpenThemeDataSource) jVar.getValue()).loadDrawable(themeItem) != null;
        ImageView imageView = gi.k.d(preferenceDataSource.getApplistSortType().getValue(), sortType.name()) ? yVar.f18850i : yVar.f18852k;
        if (zIsDefaultTheme || !z2) {
            imageView.setImageDrawable(context.getResources().getDrawable(R.drawable.tw_dropdown_ic_check, null));
            imageView.setColorFilter(GraphicsUtils.INSTANCE.getAttrColor(context, android.R.attr.colorPrimaryDark));
        } else {
            imageView.setImageDrawable(((OpenThemeDataSource) jVar.getValue()).loadDrawable(themeItem));
        }
        p0Var2.a(yVar, context);
        yVar.f18848e.setOnClickListener(new View.OnClickListener() { // from class: ra.m0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                int i12 = i6;
                oa.y yVar2 = yVar;
                p0 p0Var3 = p0Var2;
                switch (i12) {
                    case 0:
                        gi.k.m(p0Var3, "this$0");
                        gi.k.m(yVar2, "$binding");
                        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(p0Var3.f21543a), null, null, new n0(p0Var3, yVar2, view3, null), 3, null);
                        p0Var3.f21546d.b(SALogging.Constants.Screen.APPS_SORT_STATUS, SALogging.Constants.Event.APPS_SORT_STATUS, "2");
                        break;
                    default:
                        gi.k.m(p0Var3, "this$0");
                        gi.k.m(yVar2, "$binding");
                        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(p0Var3.f21543a), null, null, new o0(p0Var3, yVar2, view3, null), 3, null);
                        p0Var3.f21546d.b(SALogging.Constants.Screen.APPS_SORT_STATUS, SALogging.Constants.Event.APPS_SORT_STATUS, "1");
                        break;
                }
            }
        });
        yVar.f18849h.setOnClickListener(new View.OnClickListener() { // from class: ra.m0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                int i12 = i11;
                oa.y yVar2 = yVar;
                p0 p0Var3 = p0Var2;
                switch (i12) {
                    case 0:
                        gi.k.m(p0Var3, "this$0");
                        gi.k.m(yVar2, "$binding");
                        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(p0Var3.f21543a), null, null, new n0(p0Var3, yVar2, view3, null), 3, null);
                        p0Var3.f21546d.b(SALogging.Constants.Screen.APPS_SORT_STATUS, SALogging.Constants.Event.APPS_SORT_STATUS, "2");
                        break;
                    default:
                        gi.k.m(p0Var3, "this$0");
                        gi.k.m(yVar2, "$binding");
                        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(p0Var3.f21543a), null, null, new o0(p0Var3, yVar2, view3, null), 3, null);
                        p0Var3.f21546d.b(SALogging.Constants.Screen.APPS_SORT_STATUS, SALogging.Constants.Event.APPS_SORT_STATUS, "1");
                        break;
                }
            }
        });
        yVar.getRoot().measure(0, 0);
        PopupWindow popupWindow2 = p0Var2.f21549g;
        popupWindow2.setContentView(yVar.getRoot());
        popupWindow2.showAsDropDown(view2, (view2.getResources().getConfiguration().getLayoutDirection() == 1 ? 1 : 0) != 0 ? -view2.getRight() : view2.getRight() - yVar.getRoot().getMeasuredWidth(), -view2.getHeight());
        popupWindow2.setOnDismissListener(new PopupWindow.OnDismissListener() { // from class: ra.l0
            @Override // android.widget.PopupWindow.OnDismissListener
            public final void onDismiss() {
                p0 p0Var3 = p0Var2;
                gi.k.m(p0Var3, "this$0");
                p0Var3.f21548f.mo181invoke();
            }
        });
        g().D = true;
        ta.d dVarF = f();
        SettingsKey settingsKey = ta.d.f22951e;
        dVarF.b(SALogging.Constants.Screen.APPS_PAGE, SALogging.Constants.Event.APPS_SORT, "");
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void cancelState() {
        ValueAnimator valueAnimator;
        h hVar = this.f21498v;
        if (hVar == null || (valueAnimator = hVar.f21504c) == null) {
            return;
        }
        valueAnimator.cancel();
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void changeState(HoneyState honeyState, boolean z2, float f10, boolean z3, um.f fVar) {
        long j10;
        gi.k.m(honeyState, "honeyState");
        if (gi.k.d(honeyState, AppScreen.Grid.INSTANCE) || !z2) {
            j10 = 0;
        } else {
            j10 = honeyState instanceof OpenFolderMode ? 350L : 300L;
        }
        b(this, honeyState, j10, false, fVar, false, 20);
    }

    @Override // com.honeyspace.sdk.BackgroundEffectOperator
    public final void checkAndUpdateBackgroundEffect(boolean z2) {
        HoneyScreen.DefaultImpls.checkAndUpdateBackgroundEffect(this, z2);
    }

    @Override // com.honeyspace.sdk.ConfigurationHandler
    public final void configurationChanged(Configuration configuration, int i6, boolean z2) {
        mm.n nVar;
        ViewParent parent;
        f2 f2Var;
        gi.k.m(configuration, FieldName.CONFIG);
        LogTagBuildersKt.info(this, "configurationChanged " + configuration);
        g().k();
        e().updateLayoutStyle();
        if (gi.k.d(this.f21494r, AppScreen.PopupFolderSelect.INSTANCE)) {
            getHoneyScreenManager().gotoScreen(AppScreen.Normal.INSTANCE);
        }
        if (QuickOptionUtil.Companion.isShowQuickOption()) {
            this.f21484h.close();
        }
        Object obj = null;
        if (g().g() && (f2Var = this.f21499x) != null && f2Var.b()) {
            this.f21499x = null;
            f2Var.a();
        }
        if (i6 == 512 && (this.f21494r instanceof MaintainingUIMode)) {
            LogTagBuildersKt.info(this, "configurationChanged() ActivityInfo.CONFIG_UI_MODE only");
            oa.e eVar = this.E;
            if (eVar != null) {
                k(eVar);
            }
            for (Object obj2 : getHoneys()) {
                if (gi.k.d(((Honey) obj2).getType(), HoneyType.APPLIST.getType())) {
                    obj = obj2;
                    break;
                }
            }
            Honey honey = (Honey) obj;
            if (honey != null) {
                honey.onUiModeUpdated();
                return;
            }
            return;
        }
        clearHoneys();
        HoneyData honeyData = getHoneyData();
        Bundle bundle = new Bundle();
        bundle.putBoolean("isConfig", true);
        honeyData.setBundleData(bundle);
        View rootView = getRootView();
        if (rootView == null || (parent = rootView.getParent()) == null) {
            nVar = null;
        } else {
            ViewGroup viewGroup = (ViewGroup) parent;
            viewGroup.removeViewInLayout(getRootView());
            setRootView(null);
            viewGroup.addView(getView());
            nVar = mm.n.f17980a;
        }
        if (nVar == null) {
            LogTagBuildersKt.errorInfo(this, "configurationChanged spaceRootView is null");
        }
        HoneyState honeyState = this.f21494r;
        gi.k.k(honeyState, "null cannot be cast to non-null type com.honeyspace.sdk.AppScreen");
        setCurrentHoneyState(((AppScreen) honeyState).getReapplyState());
        HoneyState honeyState2 = this.f21494r;
        AppScreen.Normal normal = AppScreen.Normal.INSTANCE;
        boolean z3 = !gi.k.d(honeyState2, normal);
        if (ModelFeature.Companion.isFoldModel() && z2 && configuration.semDisplayDeviceType == 0) {
            setCurrentHoneyState(normal);
            b(this, this.f21494r, 0L, z3, null, true, 8);
        }
        b(this, this.f21494r, 0L, z3, null, true, 8);
        if (gi.k.d(this.f21494r, normal) && gi.k.d(g().b().getValue(), Boolean.TRUE)) {
            String str = getContext().getResources().getConfiguration().orientation == 2 ? "1" : "2";
            f().b(SALogging.Constants.Screen.APPS_PAGE, SALogging.Constants.Event.ROTATE_LAUNCHER, str);
            GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
            if (globalSettingsDataSource == null) {
                gi.k.Z("globalSettingsDataSource");
                throw null;
            }
            Object value = globalSettingsDataSource.get(ta.d.f22951e).getValue();
            gi.k.k(value, "null cannot be cast to non-null type kotlin.Int");
            if (((Integer) value).intValue() == 1) {
                f().b(SALogging.Constants.Screen.APPS_PAGE, SALogging.Constants.Event.ROTATE_LAUNCHER_SYSTEM, str);
            } else {
                f().b(SALogging.Constants.Screen.APPS_PAGE, SALogging.Constants.Event.ROTATE_LAUNCHER_MANUAL, str);
            }
        }
        getHoneyData().setBundleData(null);
    }

    /* JADX WARN: Type inference failed for: r5v1, types: [ra.u] */
    /* JADX WARN: Type inference failed for: r6v1, types: [ra.u] */
    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        int i6;
        LogTagBuildersKt.info(this, "createView itemId=" + getHoneyData().getId());
        final int i10 = 0;
        View viewInflate = getLayoutInflater().inflate(R.layout.appscreen, (ViewGroup) null, false);
        int i11 = oa.e.f18781j;
        oa.e eVar = (oa.e) ViewDataBinding.bind(DataBindingUtil.getDefaultComponent(), viewInflate, R.layout.appscreen);
        AppscreenViewModel appscreenViewModelG = g();
        ModelFeature.Companion companion = ModelFeature.Companion;
        final int i12 = 1;
        if (companion.isTabletModel()) {
            i6 = 2;
        } else if (companion.isFoldModel()) {
            i6 = 3;
        } else {
            i6 = companion.isFlipModel() ? 4 : 1;
        }
        appscreenViewModelG.i(new pa.d(getContext(), i6, this.f21489m, h()));
        eVar.c(appscreenViewModelG);
        eVar.setLifecycleOwner(this);
        this.E = eVar;
        boolean standAlone = getStandAlone();
        AppscreenContainerView appscreenContainerView = eVar.f18782e;
        if (standAlone) {
            Context context = getContext();
            Object obj = n0.g.f17990a;
            appscreenContainerView.setBackground(o0.b.b(context, R.drawable.appspanel_background));
        }
        gi.k.l(appscreenContainerView, "appsScreen");
        this.H = appscreenContainerView;
        HoneyComponent hiltComponent = getHiltComponent();
        if (hiltComponent != null) {
            a aVar = (a) EntryPoints.get(hiltComponent, a.class);
            AppscreenContainerView appscreenContainerView2 = this.H;
            if (appscreenContainerView2 == null) {
                gi.k.Z("appScreenView");
                throw null;
            }
            gl.o oVar = (gl.o) aVar;
            appscreenContainerView2.accessibilityUtils = (AccessibilityUtils) oVar.f12313e.f12478g0.get();
            gl.q qVar = oVar.f12314f;
            appscreenContainerView2.saLogging = (ta.d) qVar.f12348c2.get();
            appscreenContainerView2.preferenceDataSource = qVar.f12349d;
        }
        getDaggerComponent();
        eVar.executePendingBindings();
        HoneyScreenManager honeyScreenManager = getHoneyScreenManager();
        ?? r10 = new kotlin.jvm.internal.q(i10, this) { // from class: ra.u

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public final /* synthetic */ int f21559e;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(this, g0.class, "isChildScrolling", "isChildScrolling()Z", 0);
                this.f21559e = i10;
                if (i10 != 1) {
                } else {
                    super(this, g0.class, "verticalSwipeable", "getVerticalSwipeable()Z", 0);
                }
            }

            @Override // kotlin.jvm.internal.q, bn.k
            public final Object get() {
                boolean z2;
                switch (this.f21559e) {
                    case 0:
                        return Boolean.valueOf(((g0) this.receiver).m());
                    default:
                        List<Honey> honeys = ((g0) this.receiver).getHoneys();
                        if ((honeys instanceof Collection) && honeys.isEmpty()) {
                            z2 = false;
                        } else {
                            Iterator<T> it = honeys.iterator();
                            while (it.hasNext()) {
                                if (((Honey) it.next()) instanceof VerticalSwipeable) {
                                    z2 = true;
                                }
                            }
                            z2 = false;
                        }
                        return Boolean.valueOf(z2);
                }
            }
        };
        ?? r11 = new kotlin.jvm.internal.q(i12, this) { // from class: ra.u

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public final /* synthetic */ int f21559e;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(this, g0.class, "isChildScrolling", "isChildScrolling()Z", 0);
                this.f21559e = i12;
                if (i12 != 1) {
                } else {
                    super(this, g0.class, "verticalSwipeable", "getVerticalSwipeable()Z", 0);
                }
            }

            @Override // kotlin.jvm.internal.q, bn.k
            public final Object get() {
                boolean z2;
                switch (this.f21559e) {
                    case 0:
                        return Boolean.valueOf(((g0) this.receiver).m());
                    default:
                        List<Honey> honeys = ((g0) this.receiver).getHoneys();
                        if ((honeys instanceof Collection) && honeys.isEmpty()) {
                            z2 = false;
                        } else {
                            Iterator<T> it = honeys.iterator();
                            while (it.hasNext()) {
                                if (((Honey) it.next()) instanceof VerticalSwipeable) {
                                    z2 = true;
                                }
                            }
                            z2 = false;
                        }
                        return Boolean.valueOf(z2);
                }
            }
        };
        AppscreenViewModel appscreenViewModelG2 = g();
        gi.k.m(honeyScreenManager, "honeyScreenManager");
        QuickOptionUtil quickOptionUtil = this.f21484h;
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(appscreenViewModelG2, "viewModel");
        appscreenContainerView.f6714k = quickOptionUtil;
        appscreenContainerView.f6711h = appscreenViewModelG2;
        ArrayList arrayList = appscreenContainerView.f6712i;
        Context context2 = appscreenContainerView.getContext();
        gi.k.l(context2, "context");
        arrayList.add(new sa.a(context2, honeyScreenManager, this, r10, r11, appscreenContainerView.getAccessibilityUtils(), appscreenContainerView.getSaLogging(), appscreenContainerView.getPreferenceDataSource()));
        if (getStandAlone()) {
            AppscreenViewModel.h(g(), false, 3);
        }
        appscreenContainerView.addOnUnhandledKeyEventListener(this);
        appscreenContainerView.setOnDragListener(this);
        k(eVar);
        if (Rune.Companion.getAPPS_SUPPORT_DISCOVER_TAB() && !gi.k.d(this.f21494r, AppScreen.Grid.INSTANCE)) {
            g().f6730m.setValue(Boolean.TRUE);
        }
        gi.k.l(viewInflate, "it");
        return viewInflate;
    }

    public final boolean d() {
        p0 p0Var = this.w;
        if (p0Var == null) {
            return false;
        }
        PopupWindow popupWindow = p0Var.f21549g;
        if (!popupWindow.isShowing()) {
            return false;
        }
        this.w = null;
        popupWindow.dismiss();
        ta.d dVarF = f();
        SettingsKey settingsKey = ta.d.f22951e;
        dVarF.b(SALogging.Constants.Screen.APPS_SORT_STATUS, SALogging.Constants.Event.APPS_SORT_CANCEL, "");
        return true;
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

    public final ta.c e() {
        ta.c cVar = this.appscreenMultiselectPanel;
        if (cVar != null) {
            return cVar;
        }
        gi.k.Z("appscreenMultiselectPanel");
        throw null;
    }

    public final ta.d f() {
        ta.d dVar = this.appscreenSALogging;
        if (dVar != null) {
            return dVar;
        }
        gi.k.Z("appscreenSALogging");
        throw null;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.transition.CloseTarget
    public final CloseTarget.Value findCloseTarget(CloseTarget.Key key, boolean z2) {
        gi.k.m(key, "key");
        Iterator<T> it = getHoneys().iterator();
        while (it.hasNext()) {
            CloseTarget.Value valueFindCloseTarget = ((Honey) it.next()).findCloseTarget(key, this.f21494r instanceof OpenFolderMode);
            if (valueFindCloseTarget != null) {
                return valueFindCloseTarget;
            }
        }
        return null;
    }

    public final AppscreenViewModel g() {
        return (AppscreenViewModel) this.f21495s.getValue();
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final int getContextHash() {
        return this.f21493q;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final HoneyState getCurrentChangeState() {
        h hVar = this.f21498v;
        return hVar != null ? hVar.f21503b : this.f21494r;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final HoneyState getCurrentHoneyState() {
        return this.f21494r;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View getMonitoringView() {
        return getRootView();
    }

    @Override // com.honeyspace.sdk.MultiSelectModelSupplier
    public final MultiSelectModel getMultiSelectModel() {
        return e();
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final HoneyScreen.Name getName() {
        return AppScreen.Normal.INSTANCE.getScreenName();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f21492p;
    }

    public final boolean h() {
        Honey parent = getParent();
        return gi.k.d(parent != null ? parent.getType() : null, HoneyType.OVERLAY_APPS.getType());
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void hide() {
        LogTagBuildersKt.info(this, "hide");
        g().f6728k.setValue(Boolean.FALSE);
        d();
        HoneyState honeyState = this.f21494r;
        if (gi.k.d(honeyState, AppScreen.Grid.INSTANCE)) {
            kotlin.jvm.internal.v vVar = new kotlin.jvm.internal.v();
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f21483e, "UpdateApplistGrid");
            if (event != null) {
                FlowKt.onEach(event, new k(vVar, null));
            }
            if (vVar.f16615e) {
                i().b();
            }
        } else if (gi.k.d(honeyState, AppScreen.CleanUp.INSTANCE)) {
            BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new p(this, null), 3, null);
        }
        b(this, AppScreen.Normal.INSTANCE, 0L, false, null, false, 28);
        List<Honey> honeys = getHoneys();
        ArrayList arrayList = new ArrayList();
        for (Object obj : honeys) {
            if (obj instanceof ItemSearchable) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((ItemSearchable) it.next()).resetLocatedApp();
        }
        List<Honey> honeys2 = getHoneys();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : honeys2) {
            if (obj2 instanceof Scrollable) {
                arrayList2.add(obj2);
            }
        }
        Iterator it2 = arrayList2.iterator();
        while (it2.hasNext()) {
            ((Scrollable) it2.next()).cancelScroll();
        }
    }

    public final ScreenGridViewModel i() {
        return (ScreenGridViewModel) this.f21496t.getValue();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.HoneyScreen
    public final boolean isStandAlone() {
        return HoneyScreen.DefaultImpls.isStandAlone(this);
    }

    public final boolean j() {
        List<Honey> honeys = getHoneys();
        if ((honeys instanceof Collection) && honeys.isEmpty()) {
            return false;
        }
        Iterator<T> it = honeys.iterator();
        while (it.hasNext()) {
            if (((Honey) it.next()) instanceof SupportAlphabeticOrderOnly) {
                return true;
            }
        }
        return false;
    }

    public final void k(oa.e eVar) {
        b bVar;
        um.c cVar;
        b bVar2;
        um.c cVar2;
        View root;
        View root2;
        oa.a aVar = this.G;
        if (aVar != null && (root2 = aVar.getRoot()) != null) {
            ViewExtensionKt.removeFromParent(root2);
        }
        oa.c cVar3 = this.F;
        if (cVar3 != null && (root = cVar3.getRoot()) != null) {
            ViewExtensionKt.removeFromParent(root);
        }
        pa.d dVar = g().J;
        final int i6 = 1;
        final int i10 = 0;
        boolean z2 = dVar != null && dVar.f19934g;
        oa.u uVar = eVar.f18783h;
        if (z2) {
            LayoutInflater layoutInflater = getLayoutInflater();
            int i11 = oa.c.f18771n;
            oa.c cVar4 = (oa.c) ViewDataBinding.inflateInternal(layoutInflater, R.layout.app_search_wrapper_land, null, false, DataBindingUtil.getDefaultComponent());
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -2);
            cVar4.d(g());
            cVar4.c(new b(new s(this, i10), new j(this, 1)));
            uVar.f18841e.addView(cVar4.getRoot(), layoutParams);
            boolean z3 = g().C;
            oa.s sVar = cVar4.f18773h;
            if (z3 && (bVar2 = cVar4.f18778m) != null && (cVar2 = bVar2.f21451a) != null) {
                View root3 = sVar.getRoot();
                gi.k.l(root3, "it.root");
                cVar2.invoke(root3);
            }
            if (g().D) {
                final View root4 = sVar.getRoot();
                root4.post(new Runnable(this) { // from class: ra.f

                    /* JADX INFO: renamed from: h, reason: collision with root package name */
                    public final /* synthetic */ g0 f21477h;

                    {
                        this.f21477h = this;
                    }

                    @Override // java.lang.Runnable
                    public final void run() {
                        int i12 = i6;
                        View view = root4;
                        g0 g0Var = this.f21477h;
                        switch (i12) {
                            case 0:
                                gi.k.m(g0Var, "this$0");
                                gi.k.m(view, "$it");
                                g0Var.c(view);
                                break;
                            default:
                                gi.k.m(g0Var, "this$0");
                                gi.k.m(view, "$it");
                                g0Var.c(view);
                                break;
                        }
                    }
                });
            }
            this.F = cVar4;
            this.G = null;
            return;
        }
        LayoutInflater layoutInflater2 = getLayoutInflater();
        int i12 = oa.a.f18760m;
        oa.a aVar2 = (oa.a) ViewDataBinding.inflateInternal(layoutInflater2, R.layout.app_search_wrapper, null, false, DataBindingUtil.getDefaultComponent());
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, -2);
        aVar2.d(g());
        aVar2.c(new b(new s(this, i6), new j(this, 2)));
        aVar2.f18761e.setOnKeyListener(this.J);
        uVar.f18841e.addView(aVar2.getRoot(), layoutParams2);
        boolean z9 = g().C;
        oa.q qVar = aVar2.f18764j;
        if (z9 && (bVar = aVar2.f18766l) != null && (cVar = bVar.f21451a) != null) {
            View root5 = qVar.getRoot();
            gi.k.l(root5, "it.root");
            cVar.invoke(root5);
        }
        if (g().D) {
            final View root6 = qVar.getRoot();
            root6.post(new Runnable(this) { // from class: ra.f

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ g0 f21477h;

                {
                    this.f21477h = this;
                }

                @Override // java.lang.Runnable
                public final void run() {
                    int i13 = i10;
                    View view = root6;
                    g0 g0Var = this.f21477h;
                    switch (i13) {
                        case 0:
                            gi.k.m(g0Var, "this$0");
                            gi.k.m(view, "$it");
                            g0Var.c(view);
                            break;
                        default:
                            gi.k.m(g0Var, "this$0");
                            gi.k.m(view, "$it");
                            g0Var.c(view);
                            break;
                    }
                }
            });
        }
        this.G = aVar2;
        qVar.f18831h.setOnKeyListener(this.K);
        this.F = null;
    }

    public final boolean l() {
        GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
        if (globalSettingsDataSource != null) {
            Integer num = (Integer) globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getBUTTON_BACKGROUND_ENABLED()).getValue();
            return num == null || num.intValue() != 0;
        }
        gi.k.Z("globalSettingsDataSource");
        throw null;
    }

    public final boolean m() {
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

    /* JADX WARN: Code duplicated, block: B:18:0x0044  */
    public final void o() {
        int i6;
        int i10;
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel()) {
            i10 = 2;
        } else {
            if (!companion.isFoldModel()) {
                if (companion.isFlipModel()) {
                    i10 = 4;
                } else {
                    i6 = 1;
                }
                ScreenGridViewModel screenGridViewModelI = i();
                Context context = getContext();
                CoverSyncHelper coverSyncHelper = this.f21487k;
                SupportedGridStyle supportedGridStyle = this.f21490n;
                DeviceStatusSource deviceStatusSource = this.f21489m;
                MutableStateFlow state = HoneySharedDataKt.getState(this.f21483e, "IsNewDex");
                screenGridViewModelI.f6754r = new ta.l(context, coverSyncHelper, i6, supportedGridStyle, deviceStatusSource, state == null && ((Boolean) state.getValue()).booleanValue(), this.f21491o);
            }
            i10 = 3;
        }
        i6 = i10;
        ScreenGridViewModel screenGridViewModelI2 = i();
        Context context2 = getContext();
        CoverSyncHelper coverSyncHelper2 = this.f21487k;
        SupportedGridStyle supportedGridStyle2 = this.f21490n;
        DeviceStatusSource deviceStatusSource2 = this.f21489m;
        MutableStateFlow state2 = HoneySharedDataKt.getState(this.f21483e, "IsNewDex");
        screenGridViewModelI2.f6754r = new ta.l(context2, coverSyncHelper2, i6, supportedGridStyle2, deviceStatusSource2, state2 == null && ((Boolean) state2.getValue()).booleanValue(), this.f21491o);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onActivityResult(ActivityResultInfo activityResultInfo) {
        gi.k.m(activityResultInfo, "activityResultInfo");
        LogTagBuildersKt.info(this, "onActivityResult: " + activityResultInfo);
        Honey child = getChild(HoneyType.APPLIST.getType());
        HoneyPot honeyPot = child instanceof HoneyPot ? (HoneyPot) child : null;
        if (honeyPot != null) {
            honeyPot.handleActivityResult(activityResultInfo);
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onCancelScreenAnimation() {
        s(this.f21494r);
        t();
        BackgroundManager.DefaultImpls.updateProperties$default(getBackgroundManager(), this.f21493q, this.f21494r, false, false, 12, null);
        getBackgroundManager().checkAndUpdateBackgroundEffect(ContextExtensionKt.getHomeContext(getContext()).getResources(), this.f21493q, this.f21494r, false);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onCreate() {
        MutableSharedFlow event;
        Flow flowOnEach;
        Flow flowOnEach2;
        Flow flowOnEach3;
        Flow flowOnEach4;
        super.onCreate();
        FlowKt.launchIn(FlowKt.onEach(this.f21485i.getApplistSortType(), new w(this, null)), getHoneyPotScope());
        HoneySharedData honeySharedData = this.f21483e;
        MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "EnterApps");
        if (event2 != null && (flowOnEach4 = FlowKt.onEach(event2, new v(this, null))) != null) {
            FlowKt.launchIn(flowOnEach4, getHoneyPotScope());
        }
        if (!h()) {
            MutableSharedFlow event3 = HoneySharedDataKt.getEvent(honeySharedData, "OpenQuickOption");
            if (event3 != null && (flowOnEach3 = FlowKt.onEach(event3, new b0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach3, getHoneyPotScope());
            }
            MutableSharedFlow event4 = HoneySharedDataKt.getEvent(honeySharedData, "CloseQuickOption");
            if (event4 != null && (flowOnEach2 = FlowKt.onEach(event4, new a0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach2, getHoneyPotScope());
            }
        }
        if (!Rune.Companion.getAPPS_SUPPORT_DISCOVER_TAB() || h() || (event = HoneySharedDataKt.getEvent(honeySharedData, "AppDiscover")) == null || (flowOnEach = FlowKt.onEach(event, new t(this, null))) == null) {
            return;
        }
        FlowKt.launchIn(flowOnEach, getHoneyPotScope());
    }

    @Override // android.view.View.OnDragListener
    public final boolean onDrag(View view, DragEvent dragEvent) {
        Integer numValueOf = dragEvent != null ? Integer.valueOf(dragEvent.getAction()) : null;
        if (numValueOf == null || numValueOf.intValue() != 1) {
            if (!((((numValueOf != null && numValueOf.intValue() == 2) || (numValueOf != null && numValueOf.intValue() == 3)) || (numValueOf != null && numValueOf.intValue() == 5)) || (numValueOf != null && numValueOf.intValue() == 6))) {
                if (numValueOf == null || numValueOf.intValue() != 4) {
                    return false;
                }
                LogTagBuildersKt.info(this, "ACTION_DRAG_ENDED");
                g().N = null;
                this.f21497u = false;
                AppScreen.Drag drag = AppScreen.Drag.INSTANCE;
                h hVar = this.f21498v;
                if (hVar != null ? gi.k.d(hVar.f21503b, drag) : gi.k.d(this.f21494r, drag)) {
                    HoneyScreen.DefaultImpls.changeState$default(this, AppScreen.Normal.INSTANCE, false, 0.0f, false, null, 30, null);
                }
                this.f21484h.resetDrag();
            }
            return true;
        }
        Object localState = dragEvent.getLocalState();
        if (localState == null) {
            return false;
        }
        if (localState instanceof DragInfo) {
            DragInfo dragInfo = (DragInfo) localState;
            if (dragInfo.from(HoneyType.APPLIST) || dragInfo.from(AppScreen.OpenFolder.INSTANCE)) {
                LogTagBuildersKt.info(this, "ACTION_DRAG_STARTED");
                g().N = dragInfo;
                this.f21497u = true;
                if (gi.k.d(this.f21494r, AppScreen.Normal.INSTANCE) || gi.k.d(this.f21494r, AppScreen.Select.INSTANCE)) {
                    HoneyScreen.DefaultImpls.changeState$default(this, AppScreen.Drag.INSTANCE, false, 0.0f, false, null, 30, null);
                }
                return true;
            }
        }
        LogTagBuildersKt.errorInfo(this, "not valid type");
        return false;
    }

    @Override // com.honeyspace.sdk.KeyEventActionReceiver
    public final void onHomeKeyClick() {
        TouchController touchController;
        View view = getView();
        AppscreenContainerView appscreenContainerView = view instanceof AppscreenContainerView ? (AppscreenContainerView) view : null;
        if (appscreenContainerView != null && (touchController = appscreenContainerView.f6713j) != null) {
            touchController.clearTouchOperation();
        }
        f().a(2);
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
        HoneyState honeyState = this.f21494r;
        if (honeyState instanceof SelectMode) {
            if (getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.APPS) {
                e().setRemoveReason(MultiSelectPanel.RemoveReason.HOME_KEY);
            }
        } else if (gi.k.d(honeyState, AppScreen.Grid.INSTANCE)) {
            i().b();
        } else if (getCurrentChangeState() instanceof FolderMode) {
            BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new x(this, null), 3, null);
        }
        if (QuickOptionUtil.Companion.isShowQuickOption()) {
            this.f21484h.close();
        }
        p0 p0Var = this.w;
        if (p0Var != null) {
            p0Var.f21549g.dismiss();
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onPlayStarted(HoneyState honeyState, long j10) {
        gi.k.m(honeyState, "honeyState");
        LogTagBuildersKt.info(this, "onPlayStarted " + honeyState);
        if (i.f21509a[getHoneyScreenManager().getCurrentHoneyScreen().ordinal()] == 1) {
            b(this, honeyState, j10, true, null, false, 24);
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onSaveInstanceState(Bundle bundle) {
        HoneyScreen.DefaultImpls.onSaveInstanceState(this, bundle);
    }

    @Override // com.honeyspace.sdk.KeyEventActionReceiver
    public final void onSearchKeyClick() {
        KeyEventActionReceiver.DefaultImpls.onSearchKeyClick(this);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onShown() {
        getBackgroundManager().checkAndUpdateBackgroundEffect(ContextExtensionKt.getHomeContext(getContext()).getResources(), ContextExtensionKt.getHomeContext(getContext()).hashCode(), getCurrentChangeState(), false);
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
        oa.s sVar;
        ImageButton imageButton;
        oa.q qVar;
        ImageButton imageButton2;
        boolean z2 = false;
        if (keyEvent == null) {
            return false;
        }
        if (getHoneyScreenManager().getCurrentHoneyScreen() != getName() && !getHoneyScreenManager().isDexAppsPanelOpen()) {
            return false;
        }
        if (keyEvent.getAction() == 1 && (keyEvent.getFlags() & 32) == 0 && KeyEvent.metaStateHasNoModifiers(keyEvent.getMetaState())) {
            int keyCode = keyEvent.getKeyCode();
            if (keyCode != 4) {
                if (keyCode == 82) {
                    oa.a aVar = this.G;
                    if (aVar != null && (qVar = aVar.f18764j) != null && (imageButton2 = qVar.f18831h) != null) {
                        p(imageButton2);
                    }
                    oa.c cVar = this.F;
                    if (cVar != null && (sVar = cVar.f18773h) != null && (imageButton = sVar.f18836e) != null) {
                        p(imageButton);
                    }
                    return true;
                }
                if (keyCode == 84) {
                    HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(getHoneyScreenManager(), FinderScreen.Normal.INSTANCE, 0.0f, true, false, false, false, false, 100L, 0.0f, 378, null);
                    n("ETC");
                    return true;
                }
                if (keyCode != 111) {
                    if (keyCode == 131) {
                        Context homeContext = ContextExtensionKt.getHomeContext(getContext());
                        Activity activity = homeContext instanceof Activity ? (Activity) homeContext : null;
                        if (activity != null) {
                            activity.requestShowKeyboardShortcuts();
                        }
                        return true;
                    }
                }
            }
            if (QuickOptionUtil.Companion.isShowQuickOption()) {
                this.f21484h.close();
            } else if (!d()) {
                if (this.f21494r instanceof SelectMode) {
                    e().setRemoveReason(MultiSelectPanel.RemoveReason.BACK_KEY);
                }
                HoneyState currentChangeState = getCurrentChangeState();
                if (gi.k.d(currentChangeState, AppScreen.CleanUp.INSTANCE)) {
                    BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new l(this, null), 3, null);
                } else if (!(currentChangeState instanceof OpenFolderMode)) {
                    if (gi.k.d(currentChangeState, AppScreen.Select.INSTANCE) ? true : gi.k.d(currentChangeState, AppScreen.AddWidget.INSTANCE)) {
                        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(getHoneyScreenManager(), AppScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
                    } else {
                        if (gi.k.d(currentChangeState, AppScreen.FolderSelect.INSTANCE) ? true : gi.k.d(currentChangeState, AppScreen.AddWidgetFolder.INSTANCE)) {
                            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(getHoneyScreenManager(), AppScreen.OpenFolder.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
                        } else {
                            if (gi.k.d(currentChangeState, AppScreen.PopupFolderSelect.INSTANCE) ? true : gi.k.d(currentChangeState, AppScreen.AddWidgetPopupFolder.INSTANCE)) {
                                HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(getHoneyScreenManager(), AppScreen.OpenPopupFolder.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
                            } else if (gi.k.d(currentChangeState, AppScreen.Normal.INSTANCE)) {
                                View view2 = getView();
                                AppscreenContainerView appscreenContainerView = view2 instanceof AppscreenContainerView ? (AppscreenContainerView) view2 : null;
                                if (appscreenContainerView != null) {
                                    TouchController touchController = appscreenContainerView.f6713j;
                                    if (touchController != null ? touchController.isTouchOperation() : false) {
                                        z2 = true;
                                    }
                                }
                                if (!z2 && !getAccessibilityUtils().isMoveMode()) {
                                    JankWrapper.INSTANCE.begin(this, JankWrapper.CUJ.CLOSE_ALL_APPS_TO_HOME);
                                    HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(getHoneyScreenManager(), HomeScreen.Normal.INSTANCE, 0.0f, true, false, false, false, false, 300L, 1.0f, 58, null);
                                    f().a(1);
                                }
                            } else if (gi.k.d(currentChangeState, AppScreen.Grid.INSTANCE)) {
                                i().a(getContext());
                            }
                        }
                    }
                } else if (!this.f21497u) {
                    if (!getAccessibilityUtils().isMoveMode()) {
                        BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new m(this, null), 3, null);
                        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(getHoneyScreenManager(), AppScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
                    }
                }
                if (getAccessibilityUtils().isMoveMode()) {
                    BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new n(this, null), 3, null);
                }
            }
            return true;
        }
        if (keyEvent.getAction() != 0 || KeyEvent.metaStateHasNoModifiers(keyEvent.getMetaState()) || keyEvent.getRepeatCount() != 0 || KeyEvent.isModifierKey(keyEvent.getKeyCode()) || !gi.k.d(new o(0, keyEvent).invoke(Integer.valueOf(AppTransitionParams.TransitionParams.FLAG_SCALE)), Boolean.TRUE) || keyEvent.getKeyCode() != 34) {
            return false;
        }
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(getHoneyScreenManager(), FinderScreen.Normal.INSTANCE, 0.0f, true, false, false, false, false, 100L, 0.0f, 378, null);
        n("ETC");
        return true;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onUpdateWindowBounds() {
        int i6;
        super.onUpdateWindowBounds();
        LogTagBuildersKt.info(this, "onUpdateWindowBounds");
        AppscreenViewModel appscreenViewModelG = g();
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel()) {
            i6 = 2;
        } else if (companion.isFoldModel()) {
            i6 = 3;
        } else {
            i6 = companion.isFlipModel() ? 4 : 1;
        }
        appscreenViewModelG.i(new pa.d(getContext(), i6, this.f21489m, h()));
        e().updateLayoutStyle();
        o();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void onViewCreated() {
        oa.u uVar;
        AppsSearchBar appsSearchBar;
        super.onViewCreated();
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        if (honeyDataSource == null) {
            gi.k.Z("honeyDataSource");
            throw null;
        }
        boolean z2 = false;
        List<ItemGroupData> honeyGroupData = honeyDataSource.getHoneyGroupData(getHoneyData().getId(), CoverSyncHelper.getCurrentDisplay$default(this.f21487k, false, 1, null));
        LogTagBuildersKt.info(this, "getHoneyGroupData id:" + getHoneyData().getId() + " groupSize:" + honeyGroupData.size());
        for (ItemGroupData itemGroupData : honeyGroupData) {
            Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this, itemGroupData.getRefPackageName(), itemGroupData.getType(), itemGroupData.getId(), null, 8, null);
            if (honeyCreateHoney$default != null) {
                HoneyPot honeyPot = honeyCreateHoney$default instanceof HoneyPot ? (HoneyPot) honeyCreateHoney$default : null;
                HoneyData honeyData = honeyPot != null ? honeyPot.getHoneyData() : null;
                if (honeyData != null) {
                    Bundle bundle = new Bundle();
                    Bundle bundleData = getHoneyData().getBundleData();
                    bundle.putBoolean("isConfig", bundleData != null && bundleData.getBoolean("isConfig"));
                    honeyData.setBundleData(bundle);
                }
                View view = honeyCreateHoney$default.getView();
                LogTagBuildersKt.info(this, "apply() view=" + view);
                FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
                View rootView = getRootView();
                if (rootView != null) {
                    ViewExtensionKt.addView(rootView, view, layoutParams);
                }
            }
        }
        SharedPreferences.Editor editorEdit = getContext().getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit();
        List<Honey> honeys = getHoneys();
        if (!(honeys instanceof Collection) || !honeys.isEmpty()) {
            Iterator<T> it = honeys.iterator();
            while (it.hasNext()) {
                if (((Honey) it.next()) instanceof SupportAppscreenGrid) {
                    z2 = true;
                    break;
                }
            }
        }
        editorEdit.putBoolean("support_appscreen_grid", z2).apply();
        oa.e eVar = this.E;
        if (eVar != null && (uVar = eVar.f18783h) != null && (appsSearchBar = uVar.f18841e) != null) {
            appsSearchBar.bringToFront();
        }
        observeUiLifecycle(new UiLifecycleObserver() { // from class: com.honeyspace.ui.honeypots.appscreen.presentation.AppscreenPot$onViewCreated$2
            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onPause(LifecycleOwner lifecycleOwner) {
                WeakReference weakReference;
                DialogFragment dialogFragment;
                DialogFragment dialogFragment2;
                Dialog dialog;
                k.m(lifecycleOwner, "owner");
                super.onPause(lifecycleOwner);
                g0 g0Var = this.f6717e;
                List<Honey> honeys2 = g0Var.getHoneys();
                ArrayList arrayList = new ArrayList();
                for (Object obj : honeys2) {
                    if (obj instanceof ItemSearchable) {
                        arrayList.add(obj);
                    }
                }
                Iterator it2 = arrayList.iterator();
                while (it2.hasNext()) {
                    ((ItemSearchable) it2.next()).resetLocatedApp();
                }
                c cVar = CleanUpPageConfirmDialog.f6718e;
                WeakReference weakReference2 = CleanUpPageConfirmDialog.f6719h;
                if (((weakReference2 == null || (dialogFragment2 = (DialogFragment) weakReference2.get()) == null || (dialog = dialogFragment2.getDialog()) == null) ? false : dialog.isShowing()) && (weakReference = CleanUpPageConfirmDialog.f6719h) != null && (dialogFragment = (DialogFragment) weakReference.get()) != null) {
                    dialogFragment.dismiss();
                }
                if (g0Var.getAccessibilityUtils().isMoveMode()) {
                    BuildersKt__Builders_commonKt.launch$default(g0Var.getHoneyPotScope(), null, null, new y(g0Var, null), 3, null);
                }
            }

            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onResume(LifecycleOwner lifecycleOwner) {
                k.m(lifecycleOwner, "owner");
                g0 g0Var = this.f6717e;
                CoroutineScope honeyPotScope = g0Var.getHoneyPotScope();
                CoroutineDispatcher coroutineDispatcher = g0Var.defaultDispatcher;
                if (coroutineDispatcher != null) {
                    BuildersKt__Builders_commonKt.launch$default(honeyPotScope, coroutineDispatcher, null, new z(g0Var, null), 2, null);
                } else {
                    k.Z("defaultDispatcher");
                    throw null;
                }
            }
        });
    }

    public final void p(View view) {
        if (!gi.k.d(this.f21494r, AppScreen.Normal.INSTANCE)) {
            LogTagBuildersKt.info(this, "showPopupMenu : not normal");
            return;
        }
        if (getHoneyScreenManager().isOnStateTransition()) {
            LogTagBuildersKt.info(this, "showPopupMenu : on state transition");
            return;
        }
        if (QuickOptionUtil.Companion.isShowQuickOption()) {
            LogTagBuildersKt.info(this, "showPopupMenu : quickoption is showing");
            return;
        }
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(getContext(), R.style.AppSearchBarStyle);
        f2 f2Var = new f2(contextThemeWrapper, view, 8388613);
        j.k kVar = new j.k(contextThemeWrapper);
        k.l lVar = f2Var.f1027a;
        kVar.inflate(R.menu.option_menu, lVar);
        f2Var.c(getContext().getResources().getDimensionPixelSize(R.dimen.popup_menu_x_offset), getContext().getResources().getDimensionPixelSize(R.dimen.popup_menu_y_offset));
        MenuItem menuItemFindItem = lVar.findItem(R.id.options_menu_sort);
        if (menuItemFindItem != null && j()) {
            menuItemFindItem.setVisible(false);
        }
        MenuItem menuItemFindItem2 = lVar.findItem(R.id.options_menu_clean_up_pages);
        if (menuItemFindItem2 != null && (this.f21500y.equals(PreferenceDataSource.SortType.ALPHABETIC_GRID.name()) || j())) {
            menuItemFindItem2.setVisible(false);
        }
        MenuItem menuItemFindItem3 = lVar.findItem(R.id.options_menu_discover_settings);
        if (menuItemFindItem3 != null) {
            menuItemFindItem3.setVisible(this.I);
        }
        f2Var.f1030d = new androidx.picker.widget.g(5, f2Var, this);
        f2Var.f1031e = new n0.f(6, this);
        this.f21499x = f2Var;
        f2Var.d();
        g().C = true;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void play(HoneyState honeyState, float f10, boolean z2, boolean z3, um.g gVar) {
        gi.k.m(honeyState, "honeyState");
        if (honeyState.getScreenName() == HoneyScreen.Name.HOME) {
            DexSupportKt.toggleAppsForDex(this, getHoneyPotScope(), this.f21483e);
        }
        int i6 = i.f21509a[getHoneyScreenManager().getCurrentHoneyScreen().ordinal()];
        if (i6 == 1) {
            Iterator<T> it = getHoneys().iterator();
            while (it.hasNext()) {
                ((Honey) it.next()).changeState(honeyState, f10);
            }
        } else if (i6 == 2 || !z3) {
            g().e(f10, z2);
        } else {
            AppscreenViewModel appscreenViewModelG = g();
            float interpolation = appscreenViewModelG.L.getInterpolation(f10);
            appscreenViewModelG.f6736s.setValue(Float.valueOf(interpolation));
            float f11 = (interpolation * 0.060000002f) + 0.94f;
            appscreenViewModelG.f6732o.setValue(Float.valueOf(f11));
            appscreenViewModelG.f6734q.setValue(Float.valueOf(f11));
            appscreenViewModelG.G.setValue(z2 ? Integer.valueOf(appscreenViewModelG.c() - ((int) (appscreenViewModelG.c() * f10))) : Integer.valueOf(((int) (appscreenViewModelG.c() * f10)) - appscreenViewModelG.c()));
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
        if (z2) {
            AppscreenViewModel appscreenViewModelG = g();
            MutableLiveData mutableLiveData = appscreenViewModelG.f6732o;
            Float fValueOf = Float.valueOf(1.0f);
            mutableLiveData.setValue(fValueOf);
            appscreenViewModelG.f6734q.setValue(fValueOf);
            return;
        }
        int i6 = i.f21510b[type.ordinal()];
        if (i6 == 1) {
            AppscreenViewModel appscreenViewModelG2 = g();
            appscreenViewModelG2.getClass();
            float fMin = 1.0f - (Math.min(1.0f, f10 * 3.0f) * 0.060000002f);
            appscreenViewModelG2.f6732o.setValue(Float.valueOf(fMin));
            appscreenViewModelG2.f6734q.setValue(Float.valueOf(fMin));
            return;
        }
        if (i6 != 2) {
            return;
        }
        AppscreenViewModel appscreenViewModelG3 = g();
        appscreenViewModelG3.getClass();
        float fMin2 = (Math.min(1.0f, Math.max(0.0f, (f10 - 0.3f) * 1.43f)) * 0.060000002f) + 0.94f;
        appscreenViewModelG3.f6732o.setValue(Float.valueOf(fMin2));
        appscreenViewModelG3.f6734q.setValue(Float.valueOf(fMin2));
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void preHide() {
        HoneyScreen.DefaultImpls.preHide(this);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void preShown(boolean z2) {
        HoneyScreen.DefaultImpls.preShown(this, z2);
    }

    public final void q() {
        if (getHoneyScreenManager().isOnStateTransition()) {
            LogTagBuildersKt.info(this, "start finder : on state transition");
            return;
        }
        if (QuickOptionUtil.Companion.isShowQuickOption()) {
            LogTagBuildersKt.info(this, "start finder : quickoption is showing");
            return;
        }
        if (m()) {
            LogTagBuildersKt.info(this, "start finder : child is scrolling");
            return;
        }
        LogTagBuildersKt.info(this, "startSearchActivity by toggle");
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(getHoneyScreenManager(), FinderScreen.Normal.INSTANCE, 0.0f, true, false, false, false, false, 0L, 0.0f, 506, null);
        g().f6728k.setValue(Boolean.FALSE);
        ta.d dVarF = f();
        SettingsKey settingsKey = ta.d.f22951e;
        dVarF.b(SALogging.Constants.Screen.APPS_PAGE, SALogging.Constants.Event.APPS_SEARCH_BAR, "");
        n("APPS");
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void r(float f10, HoneyState honeyState, um.f fVar) {
        Iterator<T> it = getHoneys().iterator();
        while (it.hasNext()) {
            ((Honey) it.next()).changeState(honeyState, f10);
        }
        AppscreenViewModel appscreenViewModelG = g();
        HoneyState honeyState2 = this.f21494r;
        appscreenViewModelG.getClass();
        gi.k.m(honeyState2, "currentState");
        gi.k.m(honeyState, "newState");
        AppScreen.OpenFolder openFolder = AppScreen.OpenFolder.INSTANCE;
        boolean zD = gi.k.d(honeyState, openFolder);
        MutableLiveData mutableLiveData = appscreenViewModelG.w;
        MutableLiveData mutableLiveData2 = appscreenViewModelG.f6738u;
        if (zD) {
            mutableLiveData2.setValue(Float.valueOf(AppscreenViewModel.f(f10, true)));
            mutableLiveData.setValue(Float.valueOf(AppscreenViewModel.f(f10, true)));
        } else if (gi.k.d(honeyState, AppScreen.Drag.INSTANCE)) {
            mutableLiveData2.setValue(Float.valueOf(AppscreenViewModel.f(f10, false)));
            mutableLiveData.setValue(Float.valueOf(f10));
            ta.d dVar = appscreenViewModelG.appscreenSALogging;
            if (dVar == null) {
                gi.k.Z("appscreenSALogging");
                throw null;
            }
            dVar.f22955d = honeyState2;
        } else {
            boolean zD2 = gi.k.d(honeyState, AppScreen.Normal.INSTANCE);
            MutableLiveData mutableLiveData3 = appscreenViewModelG.E;
            if (zD2) {
                if (!gi.k.c((Float) mutableLiveData2.getValue(), 1.0f)) {
                    mutableLiveData2.setValue(Float.valueOf(AppscreenViewModel.j(f10, gi.k.d(honeyState2, openFolder))));
                }
                mutableLiveData.setValue(Float.valueOf(AppscreenViewModel.f(f10, false)));
                mutableLiveData3.setValue(Float.valueOf(AppscreenViewModel.f(f10, false)));
            } else if (gi.k.d(honeyState, AppScreen.CleanUp.INSTANCE)) {
                mutableLiveData2.setValue(Float.valueOf(AppscreenViewModel.f(f10, false)));
                mutableLiveData3.setValue(Float.valueOf(f10));
            } else if (gi.k.d(honeyState, AppScreen.Select.INSTANCE)) {
                mutableLiveData2.setValue(Float.valueOf(AppscreenViewModel.f(f10, false)));
            } else if (gi.k.d(honeyState, AppScreen.OpenPopupFolder.INSTANCE)) {
                if (!gi.k.c((Float) mutableLiveData2.getValue(), 1.0f)) {
                    mutableLiveData2.setValue(Float.valueOf(f10));
                }
            } else if (gi.k.d(honeyState, AppScreen.PopupFolderSelect.INSTANCE)) {
                mutableLiveData2.setValue(Float.valueOf(AppscreenViewModel.f(f10, false)));
            }
        }
        e().changeSelectStateProgress(this.f21494r, honeyState, f10);
        if (fVar != null) {
            Resources resources = ContextExtensionKt.getHomeContext(getContext()).getResources();
            gi.k.l(resources, "context.getHomeContext().resources");
            fVar.invoke(resources, honeyState, Float.valueOf(f10));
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

    public final void s(HoneyState honeyState) {
        if (gi.k.d(g().f6729l.getValue(), Boolean.FALSE)) {
            return;
        }
        HoneyWindowController honeyWindowController = this.honeyWindowController;
        if (honeyWindowController == null) {
            gi.k.Z("honeyWindowController");
            throw null;
        }
        Window windowInfo = honeyWindowController.getWindowInfo(getContext());
        if (windowInfo != null) {
            if (gi.k.d(honeyState, AppScreen.Drag.INSTANCE)) {
                SystemUIControlUtils systemUIControlUtils = SystemUIControlUtils.INSTANCE;
                systemUIControlUtils.hideStatusBar(windowInfo);
                CombinedDexInfo combinedDexInfo = this.combinedDexInfo;
                if (combinedDexInfo == null) {
                    gi.k.Z("combinedDexInfo");
                    throw null;
                }
                if (combinedDexInfo.isDockedTaskbar().getValue().booleanValue()) {
                    return;
                }
                systemUIControlUtils.hideNavigationBar(windowInfo);
                return;
            }
            if (honeyState instanceof SelectMode) {
                SystemUIControlUtils.INSTANCE.hideStatusBar(windowInfo);
                return;
            }
            if (gi.k.d(honeyState, AppScreen.Normal.INSTANCE)) {
                if (getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.APPS) {
                    SystemUIControlUtils systemUIControlUtils2 = SystemUIControlUtils.INSTANCE;
                    systemUIControlUtils2.showStatusBar(windowInfo);
                    systemUIControlUtils2.showNavigationBar(windowInfo);
                    return;
                }
                return;
            }
            if (gi.k.d(honeyState, AppScreen.Grid.INSTANCE)) {
                SystemUIControlUtils systemUIControlUtils3 = SystemUIControlUtils.INSTANCE;
                systemUIControlUtils3.showStatusBar(windowInfo);
                systemUIControlUtils3.showNavigationBar(windowInfo);
            } else if (gi.k.d(honeyState, AppScreen.CleanUp.INSTANCE)) {
                if (getContext().getResources().getConfiguration().orientation == 2) {
                    SystemUIControlUtils.INSTANCE.hideStatusBar(windowInfo);
                } else {
                    SystemUIControlUtils.INSTANCE.showStatusBar(windowInfo);
                }
            }
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void setCurrentHoneyState(HoneyState honeyState) {
        gi.k.m(honeyState, "<set-?>");
        this.f21494r = honeyState;
    }

    /* JADX WARN: Code duplicated, block: B:24:0x00a6  */
    @Override // com.honeyspace.sdk.HoneyScreen
    public final void show(HoneyState honeyState, boolean z2, um.f fVar) {
        boolean z3;
        Window window;
        Object next;
        gi.k.m(honeyState, "honeyState");
        LogTagBuildersKt.info(this, "show() honeyState: " + honeyState + ", " + new Throwable().getStackTrace()[2]);
        if (!gi.k.d(this.f21494r, honeyState)) {
            b(this, honeyState, 0L, false, fVar, false, 20);
        }
        if (gi.k.d(g().f6729l.getValue(), Boolean.FALSE)) {
            if (getAccessibilityUtils().isScreenReaderEnabled()) {
                Iterator<T> it = getHoneys().iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!gi.k.d(((Honey) next).getType(), HoneyType.APPLIST.getType()));
                Honey honey = (Honey) next;
                if (honey != null) {
                    honey.announceForShow();
                }
            }
            LogTagBuildersKt.info(this, "hideFreeFormButton()");
            MutableStateFlow state = HoneySharedDataKt.getState(this.f21483e, "IsNewDex");
            if (state != null) {
                z3 = ((Boolean) state.getValue()).booleanValue();
            }
            if (z3) {
                Context context = getContext();
                Activity activity = context instanceof Activity ? (Activity) context : null;
                if (activity != null && (window = activity.getWindow()) != null) {
                    WindowManager.LayoutParams attributes = window.getAttributes();
                    LogTagBuildersKt.info(this, "semAddExtensionFlags(SEM_EXTENSION_FLAG_FORCE_HIDE_FLOATING_MULTIWINDOW)");
                    attributes.semAddExtensionFlags(67108864);
                    window.setAttributes(attributes);
                }
            }
            s(this.f21494r);
            t();
        }
        AppscreenViewModel.h(g(), z2, 2);
    }

    public final void t() {
        WhiteBgColorUpdater whiteBgColorUpdater = this.f21486j;
        HoneyWindowController honeyWindowController = this.honeyWindowController;
        if (honeyWindowController == null) {
            gi.k.Z("honeyWindowController");
            throw null;
        }
        Window windowInfo = honeyWindowController.getWindowInfo(getContext());
        View decorView = windowInfo != null ? windowInfo.getDecorView() : null;
        HoneyType honeyType = HoneyType.APP_SCREEN;
        WhiteBgColorUpdater.changeWhiteBgSystemUIColor$default(whiteBgColorUpdater, decorView, 2, false, false, honeyType.getType(), 8, null);
        WhiteBgColorUpdater whiteBgColorUpdater2 = this.f21486j;
        HoneyWindowController honeyWindowController2 = this.honeyWindowController;
        if (honeyWindowController2 == null) {
            gi.k.Z("honeyWindowController");
            throw null;
        }
        Window windowInfo2 = honeyWindowController2.getWindowInfo(getContext());
        WhiteBgColorUpdater.changeWhiteBgSystemUIColor$default(whiteBgColorUpdater2, windowInfo2 != null ? windowInfo2.getDecorView() : null, 3, false, false, honeyType.getType(), 8, null);
    }
}
