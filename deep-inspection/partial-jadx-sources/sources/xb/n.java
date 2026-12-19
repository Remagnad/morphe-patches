package xb;

import android.content.Context;
import android.graphics.PointF;
import android.os.PowerManager;
import android.view.ContextThemeWrapper;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import androidx.appcompat.widget.f2;
import androidx.lifecycle.LifecycleOwner;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.CoroutineModule_ProvideDefaultDispatcherFactory;
import com.honeyspace.common.di.HoneyComponent;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ClassicDexModeHelper;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.NavigationSizeSource;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneyWindowController;
import com.honeyspace.sdk.NavigationModeSource;
import com.honeyspace.sdk.OpenFolderMode;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.honeyspace.ui.common.LocatedAppBouncing;
import com.honeyspace.ui.common.SPayHandler;
import com.honeyspace.ui.common.entity.UiLifecycleObserver;
import com.honeyspace.ui.common.pagereorder.PageReorder;
import com.honeyspace.ui.common.widget.ResizableFrameHolder;
import com.honeyspace.ui.common.wrapper.PowerManagerWrapper;
import com.honeyspace.ui.honeypots.homescreen.presentation.HomeView;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import gi.k;
import java.util.ArrayList;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import mm.h;
import mm.n;
import vb.a;
import xb.c0;
import xb.d0;
import xb.e0;
import xb.f0;
import xb.m0;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25371e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m0 f25372h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ n(m0 m0Var, int i6) {
        super(0);
        this.f25371e = i6;
        this.f25372h = m0Var;
    }

    /* JADX WARN: Type inference failed for: r11v0, types: [xb.j0] */
    public final void invoke() {
        mm.n nVar;
        ViewParent parent;
        int i6 = this.f25371e;
        final m0 m0Var = this.f25372h;
        switch (i6) {
            case 0:
                m0Var.clearHoneys();
                return;
            case 1:
                View rootView = m0Var.getRootView();
                if (rootView == null || (parent = rootView.getParent()) == null) {
                    nVar = null;
                } else {
                    ViewGroup viewGroup = (ViewGroup) parent;
                    viewGroup.removeViewInLayout(m0Var.getRootView());
                    m0Var.setRootView(null);
                    viewGroup.addView(m0Var.getView());
                    nVar = mm.n.f17980a;
                }
                if (nVar == null) {
                    LogTagBuildersKt.errorInfo(m0Var, "configurationChanged spaceRotView is null");
                    return;
                }
                return;
            case 2:
                m0Var.getClass();
                DisplayType display_cover = Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && (m0Var.f25359n.isCoverMainSyncEnabled() || ContextExtensionKt.isCoverDisplay(m0Var.getContext())) ? DeviceStatusSource.Companion.getDISPLAY_COVER() : DeviceStatusSource.Companion.getDISPLAY_MAIN();
                HoneyDataSource honeyDataSource = m0Var.honeyDataSource;
                if (honeyDataSource == null) {
                    gi.k.Z("honeyDataSource");
                    throw null;
                }
                for (ItemGroupData itemGroupData : honeyDataSource.getHoneyGroupData(m0Var.getHoneyData().getId(), display_cover)) {
                    m0Var.layoutHoney(itemGroupData.getRefPackageName(), itemGroupData.getType(), itemGroupData.getId(), itemGroupData.getPositionData());
                }
                if (m0Var.C) {
                    return;
                }
                if (m0Var.B == null) {
                    vb.a aVar = new vb.a(m0Var.getContext(), new vb.b(new g0(1, m0Var), new g0(2, m0Var), new i0(m0Var), new g0(3, m0Var), m0Var.f25352e), new c6.a());
                    aVar.l();
                    aVar.k();
                    m0Var.B = aVar;
                }
                HoneyComponent hiltComponent = m0Var.getHiltComponent();
                if (hiltComponent != null) {
                    b bVar = (b) EntryPoints.get(hiltComponent, b.class);
                    HomeView homeView = m0Var.f25368x;
                    if (homeView == null) {
                        gi.k.Z("homeView");
                        throw null;
                    }
                    gl.o oVar = (gl.o) bVar;
                    homeView.honeyPotScope = (CoroutineScope) oVar.f12316h.get();
                    gl.t tVar = oVar.f12313e;
                    homeView.defaultDispatcher = CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c);
                    gl.q qVar = oVar.f12314f;
                    homeView.quickOptionUtil = (QuickOptionUtil) qVar.f12372i1.get();
                    homeView.locatedAppBouncing = (LocatedAppBouncing) qVar.q3.get();
                    homeView.pageOverlayMover = (vb.h) tVar.w2.get();
                    homeView.resizableFrameHolder = (ResizableFrameHolder) qVar.N1.get();
                    homeView.honeySharedData = (HoneySharedData) qVar.O0.get();
                    homeView.honeyScreenManager = (HoneyScreenManager) qVar.P0.get();
                    homeView.honeyWindowController = (HoneyWindowController) qVar.A1.get();
                    homeView.globalSettingsDataSource = (GlobalSettingsDataSource) tVar.f12522r.get();
                    homeView.sPayHandler = (SPayHandler) qVar.f12442x1.get();
                    homeView.deXModeHelper = (ClassicDexModeHelper) tVar.f12487i0.get();
                    homeView.accessibilityUtils = (AccessibilityUtils) tVar.f12478g0.get();
                    homeView.navigationModeSource = (NavigationModeSource) tVar.f12483h0.get();
                    homeView.navigationSizeSource = (NavigationSizeSource) tVar.L1.get();
                    homeView.saLogging = (SALogging) tVar.f12462c0.get();
                    homeView.preferenceDataSource = qVar.f12349d;
                    homeView.pageReorder = (PageReorder) qVar.f12439w3.get();
                    a aVar2 = new a(oVar.f12309a);
                    aVar2.honeyScreenManager = (HoneyScreenManager) qVar.P0.get();
                    homeView.contextPopupMenu = aVar2;
                }
                m0Var.getDaggerComponent();
                final HomeView homeView2 = m0Var.f25368x;
                if (homeView2 == null) {
                    gi.k.Z("homeView");
                    throw null;
                }
                vb.a aVar3 = m0Var.B;
                ?? r11 = new kotlin.jvm.internal.q(m0Var) { // from class: xb.j0
                    @Override // kotlin.jvm.internal.q, bn.k
                    public final Object get() {
                        return Boolean.valueOf(((m0) this.receiver).h());
                    }
                };
                g0 g0Var = new g0(4, m0Var);
                final g0 g0Var2 = new g0(5, m0Var);
                n nVar2 = new n(m0Var, 4);
                g0 g0Var3 = new g0(0, m0Var);
                SystemUiProxy systemUiProxy = m0Var.f25355j;
                gi.k.m(systemUiProxy, "systemUiProxy");
                homeView2.f6907j = m0Var;
                vb.h pageOverlayMover = homeView2.getPageOverlayMover();
                SPayHandler sPayHandler = homeView2.getSPayHandler();
                pageOverlayMover.getClass();
                gi.k.m(sPayHandler, "sPayHandler");
                pageOverlayMover.f24432o = homeView2;
                pageOverlayMover.f24436s = sPayHandler;
                pageOverlayMover.f24437t = g0Var3;
                ArrayList arrayList = homeView2.f6905h;
                Context context = homeView2.getContext();
                gi.k.l(context, "context");
                HoneyScreenManager honeyScreenManager = homeView2.getHoneyScreenManager();
                HoneyScreen honeyScreen = homeView2.f6907j;
                if (honeyScreen == null) {
                    gi.k.Z("honeyScreen");
                    throw null;
                }
                arrayList.add(new zb.p(context, honeyScreenManager, honeyScreen, homeView2.getHoneyWindowController(), systemUiProxy, g0Var, r11, nVar2));
                Context context2 = homeView2.getContext();
                gi.k.l(context2, "context");
                HoneyScreenManager honeyScreenManager2 = homeView2.getHoneyScreenManager();
                HoneyScreen honeyScreen2 = homeView2.f6907j;
                if (honeyScreen2 == null) {
                    gi.k.Z("honeyScreen");
                    throw null;
                }
                arrayList.add(new zb.b(context2, honeyScreenManager2, honeyScreen2, g0Var, r11, homeView2.getPreferenceDataSource()));
                Context context3 = homeView2.getContext();
                gi.k.l(context3, "context");
                HoneyScreenManager honeyScreenManager3 = homeView2.getHoneyScreenManager();
                HoneyScreen honeyScreen3 = homeView2.f6907j;
                if (honeyScreen3 == null) {
                    gi.k.Z("honeyScreen");
                    throw null;
                }
                arrayList.add(new zb.c(context3, honeyScreenManager3, honeyScreen3, g0Var, r11, homeView2.getAccessibilityUtils()));
                Context context4 = homeView2.getContext();
                gi.k.l(context4, "context");
                HoneyScreenManager honeyScreenManager4 = homeView2.getHoneyScreenManager();
                HoneyScreen honeyScreen4 = homeView2.f6907j;
                if (honeyScreen4 == null) {
                    gi.k.Z("honeyScreen");
                    throw null;
                }
                arrayList.add(new zb.n(context4, honeyScreenManager4, honeyScreen4, homeView2.getAccessibilityUtils(), homeView2.getHoneySharedData(), homeView2.getPageReorder(), new r9.b(24, homeView2)));
                Context context5 = homeView2.getContext();
                gi.k.l(context5, "context");
                CoroutineScope viewScope = ViewExtensionKt.getViewScope(homeView2);
                CoroutineDispatcher defaultDispatcher = homeView2.getDefaultDispatcher();
                HoneySharedData honeySharedData = homeView2.getHoneySharedData();
                HoneyScreen honeyScreen5 = homeView2.f6907j;
                if (honeyScreen5 == null) {
                    gi.k.Z("honeyScreen");
                    throw null;
                }
                arrayList.add(new zb.l(context5, viewScope, defaultDispatcher, honeySharedData, honeyScreen5, homeView2.getHoneyScreenManager(), aVar3, homeView2.getPageOverlayMover(), g0Var, homeView2.getSPayHandler(), homeView2.getAccessibilityUtils(), r11, homeView2.navigationModeSource != null ? homeView2.getNavigationModeSource() : null, homeView2.navigationSizeSource != null ? homeView2.getNavigationSizeSource() : null));
                homeView2.f6908k = new GestureDetector(homeView2.getContext(), new e(homeView2, nVar2));
                Object systemService = homeView2.getContext().getSystemService("power");
                gi.k.k(systemService, "null cannot be cast to non-null type android.os.PowerManager");
                homeView2.f6909l = new PowerManagerWrapper((PowerManager) systemService);
                homeView2.f6910m = g0Var2;
                homeView2.setOnContextClickListener(new View.OnContextClickListener() { // from class: xb.d
                    @Override // android.view.View.OnContextClickListener
                    public final boolean onContextClick(View view) {
                        int i10 = HomeView.f6903s;
                        HomeView homeView3 = homeView2;
                        gi.k.m(homeView3, "this$0");
                        um.c cVar = g0Var2;
                        gi.k.m(cVar, "$isTapVacantCell");
                        HoneyScreen honeyScreen6 = homeView3.f6907j;
                        if (honeyScreen6 == null) {
                            gi.k.Z("honeyScreen");
                            throw null;
                        }
                        if (honeyScreen6.getCurrentChangeState() instanceof HomeScreen.StackedWidgetEdit) {
                            return true;
                        }
                        HoneyScreen honeyScreen7 = homeView3.f6907j;
                        if (honeyScreen7 == null) {
                            gi.k.Z("honeyScreen");
                            throw null;
                        }
                        if ((honeyScreen7.getCurrentChangeState() instanceof OpenFolderMode) || !((Boolean) cVar.invoke(new PointF(homeView3.getDownTouchRawPos().x, homeView3.getDownTouchRawPos().y))).booleanValue()) {
                            return true;
                        }
                        a contextPopupMenu = homeView3.getContextPopupMenu();
                        um.c showWidgetList = homeView3.getShowWidgetList();
                        contextPopupMenu.getClass();
                        gi.k.m(showWidgetList, "showWidgetList");
                        f2 f2Var = contextPopupMenu.f25291i;
                        if (f2Var != null) {
                            f2Var.a();
                        }
                        contextPopupMenu.f25293k = showWidgetList;
                        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(contextPopupMenu.f25289e, 2132018057);
                        contextPopupMenu.f25291i = new f2(contextThemeWrapper, homeView3, 0);
                        j.k kVar = new j.k(contextThemeWrapper);
                        f2 f2Var2 = contextPopupMenu.f25291i;
                        if (f2Var2 == null) {
                            gi.k.Z("contextPopupMenu");
                            throw null;
                        }
                        kVar.inflate(R.menu.home_context_menu, f2Var2.f1027a);
                        f2 f2Var3 = contextPopupMenu.f25291i;
                        if (f2Var3 == null) {
                            gi.k.Z("contextPopupMenu");
                            throw null;
                        }
                        f2Var3.f1030d = contextPopupMenu.f25294l;
                        MotionEvent motionEvent = contextPopupMenu.f25292j;
                        int x2 = motionEvent != null ? (int) motionEvent.getX() : 0;
                        MotionEvent motionEvent2 = contextPopupMenu.f25292j;
                        f2Var3.c(x2, motionEvent2 != null ? (int) motionEvent2.getY() : 0);
                        f2 f2Var4 = contextPopupMenu.f25291i;
                        if (f2Var4 != null) {
                            f2Var4.d();
                            return true;
                        }
                        gi.k.Z("contextPopupMenu");
                        throw null;
                    }
                });
                HomeView homeView3 = m0Var.f25368x;
                if (homeView3 != null) {
                    BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(homeView3), null, null, new h0(m0Var, homeView3, null), 3, null);
                    return;
                } else {
                    gi.k.Z("homeView");
                    throw null;
                }
            default:
                m0Var.getClass();
                m0Var.observeUiLifecycle(new UiLifecycleObserver() { // from class: com.honeyspace.ui.honeypots.homescreen.presentation.HomescreenPot$setUiLifecycleObserver$1
                    @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
                    public final void onDestroy(LifecycleOwner lifecycleOwner) {
                        Object objN;
                        k.m(lifecycleOwner, "owner");
                        m0 m0Var2 = m0Var;
                        HomeView homeView4 = m0Var2.f25368x;
                        if (homeView4 == null) {
                            k.Z("homeView");
                            throw null;
                        }
                        homeView4.f();
                        a aVar4 = m0Var2.B;
                        if (aVar4 != null) {
                            try {
                                if (!aVar4.f4122q) {
                                    aVar4.f4115j.a("detachedFromWindow");
                                    aVar4.c(null);
                                }
                                objN = n.f17980a;
                            } catch (Throwable th2) {
                                objN = uh.a.n(th2);
                            }
                            Throwable thA = h.a(objN);
                            if (thA != null) {
                                LogTagBuildersKt.errorInfo(aVar4, "Error while onDetachFromWindow : " + thA);
                            }
                        }
                        m0Var2.B = null;
                    }

                    @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
                    public final void onPause(LifecycleOwner lifecycleOwner) {
                        k.m(lifecycleOwner, "owner");
                        m0 m0Var2 = m0Var;
                        CoroutineScope honeyPotScope = m0Var2.getHoneyPotScope();
                        CoroutineDispatcher coroutineDispatcher = m0Var2.defaultDispatcher;
                        if (coroutineDispatcher != null) {
                            BuildersKt__Builders_commonKt.launch$default(honeyPotScope, coroutineDispatcher, null, new c0(m0Var2, null), 2, null);
                        } else {
                            k.Z("defaultDispatcher");
                            throw null;
                        }
                    }

                    @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
                    public final void onResume(LifecycleOwner lifecycleOwner) {
                        k.m(lifecycleOwner, "owner");
                        m0 m0Var2 = m0Var;
                        CoroutineScope honeyPotScope = m0Var2.getHoneyPotScope();
                        CoroutineDispatcher coroutineDispatcher = m0Var2.defaultDispatcher;
                        if (coroutineDispatcher != null) {
                            BuildersKt__Builders_commonKt.launch$default(honeyPotScope, coroutineDispatcher, null, new d0(m0Var2, null), 2, null);
                        } else {
                            k.Z("defaultDispatcher");
                            throw null;
                        }
                    }

                    @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
                    public final void onStart(LifecycleOwner lifecycleOwner) {
                        k.m(lifecycleOwner, "owner");
                        m0 m0Var2 = m0Var;
                        CoroutineScope honeyPotScope = m0Var2.getHoneyPotScope();
                        CoroutineDispatcher coroutineDispatcher = m0Var2.defaultDispatcher;
                        if (coroutineDispatcher != null) {
                            BuildersKt__Builders_commonKt.launch$default(honeyPotScope, coroutineDispatcher, null, new e0(m0Var2, null), 2, null);
                        } else {
                            k.Z("defaultDispatcher");
                            throw null;
                        }
                    }

                    @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
                    public final void onStop(LifecycleOwner lifecycleOwner) {
                        k.m(lifecycleOwner, "owner");
                        m0 m0Var2 = m0Var;
                        CoroutineScope honeyPotScope = m0Var2.getHoneyPotScope();
                        CoroutineDispatcher coroutineDispatcher = m0Var2.defaultDispatcher;
                        if (coroutineDispatcher != null) {
                            BuildersKt__Builders_commonKt.launch$default(honeyPotScope, coroutineDispatcher, null, new f0(m0Var2, null), 2, null);
                        } else {
                            k.Z("defaultDispatcher");
                            throw null;
                        }
                    }
                });
                return;
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f25371e) {
            case 0:
                invoke();
                return nVar;
            case 1:
                invoke();
                return nVar;
            case 2:
                invoke();
                return nVar;
            case 3:
                invoke();
                return nVar;
            default:
                return Boolean.valueOf(this.f25372h.F);
        }
    }
}
