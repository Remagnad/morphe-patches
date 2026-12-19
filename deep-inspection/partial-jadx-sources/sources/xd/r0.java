package xd;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.util.Property;
import android.view.Display;
import android.view.LayoutInflater;
import android.view.SemBlurInfo;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.ViewModelLazy;
import com.android.systemui.navigationbar.BasicRuneWrapper;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.ui.window.PanelWindow;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.ConfigChecker;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.entity.ThemeItem;
import com.honeyspace.ui.common.LocatedAppBouncing;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.common.taskbar.DockedTaskbarAnimationHelper;
import com.honeyspace.ui.common.taskbar.LayoutAdjustInfo;
import com.honeyspace.ui.common.taskbar.LayoutAdjustable;
import com.honeyspace.ui.common.taskbar.TaskbarConfigurationHandler;
import com.honeyspace.ui.common.taskbar.TaskbarInsetController;
import com.honeyspace.ui.common.taskbar.TaskbarVisibilityController;
import com.honeyspace.ui.common.tips.TaskbarRecentTips;
import com.honeyspace.ui.common.tips.TaskbarStashTips;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.common.util.ResourceUtil;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarButtonsLayout;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarGesturesLayout;
import com.honeyspace.ui.honeypots.taskbar.presentation.TaskbarView;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import com.samsung.android.gtscell.data.FieldName;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.WeakHashMap;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class r0 extends HoneyPot implements TaskbarConfigurationHandler, LayoutAdjustable {
    public final td.a A;
    public final String B;
    public TaskbarView C;
    public LinearLayout D;
    public ImageView E;
    public NavigationBarButtonsLayout F;
    public d G;
    public FrameLayout H;
    public FrameLayout I;
    public NavigationBarGesturesLayout J;
    public final ViewModelLazy K;
    public yd.c L;
    public View M;
    public ConfigChecker N;
    public int O;
    public AlertDialog P;
    public final SharedPreferences Q;
    public boolean R;
    public final AnimatorSet S;
    public boolean T;
    public long U;

    @Inject
    public CombinedDexInfo combinedDexInfo;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f25561e;

    @Inject
    public FolderStyle folderStyle;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySharedData f25562h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final VibratorUtil f25563i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final m f25564j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final QuickOptionUtil f25565k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final td.b f25566l;

    @Inject
    public LocatedAppBouncing locatedAppBouncing;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final TaskbarController f25567m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final x0 f25568n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final f1 f25569o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final HoneyDataSource f25570p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final GlobalSettingsDataSource f25571q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final CoverSyncHelper f25572r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final OpenThemeDataSource f25573s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final TaskbarInsetController f25574t;

    @Inject
    public k taskbarEventHandler;

    @Inject
    public TaskbarRecentTips taskbarRecentTips;

    @Inject
    public TaskbarStashTips taskbarStashTips;

    @Inject
    public TaskbarTips taskbarTips;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final HoneySystemSource f25575u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final TaskbarVisibilityController f25576v;
    public final DockedTaskbarAnimationHelper w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final BroadcastDispatcher f25577x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final n8.e f25578y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final TaskbarUtil f25579z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public r0(Context context, @ApplicationContext Context context2, HoneySharedData honeySharedData, VibratorUtil vibratorUtil, m mVar, QuickOptionUtil quickOptionUtil, td.b bVar, TaskbarController taskbarController, x0 x0Var, f1 f1Var, HoneyDataSource honeyDataSource, GlobalSettingsDataSource globalSettingsDataSource, CoverSyncHelper coverSyncHelper, OpenThemeDataSource openThemeDataSource, TaskbarInsetController taskbarInsetController, HoneySystemSource honeySystemSource, TaskbarVisibilityController taskbarVisibilityController, DockedTaskbarAnimationHelper dockedTaskbarAnimationHelper, BroadcastDispatcher broadcastDispatcher, n8.e eVar, TaskbarUtil taskbarUtil, td.a aVar) {
        super(context, null, 2, null);
        gi.k.m(context, "context");
        gi.k.m(context2, "appContext");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(vibratorUtil, "vibratorUtil");
        gi.k.m(mVar, "taskbarNavButtonController");
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(bVar, "taskbarIconResourceMapper");
        gi.k.m(taskbarController, "taskbarController");
        gi.k.m(x0Var, "taskbarRemoteViewManager");
        gi.k.m(f1Var, "taskbarStateChangeAnimator");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        gi.k.m(openThemeDataSource, "openThemeDataSource");
        gi.k.m(taskbarInsetController, "taskbarInsetController");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(taskbarVisibilityController, "taskbarVisibilityController");
        gi.k.m(dockedTaskbarAnimationHelper, "dockedTaskbarAnimationHelper");
        gi.k.m(broadcastDispatcher, "broadcastDispatcher");
        gi.k.m(eVar, "navigationModeSource");
        gi.k.m(taskbarUtil, "taskbarUtil");
        gi.k.m(aVar, "marqueeLogic");
        this.f25561e = context2;
        this.f25562h = honeySharedData;
        this.f25563i = vibratorUtil;
        this.f25564j = mVar;
        this.f25565k = quickOptionUtil;
        this.f25566l = bVar;
        this.f25567m = taskbarController;
        this.f25568n = x0Var;
        this.f25569o = f1Var;
        this.f25570p = honeyDataSource;
        this.f25571q = globalSettingsDataSource;
        this.f25572r = coverSyncHelper;
        this.f25573s = openThemeDataSource;
        this.f25574t = taskbarInsetController;
        this.f25575u = honeySystemSource;
        this.f25576v = taskbarVisibilityController;
        this.w = dockedTaskbarAnimationHelper;
        this.f25577x = broadcastDispatcher;
        this.f25578y = eVar;
        this.f25579z = taskbarUtil;
        this.A = aVar;
        this.B = "TaskbarPot";
        q0 q0Var = new q0(this);
        this.K = new ViewModelLazy(kotlin.jvm.internal.a0.a(TaskbarViewModel.class), new r9.l(this, 18), q0Var, null, 8, null);
        SharedPreferences sharedPreferences = context.getSharedPreferences("com.sec.android.app.launcher.prefs", 0);
        this.Q = sharedPreferences;
        this.S = new AnimatorSet();
        this.T = sharedPreferences.getBoolean("new_dex_welcome_dialog_shown", false);
    }

    public static final int a(r0 r0Var) {
        MutableStateFlow mutableStateFlowV;
        vd.d dVar = r0Var.l().f7260q;
        int iIntValue = (int) (((dVar == null || (mutableStateFlowV = dVar.v()) == null) ? 0 : ((Number) mutableStateFlowV.getValue()).intValue()) * 1.3f);
        vd.d dVar2 = r0Var.l().f7260q;
        return iIntValue + (dVar2 != null ? dVar2.f24525t : 0);
    }

    public static final void b(r0 r0Var) {
        FlowKt.launchIn(FlowKt.onEach(r0Var.l().O, new v(r0Var, null)), r0Var.getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(r0Var.l().Q, new w(r0Var, null)), r0Var.getHoneyPotScope());
    }

    public static final void c(r0 r0Var) {
        Flow flowOnEach;
        Flow flowOnEach2;
        HoneySharedData honeySharedData = r0Var.f25562h;
        MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "GestureResetHint");
        if (event != null && (flowOnEach2 = FlowKt.onEach(event, new x(r0Var, null))) != null) {
            FlowKt.launchIn(flowOnEach2, r0Var.getHoneyPotScope());
        }
        MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "GestureMoveHint");
        if (event2 != null && (flowOnEach = FlowKt.onEach(event2, new y(r0Var, null))) != null) {
            FlowKt.launchIn(flowOnEach, r0Var.getHoneyPotScope());
        }
        if (r0Var.n()) {
            return;
        }
        FlowKt.launchIn(FlowKt.onEach(r0Var.l().K, new a0(r0Var, null)), r0Var.getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(r0Var.l().I, new b0(r0Var, null)), r0Var.getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(r0Var.l().M, new c0(r0Var, null)), r0Var.getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(r0Var.l().S, new d0(r0Var, null)), r0Var.getHoneyPotScope());
    }

    public static final void d(r0 r0Var) {
        if (((Boolean) r0Var.l().f7259p.getValue()).booleanValue()) {
            FlowKt.launchIn(FlowKt.onEach(r0Var.f25571q.get(GlobalSettingKeys.INSTANCE.getNEED_DARK_NAVIGATIONBAR()), new g0(r0Var, null)), r0Var.getHoneyPotScope());
        }
    }

    public static final void e(r0 r0Var) {
        StateFlow stateFlow;
        Flow flowDrop;
        Flow flowOnEach;
        if (((Boolean) r0Var.l().f7259p.getValue()).booleanValue()) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(r0Var.getHoneyPotScope(), null, null, new j0(r0Var, null), 3, null);
        yd.c cVar = r0Var.L;
        if (cVar == null || (stateFlow = ((yd.b) cVar).f26090x) == null || (flowDrop = FlowKt.drop(stateFlow, 1)) == null || (flowOnEach = FlowKt.onEach(flowDrop, new k0(r0Var, null))) == null) {
            return;
        }
        FlowKt.launchIn(flowOnEach, r0Var.getHoneyPotScope());
    }

    public static final void f(r0 r0Var) {
        Flow flowOnEach;
        MutableStateFlow state = HoneySharedDataKt.getState(r0Var.f25562h, "TaskbarState");
        if (state != null && ((Number) state.getValue()).intValue() == 0) {
            TaskbarView taskbarView = r0Var.C;
            if (taskbarView == null) {
                gi.k.Z("taskbarContainer");
                throw null;
            }
            r0Var.f25569o.getClass();
            taskbarView.setAlpha(0.0f);
        }
        if (state == null || (flowOnEach = FlowKt.onEach(state, new o0(r0Var, null))) == null) {
            return;
        }
        FlowKt.launchIn(flowOnEach, r0Var.getHoneyPotScope());
    }

    public static final void g(r0 r0Var) {
        Window window;
        Context context = r0Var.f25561e;
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.welcome_dialog, (ViewGroup) null);
        gi.k.l(viewInflate, "from(appContext)\n       …out.welcome_dialog, null)");
        r0Var.P = new AlertDialog.Builder(context, 2132018059).setView(viewInflate).create();
        View viewFindViewById = viewInflate.findViewById(R.id.welcome_dialog_button);
        gi.k.l(viewFindViewById, "customLayout.findViewByI…id.welcome_dialog_button)");
        TextView textView = (TextView) viewFindViewById;
        AlertDialog alertDialog = r0Var.P;
        if (alertDialog != null && (window = alertDialog.getWindow()) != null) {
            window.setGravity(17);
            window.setType(PanelWindow.DEFAULT_TYPE);
        }
        textView.setOnClickListener(new e2.a(20, r0Var));
        AlertDialog alertDialog2 = r0Var.P;
        if (alertDialog2 != null) {
            alertDialog2.show();
        }
        r0Var.T = true;
        r0Var.Q.edit().putBoolean("new_dex_welcome_dialog_shown", true).apply();
        FlowKt.launchIn(FlowKt.onEach(r0Var.f25577x.invoke("android.intent.action.CLOSE_SYSTEM_DIALOGS"), new p0(r0Var, null)), r0Var.getHoneyPotScope());
    }

    public static final void h(r0 r0Var) {
        NavigationBarButtonsLayout navigationBarButtonsLayout = r0Var.F;
        if (navigationBarButtonsLayout == null) {
            gi.k.Z("navigationBarButtonsLayout");
            throw null;
        }
        if (!navigationBarButtonsLayout.isAttachedToWindow() || r0Var.getContext().getResources().getConfiguration().semDisplayDeviceType == 5) {
            return;
        }
        NavigationBarButtonsLayout navigationBarButtonsLayout2 = r0Var.F;
        if (navigationBarButtonsLayout2 != null) {
            navigationBarButtonsLayout2.f();
        } else {
            gi.k.Z("navigationBarButtonsLayout");
            throw null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void s(r0 r0Var, int i6, boolean z2, int i10) {
        int i11;
        boolean z3;
        MutableStateFlow mutableStateFlowV;
        if ((i10 & 1) == 0) {
            i11 = i6;
        } else {
            Integer num = (Integer) r0Var.l().f7264u.getValue();
            if (num == null) {
                i11 = 1;
            } else {
                i6 = num.intValue();
                i11 = i6;
            }
        }
        int iIntValue = 0;
        boolean z9 = (i10 & 2) != 0 && ((Number) r0Var.l().K.getValue()).intValue() == 1;
        boolean z10 = (i10 & 4) != 0 && ((Number) r0Var.l().I.getValue()).intValue() == 1;
        boolean zBooleanValue = (i10 & 8) != 0 ? ((Boolean) r0Var.l().Z.getValue()).booleanValue() : false;
        int iIntValue2 = (i10 & 16) != 0 ? ((Number) r0Var.l().G.getValue()).intValue() : 0;
        if ((i10 & 32) == 0) {
            z3 = z2;
        } else {
            MutableStateFlow state = HoneySharedDataKt.getState(r0Var.f25562h, "MoreTaskVisible");
            if (state != null) {
                z2 = ((Boolean) state.getValue()).booleanValue();
                z3 = z2;
            } else {
                z3 = false;
            }
        }
        r0Var.getClass();
        LogTagBuildersKt.info(r0Var, "updateLayout() [count=" + i11 + ",gesture=" + z9 + ",hint=" + z10 + ",floating=" + zBooleanValue + ",wide=" + iIntValue2 + ",isMoreTaskButton=" + z3 + "]");
        vd.d dVar = r0Var.l().f7260q;
        if (dVar != null) {
            dVar.V(i11, z9, z10, zBooleanValue, iIntValue2, z3, r0Var.f25579z.getSearcleAvailable().getValue().booleanValue());
        }
        if (zBooleanValue) {
            TaskbarView taskbarView = r0Var.C;
            if (taskbarView == null) {
                gi.k.Z("taskbarContainer");
                throw null;
            }
            Drawable background = taskbarView.getBackground();
            if (background != null) {
                GradientDrawable gradientDrawable = (GradientDrawable) background;
                vd.d dVar2 = r0Var.l().f7260q;
                if (dVar2 != null && (mutableStateFlowV = dVar2.v()) != null) {
                    iIntValue = ((Number) mutableStateFlowV.getValue()).intValue();
                }
                gradientDrawable.setCornerRadius(iIntValue / 2.0f);
            }
        }
    }

    @Override // com.honeyspace.ui.common.taskbar.LayoutAdjustable
    public final void adjustLayout(LayoutAdjustInfo layoutAdjustInfo) {
        gi.k.m(layoutAdjustInfo, "info");
        int runningCount = layoutAdjustInfo.getRunningCount();
        Integer num = (Integer) l().f7265v.get();
        if (num == null) {
            num = 0;
        }
        int iIntValue = num.intValue() + runningCount;
        if (iIntValue > layoutAdjustInfo.getTotalCount()) {
            iIntValue = layoutAdjustInfo.getTotalCount();
        }
        s(this, iIntValue, layoutAdjustInfo.getMoreButtonVisible(), 30);
        vd.d dVar = l().f7260q;
        Integer numValueOf = dVar != null ? Integer.valueOf(dVar.z()) : null;
        vd.d dVar2 = l().f7260q;
        LogTagBuildersKt.info(this, "adjustLayout: iconSize = " + numValueOf + " iconWidth = " + (dVar2 != null ? Integer.valueOf(dVar2.A()) : null));
        r();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void changeState(HoneyState honeyState, float f10) {
        gi.k.m(honeyState, "honeyState");
        View rootView = getRootView();
        if ((rootView != null ? rootView.getParent() : null) instanceof FrameLayout) {
            if (gi.k.d(honeyState, HomeScreen.Edit.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.WidgetList.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.Grid.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.OpenFolder.INSTANCE)) {
                LinearLayout linearLayout = this.D;
                if (linearLayout == null) {
                    gi.k.Z("dividerView");
                    throw null;
                }
                if (!(linearLayout.getAlpha() == 0.0f)) {
                    LinearLayout linearLayout2 = this.D;
                    if (linearLayout2 == null) {
                        gi.k.Z("dividerView");
                        throw null;
                    }
                    linearLayout2.setAlpha(1.0f - (f10 * 1.0f));
                }
            } else {
                LinearLayout linearLayout3 = this.D;
                if (linearLayout3 == null) {
                    gi.k.Z("dividerView");
                    throw null;
                }
                if (!(linearLayout3.getAlpha() == 1.0f)) {
                    LinearLayout linearLayout4 = this.D;
                    if (linearLayout4 == null) {
                        gi.k.Z("dividerView");
                        throw null;
                    }
                    linearLayout4.setAlpha(1.0f * f10);
                }
            }
            LinearLayout linearLayout5 = this.D;
            if (linearLayout5 == null) {
                gi.k.Z("dividerView");
                throw null;
            }
            linearLayout5.setVisibility(linearLayout5.getAlpha() == 0.0f ? 8 : 0);
            Iterator<T> it = getHoneys().iterator();
            while (it.hasNext()) {
                ((Honey) it.next()).changeState(honeyState, f10);
            }
        }
    }

    @Override // com.honeyspace.ui.common.taskbar.TaskbarConfigurationHandler
    public final void configurationChanged(Configuration configuration) {
        gi.k.m(configuration, FieldName.CONFIG);
        ConfigChecker configChecker = this.N;
        if (configChecker == null) {
            gi.k.Z("configChecker");
            throw null;
        }
        boolean zIsDarkModeChanged = configChecker.isDarkModeChanged(configuration);
        if (zIsDarkModeChanged) {
            LogTagBuildersKt.info(this, "onDarkModeChanged()");
            TaskbarTips taskbarTips = this.taskbarTips;
            if (taskbarTips == null) {
                gi.k.Z("taskbarTips");
                throw null;
            }
            taskbarTips.hide();
            TaskbarStashTips taskbarStashTips = this.taskbarStashTips;
            if (taskbarStashTips == null) {
                gi.k.Z("taskbarStashTips");
                throw null;
            }
            taskbarStashTips.hide();
            TaskbarRecentTips taskbarRecentTips = this.taskbarRecentTips;
            if (taskbarRecentTips == null) {
                gi.k.Z("taskbarRecentTips");
                throw null;
            }
            taskbarRecentTips.hide();
            j();
            BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new u(this, null), 3, null);
        }
        ConfigChecker configChecker2 = this.N;
        if (configChecker2 == null) {
            gi.k.Z("configChecker");
            throw null;
        }
        if (configChecker2.invoke(configuration)) {
            if (n()) {
                this.w.setConfigChanging(true);
                View rootView = getRootView();
                if (rootView != null) {
                    ViewExtensionKt.invokeLayoutFinished$default(rootView, null, new hc.c(16, this), 1, null);
                }
                t(((Number) l().K.getValue()).intValue() == 1);
            }
            vd.d dVarD = l().d();
            if (dVarD != null) {
                dVarD.Y();
            }
            l().k();
            m();
            this.A.c(getContext().getResources().getDisplayMetrics().density);
            s(this, 0, false, 63);
            if (!zIsDarkModeChanged) {
                r();
            }
            NavigationBarButtonsLayout navigationBarButtonsLayout = this.F;
            if (navigationBarButtonsLayout == null) {
                gi.k.Z("navigationBarButtonsLayout");
                throw null;
            }
            navigationBarButtonsLayout.a(configuration);
            NavigationBarGesturesLayout navigationBarGesturesLayout = this.J;
            if (navigationBarGesturesLayout == null) {
                gi.k.Z("navigationBarGesturesLayout");
                throw null;
            }
            navigationBarGesturesLayout.j(configuration);
            d dVar = this.G;
            if (dVar == null) {
                gi.k.Z("navigationBarContextualLayout");
                throw null;
            }
            dVar.e(configuration);
            if (ModelFeature.Companion.isFoldModel()) {
                if (configuration.semDisplayDeviceType == 0) {
                    this.f25564j.b();
                } else {
                    this.f25568n.b();
                }
            }
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        Drawable layerDrawable;
        View view;
        Flow flowFlowCombine;
        LogTagBuildersKt.info(this, "createView()");
        Continuation continuation = null;
        ud.a aVar = (ud.a) DataBindingUtil.inflate(getLayoutInflater(), R.layout.layout_taskbar_pot_view, null, false);
        gi.k.l(aVar, "this");
        TaskbarView taskbarView = aVar.f23794q;
        gi.k.l(taskbarView, "taskBar");
        NavigationBarButtonsLayout navigationBarButtonsLayout = aVar.f23790m;
        gi.k.l(navigationBarButtonsLayout, "navbarButtonContainer");
        this.w.setUp(taskbarView, navigationBarButtonsLayout);
        aVar.setLifecycleOwner(this);
        TaskbarViewModel taskbarViewModelL = l();
        getHoneyData().getId();
        taskbarViewModelL.getClass();
        taskbarViewModelL.f7260q = new vd.e(getContext(), l().f().isDexSpace(), k(), this.A).f24527b;
        aVar.c(taskbarViewModelL);
        LocatedAppBouncing locatedAppBouncing = this.locatedAppBouncing;
        if (locatedAppBouncing == null) {
            gi.k.Z("locatedAppBouncing");
            throw null;
        }
        aVar.f23797t.setLocatedAppBouncing(locatedAppBouncing);
        taskbarView.setLayoutInfo(l().f7260q);
        taskbarView.setFloating(l().Z);
        taskbarView.setGestureProgress(new p(this, 0));
        int i6 = 1;
        taskbarView.setVisibilityChanged(new p(this, 1));
        this.C = taskbarView;
        taskbarView.setup(this.f25565k);
        TaskbarView taskbarView2 = this.C;
        if (taskbarView2 == null) {
            gi.k.Z("taskbarContainer");
            throw null;
        }
        WeakHashMap weakHashMap = y0.y0.f25901a;
        if (y0.n0.b(taskbarView2)) {
            BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new n0(this, null), 3, null);
        } else {
            taskbarView2.addOnAttachStateChangeListener(new u9.g(taskbarView2, this, i6));
        }
        LinearLayout linearLayout = aVar.f23784e;
        gi.k.l(linearLayout, "divider");
        this.D = linearLayout;
        this.F = navigationBarButtonsLayout;
        NavigationBarGesturesLayout navigationBarGesturesLayout = aVar.f23791n;
        gi.k.l(navigationBarGesturesLayout, "navbarGestureContainer");
        this.J = navigationBarGesturesLayout;
        FrameLayout frameLayout = aVar.f23789l;
        gi.k.l(frameLayout, "leftRemoteview");
        this.H = frameLayout;
        FrameLayout frameLayout2 = aVar.f23793p;
        gi.k.l(frameLayout2, "rightRemoteview");
        this.I = frameLayout2;
        ImageView imageView = aVar.f23786i;
        gi.k.l(imageView, "floatingAllAppsButton");
        this.E = imageView;
        OpenThemeDataSource openThemeDataSource = this.f25573s;
        int i10 = 2;
        if (openThemeDataSource.isDefaultTheme()) {
            layerDrawable = getContext().getResources().getDrawable(R.drawable.ic_all_apps, null);
            gi.k.l(layerDrawable, "context.resources.getDra…           null\n        )");
        } else {
            Drawable drawableLoadDrawable = openThemeDataSource.loadDrawable(ThemeItem.TASKBAR_ALL_APPS_LIGHT);
            Drawable drawableLoadDrawable2 = openThemeDataSource.loadDrawable(ThemeItem.TASKBAR_ALL_APPS_DARK);
            LogTagBuildersKt.info(this, "getThemeAppsBtnDrawable light=" + drawableLoadDrawable + ", dark=" + drawableLoadDrawable2);
            Drawable[] drawableArr = new Drawable[2];
            if (drawableLoadDrawable == null) {
                drawableLoadDrawable = getContext().getResources().getDrawable(R.drawable.ic_all_apps_light, null);
            }
            drawableArr[0] = drawableLoadDrawable;
            if (drawableLoadDrawable2 == null) {
                drawableLoadDrawable2 = getContext().getResources().getDrawable(R.drawable.ic_all_apps_dark, null);
            }
            drawableArr[1] = drawableLoadDrawable2;
            layerDrawable = new LayerDrawable(drawableArr);
        }
        imageView.setImageDrawable(layerDrawable);
        if (n()) {
            ImageView imageView2 = this.E;
            if (imageView2 == null) {
                gi.k.Z("allAppsButton");
                throw null;
            }
            imageView2.setTooltipText(getContext().getResources().getString(R.string.all_apps));
        }
        this.M = aVar.f23795r;
        o();
        HoneySharedData honeySharedData = this.f25562h;
        MutableStateFlow state = HoneySharedDataKt.getState(honeySharedData, "HotseatCount");
        if (state != null && (flowFlowCombine = FlowKt.flowCombine(state, l().f7268z, new e0(this, null))) != null) {
            FlowKt.launchIn(flowFlowCombine, getHoneyPotScope());
        }
        MutableStateFlow state2 = HoneySharedDataKt.getState(honeySharedData, "HistoryCount");
        if (state2 != null) {
            MutableStateFlow state3 = HoneySharedDataKt.getState(honeySharedData, "RunningCount");
            gi.k.j(state3);
            Flow flowFlowCombine2 = FlowKt.flowCombine(state2, FlowKt.asStateFlow(state3), new p8.b(this, continuation, i10));
            if (flowFlowCombine2 != null) {
                FlowKt.launchIn(flowFlowCombine2, getHoneyPotScope());
            }
        }
        l().f7264u.observe(this, new com.honeyspace.ui.common.d(17, new p(this, 2)));
        FlowKt.launchIn(FlowKt.onEach(this.f25571q.get(GlobalSettingKeys.INSTANCE.getTASK_BAR_RECENT_ENABLED()), new f0(this, null)), getHoneyPotScope());
        if (((Boolean) l().h().getValue()).booleanValue() && Rune.Companion.getSUPPORT_REALTIME_BLUR()) {
            SemBlurInfo semBlurInfoBuild = new SemBlurInfo.Builder(0).setRadius((ResourceUtil.INSTANCE.getScreenInches(getContext()) > 10.0d ? 1 : (ResourceUtil.INSTANCE.getScreenInches(getContext()) == 10.0d ? 0 : -1)) >= 0 ? getContext().getResources().getInteger(R.integer.docked_taskbar_blur_radius) : getContext().getResources().getInteger(R.integer.docked_taskbar_small_blur_radius)).setBackgroundColor(n0.g.b(getContext(), R.color.docked_taskbar_bg_blur_color)).build();
            gi.k.l(semBlurInfoBuild, "Builder(SemBlurInfo.BLUR…\n                .build()");
            View view2 = this.M;
            if (view2 != null) {
                view2.semSetBlurInfo(semBlurInfoBuild);
            }
        } else if (((Boolean) l().h().getValue()).booleanValue() && !Rune.Companion.getSUPPORT_REALTIME_BLUR() && (view = this.M) != null) {
            view.setBackgroundColor(n0.g.b(getContext(), R.color.docked_taskbar_bg_color));
        }
        Context context = getContext();
        CoroutineScope honeyPotScope = getHoneyPotScope();
        n8.e eVar = this.f25578y;
        FrameLayout frameLayout3 = aVar.f23788k;
        gi.k.l(frameLayout3, "leftContextualButton");
        FrameLayout frameLayout4 = aVar.f23792o;
        gi.k.l(frameLayout4, "rightContextualButton");
        FrameLayout frameLayout5 = this.H;
        if (frameLayout5 == null) {
            gi.k.Z("leftRemoteViewContainer");
            throw null;
        }
        FrameLayout frameLayout6 = this.I;
        if (frameLayout6 == null) {
            gi.k.Z("rightRemoteViewContainer");
            throw null;
        }
        this.G = new d(context, honeyPotScope, eVar, aVar, frameLayout3, frameLayout4, frameLayout5, frameLayout6);
        NavigationBarButtonsLayout navigationBarButtonsLayout2 = this.F;
        if (navigationBarButtonsLayout2 == null) {
            gi.k.Z("navigationBarButtonsLayout");
            throw null;
        }
        TaskbarTips taskbarTips = this.taskbarTips;
        if (taskbarTips == null) {
            gi.k.Z("taskbarTips");
            throw null;
        }
        TaskbarRecentTips taskbarRecentTips = this.taskbarRecentTips;
        if (taskbarRecentTips == null) {
            gi.k.Z("taskbarRecentTips");
            throw null;
        }
        navigationBarButtonsLayout2.d(this, taskbarTips, taskbarRecentTips, this.f25563i, this.f25564j, this.f25566l);
        NavigationBarGesturesLayout navigationBarGesturesLayout2 = this.J;
        if (navigationBarGesturesLayout2 == null) {
            gi.k.Z("navigationBarGesturesLayout");
            throw null;
        }
        TaskbarTips taskbarTips2 = this.taskbarTips;
        if (taskbarTips2 == null) {
            gi.k.Z("taskbarTips");
            throw null;
        }
        navigationBarGesturesLayout2.l(this, taskbarTips2, this.f25563i, this.f25564j, this.f25566l);
        d dVar = this.G;
        if (dVar == null) {
            gi.k.Z("navigationBarContextualLayout");
            throw null;
        }
        TaskbarTips taskbarTips3 = this.taskbarTips;
        if (taskbarTips3 == null) {
            gi.k.Z("taskbarTips");
            throw null;
        }
        TaskbarRecentTips taskbarRecentTips2 = this.taskbarRecentTips;
        if (taskbarRecentTips2 == null) {
            gi.k.Z("taskbarRecentTips");
            throw null;
        }
        dVar.h(this, taskbarTips3, taskbarRecentTips2, this.f25563i, this.f25564j, this.f25566l, this.f25568n);
        View root = aVar.getRoot();
        gi.k.l(root, "root");
        if (!y0.y0.e(root) || root.isLayoutRequested()) {
            root.addOnLayoutChangeListener(new f.g(this, aVar, 3));
        } else {
            View root2 = aVar.getRoot();
            gi.k.l(root2, "root");
            yd.b bVar = new yd.b(root2, aVar, l(), k());
            this.L = bVar;
            bVar.b();
            navigationBarButtonsLayout.addOnLayoutChangeListener(new n(this, 0));
            taskbarView.addOnLayoutChangeListener(new n(this, 1));
            p(0, true);
            f(this);
            b(this);
            c(this);
            e(this);
            FlowKt.launchIn(FlowKt.onEach(l().X, new h0(this, null)), getHoneyPotScope());
            FlowKt.launchIn(FlowKt.onEach(this.f25575u.getIconSource().getIconCacheResetForTaskbar(), new t(this, null)), getHoneyPotScope());
            if (!this.T && n()) {
                g(this);
            }
            NavigationBarButtonsLayout navigationBarButtonsLayout3 = this.F;
            if (navigationBarButtonsLayout3 == null) {
                gi.k.Z("navigationBarButtonsLayout");
                throw null;
            }
            navigationBarButtonsLayout3.post(new android.support.v4.media.j(this, aVar, 7));
            if (!((Boolean) l().h().getValue()).booleanValue()) {
                FlowKt.launchIn(FlowKt.onEach(l().g(), new q(this, null)), getHoneyPotScope());
                if (Rune.Companion.getHOME_SUPPORT_FLOATING_TASKBAR()) {
                    FlowKt.launchIn(FlowKt.onEach(l().c(), new r(this, null)), getHoneyPotScope());
                }
            }
            d(this);
            TaskbarVisibilityController.updateVisibility$default(this.f25576v, false, 0L, 3, null);
        }
        View root3 = aVar.getRoot();
        gi.k.l(root3, "root");
        return root3;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.B;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0050  */
    /* JADX WARN: Code duplicated, block: B:52:0x00ad  */
    /* JADX WARN: Code duplicated, block: B:53:0x00af  */
    /* JADX WARN: Code duplicated, block: B:55:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:57:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:63:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:65:0x00df  */
    /* JADX WARN: Code duplicated, block: B:67:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:69:0x00ea  */
    /* JADX WARN: Code duplicated, block: B:71:0x00ee  */
    /* JADX WARN: Code duplicated, block: B:73:0x00f2  */
    public final void i(boolean z2) {
        boolean z3;
        NavigationBarButtonsLayout navigationBarButtonsLayout;
        int right;
        TaskbarView taskbarView;
        NavigationBarButtonsLayout navigationBarButtonsLayout2;
        int right2;
        TaskbarView taskbarView2;
        int left;
        MutableStateFlow state = HoneySharedDataKt.getState(this.f25562h, "TaskbarState");
        if (!(state != null && ((Number) state.getValue()).intValue() == 0) || ((Boolean) l().f7259p.getValue()).booleanValue()) {
            NavigationBarButtonsLayout navigationBarButtonsLayout3 = this.F;
            if (navigationBarButtonsLayout3 == null) {
                gi.k.Z("navigationBarButtonsLayout");
                throw null;
            }
            float f10 = 0.0f;
            if (navigationBarButtonsLayout3.getVisibility() != 0) {
                z3 = false;
            } else {
                NavigationBarButtonsLayout navigationBarButtonsLayout4 = this.F;
                if (navigationBarButtonsLayout4 == null) {
                    gi.k.Z("navigationBarButtonsLayout");
                    throw null;
                }
                if (navigationBarButtonsLayout4.getAlpha() > 0.0f) {
                    z3 = true;
                } else {
                    z3 = false;
                }
            }
            AnimatorSet animatorSet = this.S;
            if (animatorSet.isRunning()) {
                animatorSet.cancel();
            }
            TaskbarView taskbarView3 = this.C;
            if (taskbarView3 == null) {
                gi.k.Z("taskbarContainer");
                throw null;
            }
            float translationX = taskbarView3.getTranslationX();
            if (z3) {
                TaskbarView taskbarView4 = this.C;
                if (taskbarView4 == null) {
                    gi.k.Z("taskbarContainer");
                    throw null;
                }
                int right3 = taskbarView4.getRight();
                NavigationBarButtonsLayout navigationBarButtonsLayout5 = this.F;
                if (navigationBarButtonsLayout5 == null) {
                    gi.k.Z("navigationBarButtonsLayout");
                    throw null;
                }
                if (right3 > navigationBarButtonsLayout5.getLeft() && ((Number) l().Q.getValue()).intValue() != 0) {
                    NavigationBarButtonsLayout navigationBarButtonsLayout6 = this.F;
                    if (navigationBarButtonsLayout6 == null) {
                        gi.k.Z("navigationBarButtonsLayout");
                        throw null;
                    }
                    right2 = navigationBarButtonsLayout6.getLeft();
                    TaskbarView taskbarView5 = this.C;
                    if (taskbarView5 == null) {
                        gi.k.Z("taskbarContainer");
                        throw null;
                    }
                    left = taskbarView5.getRight();
                } else if (z3) {
                    navigationBarButtonsLayout = this.F;
                    if (navigationBarButtonsLayout != null) {
                        gi.k.Z("navigationBarButtonsLayout");
                        throw null;
                    }
                    right = navigationBarButtonsLayout.getRight();
                    taskbarView = this.C;
                    if (taskbarView != null) {
                        gi.k.Z("taskbarContainer");
                        throw null;
                    }
                    if (right > taskbarView.getLeft()) {
                        navigationBarButtonsLayout2 = this.F;
                        if (navigationBarButtonsLayout2 != null) {
                            gi.k.Z("navigationBarButtonsLayout");
                            throw null;
                        }
                        right2 = navigationBarButtonsLayout2.getRight();
                        taskbarView2 = this.C;
                        if (taskbarView2 != null) {
                            gi.k.Z("taskbarContainer");
                            throw null;
                        }
                        left = taskbarView2.getLeft();
                    }
                }
                f10 = right2 - left;
            } else if (z3) {
                navigationBarButtonsLayout = this.F;
                if (navigationBarButtonsLayout != null) {
                    gi.k.Z("navigationBarButtonsLayout");
                    throw null;
                }
                right = navigationBarButtonsLayout.getRight();
                taskbarView = this.C;
                if (taskbarView != null) {
                    gi.k.Z("taskbarContainer");
                    throw null;
                }
                if (right > taskbarView.getLeft() && ((Number) l().Q.getValue()).intValue() == 0) {
                    navigationBarButtonsLayout2 = this.F;
                    if (navigationBarButtonsLayout2 != null) {
                        gi.k.Z("navigationBarButtonsLayout");
                        throw null;
                    }
                    right2 = navigationBarButtonsLayout2.getRight();
                    taskbarView2 = this.C;
                    if (taskbarView2 != null) {
                        gi.k.Z("taskbarContainer");
                        throw null;
                    }
                    left = taskbarView2.getLeft();
                    f10 = right2 - left;
                }
            }
            if (!z2) {
                TaskbarView taskbarView6 = this.C;
                if (taskbarView6 == null) {
                    gi.k.Z("taskbarContainer");
                    throw null;
                }
                taskbarView6.setTranslationX(f10);
                this.R = false;
                return;
            }
            TaskbarView taskbarView7 = this.C;
            if (taskbarView7 == null) {
                gi.k.Z("taskbarContainer");
                throw null;
            }
            ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(taskbarView7, (Property<TaskbarView, Float>) View.TRANSLATION_X, translationX, f10);
            objectAnimatorOfFloat.setInterpolator(new DecelerateInterpolator());
            objectAnimatorOfFloat.setDuration(300L);
            objectAnimatorOfFloat.addListener(new m6.s(12, this));
            animatorSet.play(objectAnimatorOfFloat);
            animatorSet.start();
        }
    }

    public final void j() {
        AlertDialog alertDialog = this.P;
        boolean z2 = false;
        if (alertDialog != null && alertDialog.isShowing()) {
            z2 = true;
        }
        if (z2) {
            AlertDialog alertDialog2 = this.P;
            if (alertDialog2 != null) {
                alertDialog2.dismiss();
            }
            this.P = null;
        }
    }

    public final CombinedDexInfo k() {
        CombinedDexInfo combinedDexInfo = this.combinedDexInfo;
        if (combinedDexInfo != null) {
            return combinedDexInfo;
        }
        gi.k.Z("combinedDexInfo");
        throw null;
    }

    public final TaskbarViewModel l() {
        return (TaskbarViewModel) this.K.getValue();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void m() {
        View viewFindViewById;
        if (((Boolean) l().Z.getValue()).booleanValue()) {
            TaskbarView taskbarView = this.C;
            if (taskbarView == null) {
                gi.k.Z("taskbarContainer");
                throw null;
            }
            LogTagBuildersKt.info(this, "initFloatingTaskbar()");
            ViewGroup.LayoutParams layoutParams = taskbarView.getLayoutParams();
            gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams");
            RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) layoutParams;
            layoutParams2.removeRule(6);
            vd.d dVar = l().f7260q;
            if (dVar != null) {
                Integer num = (Integer) l().f7264u.getValue();
                if (num == null) {
                    num = 0;
                }
                gi.k.l(num, "taskbarViewModel.totalCount.value ?: 0");
                dVar.V(num.intValue(), false, false, true, 0, false, false);
                FlowKt.launchIn(FlowKt.onEach(dVar.v(), new s(this, layoutParams2, taskbarView, null)), getHoneyPotScope());
                return;
            }
            return;
        }
        TaskbarView taskbarView2 = this.C;
        if (taskbarView2 == null) {
            gi.k.Z("taskbarContainer");
            throw null;
        }
        LogTagBuildersKt.info(this, "initDefaultTaskbar()");
        int taskbarHeight = this.f25579z.getTaskbarHeight(getContext());
        ViewGroup.LayoutParams layoutParams3 = taskbarView2.getLayoutParams();
        gi.k.k(layoutParams3, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams");
        RelativeLayout.LayoutParams layoutParams4 = (RelativeLayout.LayoutParams) layoutParams3;
        View rootView = getRootView();
        ViewGroup.LayoutParams layoutParams5 = (rootView == null || (viewFindViewById = rootView.findViewById(R.id.taskbar_height_view)) == null) ? null : viewFindViewById.getLayoutParams();
        if (layoutParams5 != null) {
            layoutParams5.height = taskbarHeight;
        }
        layoutParams4.addRule(6, R.id.taskbar_height_view);
        layoutParams4.height = -1;
        layoutParams4.topMargin = 0;
        TaskbarView taskbarView3 = this.C;
        if (taskbarView3 == null) {
            gi.k.Z("taskbarContainer");
            throw null;
        }
        this.f25567m.updateTaskbarState(taskbarHeight, taskbarView3.f7230i);
        yd.c cVar = this.L;
        if (cVar != null) {
            cVar.b();
        }
        taskbarView2.setTranslationY(0.0f);
    }

    public final boolean n() {
        return k().isDockedTaskbar().getValue().booleanValue();
    }

    public final void o() {
        Honey honeyCreateHoney;
        LogTagBuildersKt.info(this, "rebuildChild()");
        for (Honey honey : getHoneys()) {
            TaskbarView taskbarView = this.C;
            if (taskbarView == null) {
                gi.k.Z("taskbarContainer");
                throw null;
            }
            taskbarView.removeView(honey.getView());
        }
        clearHoneys();
        HoneyType honeyType = HoneyType.HOTSEAT;
        Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this, null, honeyType.getType(), this.f25570p.getHoneyGroupData(honeyType.getType(), (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && this.f25572r.isCoverMainSyncEnabled()) ? DisplayType.COVER : DisplayType.MAIN).get(0).getId(), null, 8, null);
        if (honeyCreateHoney$default != null) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -1);
            TaskbarView taskbarView2 = this.C;
            if (taskbarView2 == null) {
                gi.k.Z("taskbarContainer");
                throw null;
            }
            taskbarView2.addView(honeyCreateHoney$default.getView(), 1, layoutParams);
        }
        TaskbarView taskbarView3 = this.C;
        if (taskbarView3 == null) {
            gi.k.Z("taskbarContainer");
            throw null;
        }
        if (((Boolean) l().f7259p.getValue()).booleanValue()) {
            LogTagBuildersKt.info(this, "create RunningTaskPot");
            honeyCreateHoney = HoneyPot.createHoney$default(this, null, HoneyType.RUNNINGTASKS.getType(), 1, null, 8, null);
        } else {
            LogTagBuildersKt.info(this, "create HistoryPot");
            honeyCreateHoney = createHoney(null, HoneyType.HISTORY.getType(), 11, getHoneyData().getData());
        }
        if (honeyCreateHoney != null) {
            taskbarView3.addView(honeyCreateHoney.getView(), taskbarView3.getChildCount(), new LinearLayout.LayoutParams(-2, -1));
        }
        s(this, 0, false, 63);
        r();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onCreate() {
        super.onCreate();
        Configuration configuration = getContext().getResources().getConfiguration();
        gi.k.l(configuration, "context.resources.configuration");
        this.N = new ConfigChecker(configuration);
        BasicRuneWrapper.NAVBAR_ENABLED = true;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public final void onDestroy() {
        l().f7264u.removeObservers(this);
        yd.c cVar = this.L;
        if (cVar != null) {
            yd.b bVar = (yd.b) cVar;
            View view = bVar.f26091e;
            if (view.getParent() != null && !(view.getParent() instanceof FrameLayout)) {
                ((WindowManager) bVar.f26082o.getSystemService(WindowManager.class)).removeViewImmediate(view);
            }
        }
        this.w.release();
        d dVar = this.G;
        if (dVar == null) {
            gi.k.Z("navigationBarContextualLayout");
            throw null;
        }
        dVar.f25462u.onDestroy();
        j();
        super.onDestroy();
    }

    public final void p(int i6, boolean z2) {
        Drawable background;
        int color = (z2 || i6 == 0) ? getContext().getResources().getColor(R.color.taskbar_background, null) : getContext().getResources().getColor(R.color.taskbar_appearance_background, null);
        View view = this.M;
        if (view == null || (background = view.getBackground()) == null) {
            return;
        }
        GradientDrawable gradientDrawable = background instanceof GradientDrawable ? (GradientDrawable) background : null;
        if (gradientDrawable != null) {
            gradientDrawable.setColor((16777215 & color) | (i6 << 24));
        }
    }

    public final void q() {
        Drawable background;
        int color = getContext().getResources().getColor(R.color.taskbar_appearance_opaque_background, null);
        View view = this.M;
        if (view == null || (background = view.getBackground()) == null) {
            return;
        }
        GradientDrawable gradientDrawable = background instanceof GradientDrawable ? (GradientDrawable) background : null;
        if (gradientDrawable != null) {
            gradientDrawable.setColor(color);
        }
    }

    public final void r() {
        vd.d dVar = l().f7260q;
        Integer numValueOf = dVar != null ? Integer.valueOf(dVar.z()) : null;
        vd.d dVar2 = l().f7260q;
        LogTagBuildersKt.info(this, "updateChildData: iconSize = " + numValueOf + " iconWidth = " + (dVar2 != null ? Integer.valueOf(dVar2.A()) : null));
        for (Honey honey : getHoneys()) {
            vd.d dVar3 = l().f7260q;
            this.w.setItemWidth(dVar3 != null ? dVar3.A() : 0);
            int id2 = getHoneyData().getId();
            Integer[] numArr = new Integer[2];
            vd.d dVar4 = l().f7260q;
            numArr[0] = dVar4 != null ? Integer.valueOf(dVar4.z()) : null;
            vd.d dVar5 = l().f7260q;
            numArr[1] = dVar5 != null ? Integer.valueOf(dVar5.A()) : null;
            honey.updateData(new HoneyData(id2, uh.a.P(numArr), null, null, 12, null));
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void refresh(int i6) {
        LogTagBuildersKt.info(this, "refresh()");
        FolderStyle folderStyle = this.folderStyle;
        if (folderStyle == null) {
            gi.k.Z("folderStyle");
            throw null;
        }
        Resources resources = getContext().getResources();
        gi.k.l(resources, "context.resources");
        folderStyle.initBackgroundData(resources);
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

    public final void t(boolean z2) {
        l().f7245d0.set(Integer.valueOf(z2 ? 8 : 0));
        l().l();
        NavigationBarButtonsLayout navigationBarButtonsLayout = this.F;
        if (navigationBarButtonsLayout == null) {
            gi.k.Z("navigationBarButtonsLayout");
            throw null;
        }
        navigationBarButtonsLayout.e(z2);
        d dVar = this.G;
        if (dVar == null) {
            gi.k.Z("navigationBarContextualLayout");
            throw null;
        }
        dVar.B = z2;
        NavigationBarButtonsLayout navigationBarButtonsLayout2 = this.F;
        if (navigationBarButtonsLayout2 == null) {
            gi.k.Z("navigationBarButtonsLayout");
            throw null;
        }
        navigationBarButtonsLayout2.f();
        NavigationBarGesturesLayout navigationBarGesturesLayout = this.J;
        if (navigationBarGesturesLayout == null) {
            gi.k.Z("navigationBarGesturesLayout");
            throw null;
        }
        navigationBarGesturesLayout.p();
        d dVar2 = this.G;
        if (dVar2 == null) {
            gi.k.Z("navigationBarContextualLayout");
            throw null;
        }
        dVar2.k();
        if (((Number) l().I.getValue()).intValue() != 1) {
            this.R = true;
        }
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0084  */
    /* JADX WARN: Code duplicated, block: B:34:0x00c4  */
    public final void u() {
        x0 x0Var = this.f25568n;
        Display display = x0Var.f25597a.getDisplay();
        if (display != null) {
            display.getRotation();
        }
        FrameLayout frameLayout = this.H;
        if (frameLayout == null) {
            gi.k.Z("leftRemoteViewContainer");
            throw null;
        }
        FrameLayout frameLayout2 = this.I;
        if (frameLayout2 == null) {
            gi.k.Z("rightRemoteViewContainer");
            throw null;
        }
        x0Var.f25603g = frameLayout;
        x0Var.f25604h = frameLayout2;
        x0Var.d();
        FrameLayout frameLayout3 = x0Var.f25603g;
        final int i6 = 0;
        if (frameLayout3 != null) {
            frameLayout3.setOnClickListener(new View.OnClickListener(i6) { // from class: xd.t0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                }
            });
        }
        FrameLayout frameLayout4 = x0Var.f25604h;
        final int i10 = 1;
        if (frameLayout4 != null) {
            frameLayout4.setOnClickListener(new View.OnClickListener(i10) { // from class: xd.t0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                }
            });
        }
        td.f fVarC = x0Var.c(0);
        td.f fVarC2 = x0Var.c(1);
        int dimensionPixelOffset = x0Var.f25597a.getResources().getDimensionPixelOffset(R.dimen.navbar_remoteview_padding);
        TaskbarUtil taskbarUtil = x0Var.f25598b;
        if (fVarC == null) {
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain()), null, null, new u0(x0Var, null), 3, null);
        } else {
            if (!taskbarUtil.isNavigationGesture() || x0Var.d()) {
                fVarC.f23047d.setPadding(0, dimensionPixelOffset, 0, dimensionPixelOffset);
                FrameLayout frameLayout5 = x0Var.f25603g;
                gi.k.j(frameLayout5);
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain()), null, null, new td.e(fVarC, frameLayout5, null), 3, null);
            } else {
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain()), null, null, new u0(x0Var, null), 3, null);
            }
        }
        if (fVarC2 == null) {
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain()), null, null, new v0(x0Var, null), 3, null);
        } else {
            if (!taskbarUtil.isNavigationGesture()) {
                fVarC2.f23047d.setPadding(0, dimensionPixelOffset, 0, dimensionPixelOffset);
                FrameLayout frameLayout6 = x0Var.f25604h;
                gi.k.j(frameLayout6);
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain()), null, null, new td.e(fVarC2, frameLayout6, null), 3, null);
            } else {
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain()), null, null, new v0(x0Var, null), 3, null);
            }
        }
        d dVar = this.G;
        if (dVar == null) {
            gi.k.Z("navigationBarContextualLayout");
            throw null;
        }
        boolean zI = dVar.i(true);
        d dVar2 = this.G;
        if (dVar2 != null) {
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain()), null, null, new w0(zI, x0Var, dVar2.i(false), null), 3, null);
        } else {
            gi.k.Z("navigationBarContextualLayout");
            throw null;
        }
    }
}
