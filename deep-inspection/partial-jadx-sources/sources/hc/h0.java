package hc;

import android.animation.AnimatorSet;
import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.PointF;
import android.net.Uri;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.launcher.ViewCompat;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.reflection.RunningTaskInfoExtensionKt;
import com.honeyspace.common.utils.SearcleData;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.ItemSearchable;
import com.honeyspace.sdk.OpenFolderMode;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.quickoption.DragListener;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.AppsButtonItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.FolderOption;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.LocatedAppBouncing;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.AllAppsIconSupplier;
import com.honeyspace.ui.common.iconview.AppShortcutBadge;
import com.honeyspace.ui.common.iconview.AppShortcutBadgeCreator;
import com.honeyspace.ui.common.iconview.IconSupplier;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import com.honeyspace.ui.common.taskbar.TaskbarConstants;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.common.touch.HomeKeyListener;
import com.honeyspace.ui.common.trace.TraceUtils;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchInfo;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatSharedViewModel;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class h0 implements LogTag, DragListener, jc.a {
    public ic.a A;
    public b B;
    public final mm.j C;
    public final mm.j D;
    public PointF E;
    public final d0 F;
    public final ic.w G;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneyPot f13300e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HotseatViewModel f13301h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final QuickOptionUtil f13302i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneySharedData f13303j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneySystemSource f13304k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ShortcutDataSource f13305l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HoneyScreenManager f13306m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final HoneyActionController f13307n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final LocatedAppBouncing f13308o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final HotseatCellLayout f13309p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final TaskbarTips f13310q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final CombinedDexInfo f13311r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final DeviceStatusSource f13312s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final VibratorUtil f13313t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final cc.f f13314u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final HotseatSharedViewModel f13315v;
    public final TaskbarUtil w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final String f13316x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final ArrayList f13317y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final HomeKeyListener f13318z;

    public h0(HoneyPot honeyPot, HotseatViewModel hotseatViewModel, QuickOptionUtil quickOptionUtil, HoneySharedData honeySharedData, HoneySystemSource honeySystemSource, ShortcutDataSource shortcutDataSource, HoneyScreenManager honeyScreenManager, HoneyActionController honeyActionController, LocatedAppBouncing locatedAppBouncing, HotseatCellLayout hotseatCellLayout, TaskbarTips taskbarTips, CombinedDexInfo combinedDexInfo, DeviceStatusSource deviceStatusSource, VibratorUtil vibratorUtil, cc.f fVar, HotseatSharedViewModel hotseatSharedViewModel, TaskbarUtil taskbarUtil) {
        gi.k.m(honeyPot, "parentHoney");
        gi.k.m(hotseatViewModel, "viewModel");
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(shortcutDataSource, "shortcutDataSource");
        gi.k.m(honeyScreenManager, "honeyScreenManager");
        gi.k.m(honeyActionController, "honeyActionController");
        gi.k.m(combinedDexInfo, "combinedDexInfo");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        gi.k.m(vibratorUtil, "vibratorUtil");
        gi.k.m(fVar, "taskUtil");
        gi.k.m(hotseatSharedViewModel, "sharedViewModel");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f13300e = honeyPot;
        this.f13301h = hotseatViewModel;
        this.f13302i = quickOptionUtil;
        this.f13303j = honeySharedData;
        this.f13304k = honeySystemSource;
        this.f13305l = shortcutDataSource;
        this.f13306m = honeyScreenManager;
        this.f13307n = honeyActionController;
        this.f13308o = locatedAppBouncing;
        this.f13309p = hotseatCellLayout;
        this.f13310q = taskbarTips;
        this.f13311r = combinedDexInfo;
        this.f13312s = deviceStatusSource;
        this.f13313t = vibratorUtil;
        this.f13314u = fVar;
        this.f13315v = hotseatSharedViewModel;
        this.w = taskbarUtil;
        this.f13316x = "HotseatAdapter";
        this.f13317y = new ArrayList();
        this.f13318z = new HomeKeyListener();
        this.C = gi.k.G(new p(this, 0));
        this.D = gi.k.G(new p(this, 1));
        this.F = new d0(this);
        hotseatViewModel.A0 = this;
        this.G = new ic.w(honeyPot.getContext().getResources().getDimensionPixelSize(R.dimen.app_widget_start_drag_threshold_docked_taskbar));
    }

    public static void t(h0 h0Var, ViewGroup viewGroup, int i6) {
        ViewGroup.LayoutParams layoutParams;
        ViewGroup.LayoutParams layoutParams2;
        h0Var.getClass();
        gi.k.m(viewGroup, "viewGroup");
        HotseatViewModel hotseatViewModel = h0Var.f13301h;
        if (i6 == 0) {
            if (!hotseatViewModel.X || (layoutParams2 = viewGroup.getLayoutParams()) == null) {
                return;
            }
            layoutParams2.width = 1;
            viewGroup.requestLayout();
            return;
        }
        if (((Number) hotseatViewModel.Z.getValue()).intValue() == 0 || (layoutParams = viewGroup.getLayoutParams()) == null) {
            return;
        }
        layoutParams.width = ((Number) hotseatViewModel.Z.getValue()).intValue() * i6;
        viewGroup.requestLayout();
    }

    public final void a(View view, final fc.i iVar) {
        if (!(iVar instanceof fc.f)) {
            view.setOnClickListener(new androidx.picker.widget.o(this, view, 5, iVar));
        }
        boolean zBooleanValue = this.f13311r.isDockedTaskbar().getValue().booleanValue();
        HomeKeyListener homeKeyListener = this.f13318z;
        if (zBooleanValue) {
            final int i6 = 0;
            view.setOnTouchListener(new View.OnTouchListener(this) { // from class: hc.l

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ h0 f13385h;

                {
                    this.f13385h = this;
                }

                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view2, MotionEvent motionEvent) {
                    int i10 = i6;
                    fc.i iVar2 = iVar;
                    h0 h0Var = this.f13385h;
                    switch (i10) {
                        case 0:
                            gi.k.m(h0Var, "this$0");
                            gi.k.m(iVar2, "$item");
                            int action = motionEvent.getAction();
                            ic.w wVar = h0Var.G;
                            if (action != 0) {
                                if (action == 1) {
                                    boolean z2 = wVar.f14296m;
                                    wVar.b();
                                    if (!z2) {
                                        return false;
                                    }
                                    QuickOptionUtil quickOptionUtil = h0Var.f13302i;
                                    gi.k.l(view2, "view");
                                    QuickOptionUtil.DefaultImpls.showForIcon$default(quickOptionUtil, iVar2, view2, h0Var.f13300e, null, false, false, 56, null);
                                } else {
                                    if (action != 2) {
                                        if (action != 3) {
                                            return false;
                                        }
                                        wVar.b();
                                        return false;
                                    }
                                    if (!wVar.a(motionEvent.getRawX(), motionEvent.getRawY())) {
                                        gi.k.k(view2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                                        if (!((IconView) view2).isOutOfArea(motionEvent.getX(), motionEvent.getY())) {
                                            return false;
                                        }
                                    }
                                    Job job = wVar.f14293j;
                                    if (!(job != null ? job.isActive() : false)) {
                                        return false;
                                    }
                                    gi.k.l(view2, "view");
                                    h0Var.m(view2, iVar2.b(), iVar2.c());
                                }
                            } else {
                                if (motionEvent.getButtonState() != 2) {
                                    gi.k.k(view2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                                    if (((IconView) view2).isOutOfArea(motionEvent.getX(), motionEvent.getY())) {
                                        return false;
                                    }
                                    wVar.c(view2, motionEvent);
                                    return false;
                                }
                                wVar.f14296m = true;
                            }
                            return true;
                        default:
                            gi.k.m(h0Var, "this$0");
                            gi.k.m(iVar2, "$item");
                            int action2 = motionEvent.getAction();
                            if (action2 != 0) {
                                if (action2 != 1 && action2 != 3) {
                                    return false;
                                }
                                h0Var.E = null;
                                return false;
                            }
                            if (motionEvent.getButtonState() == 2) {
                                gi.k.l(view2, "v");
                                h0Var.n(view2, iVar2.b(), iVar2, iVar2.c(), true);
                            }
                            h0Var.E = new PointF(motionEvent.getRawX(), motionEvent.getRawY());
                            gi.k.k(view2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                            return ((IconView) view2).isOutOfArea(motionEvent.getX(), motionEvent.getY());
                    }
                }
            });
            view.setOnLongClickListener(new View.OnLongClickListener(this) { // from class: hc.m

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ h0 f13395h;

                {
                    this.f13395h = this;
                }

                /* JADX WARN: Code duplicated, block: B:25:0x00bf  */
                /* JADX WARN: Code duplicated, block: B:27:0x00c6  */
                /* JADX WARN: Code duplicated, block: B:30:0x0116  */
                /* JADX WARN: Code duplicated, block: B:31:0x011d  */
                /* JADX WARN: Code duplicated, block: B:33:0x0123  */
                /* JADX WARN: Code duplicated, block: B:35:0x0127  */
                /* JADX WARN: Code duplicated, block: B:36:0x012a  */
                /* JADX WARN: Code duplicated, block: B:41:0x0135  */
                /* JADX WARN: Code duplicated, block: B:43:0x0138  */
                /* JADX WARN: Code duplicated, block: B:44:0x013e  */
                /* JADX WARN: Code duplicated, block: B:49:0x014f  */
                /* JADX WARN: Code duplicated, block: B:51:0x0152  */
                /* JADX WARN: Code duplicated, block: B:53:0x0156  */
                /* JADX WARN: Code duplicated, block: B:55:0x0160  */
                /* JADX WARN: Multi-variable type inference failed */
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view2) {
                    boolean z2;
                    HoneyPot honeyPot;
                    Honey parent;
                    boolean z3;
                    MultiSelectMode multiSelectMode;
                    ic.a aVar;
                    HoneyPot honeyPot2;
                    int i10 = i6;
                    fc.i iVar2 = iVar;
                    h0 h0Var = this.f13395h;
                    switch (i10) {
                        case 0:
                            gi.k.m(h0Var, "this$0");
                            gi.k.m(iVar2, "$item");
                            h0Var.h().loggingForLaunchingIconDeX(h0Var.f13300e.getContext(), "900", SALogging.Constants.Event.NEW_DEX_LONG_CLICK_ICON_IN_TASKBAR, iVar2.c(), SALogging.Constants.Detail.NEW_DEX_HOTSEAT_ITEM_POSITION, iVar2.b());
                            HotseatViewModel hotseatViewModel = h0Var.f13301h;
                            hotseatViewModel.v();
                            gi.k.l(view2, "view");
                            hotseatViewModel.w(view2);
                            h0Var.n(view2, iVar2.b(), iVar2, iVar2.c(), false);
                            h0Var.G.d(new p8.t(h0Var, view2, 9, iVar2));
                            return true;
                        default:
                            gi.k.m(h0Var, "this$0");
                            gi.k.m(iVar2, "$item");
                            if (h0Var.f13309p.getDragging()) {
                                LogTagBuildersKt.info(h0Var, "Now dragging.");
                            } else {
                                HotseatViewModel hotseatViewModel2 = h0Var.f13301h;
                                if (hotseatViewModel2.f6999n0 instanceof OpenFolderMode) {
                                    LogTagBuildersKt.info(h0Var, "skip long click item in open folder mode");
                                    return true;
                                }
                                if (hotseatViewModel2.X) {
                                    PointF pointF = h0Var.E;
                                    if (pointF != null && h0Var.w.getSearcleAvailable().getValue().booleanValue() && SearcleData.Companion.getRegion().getValue().contains(pointF.x, pointF.y)) {
                                        LogTagBuildersKt.info(h0Var, "skip to start circle to search");
                                    } else {
                                        z2 = hotseatViewModel2.X;
                                        honeyPot = h0Var.f13300e;
                                        if (z2) {
                                            LogTagBuildersKt.info(h0Var, "hotseatdnd - long click isTaskbarChild = true");
                                            gi.k.l(view2, "view");
                                            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view2), null, null, new v(h0Var, null), 3, null);
                                            Context context = view2.getContext();
                                            gi.k.l(context, "view.context");
                                            context.getContentResolver().call(Uri.parse(TaskbarConstants.EDGE_PROVIDER_URI), TaskbarConstants.CLOSE_EDGE_PANEL, (String) null, new Bundle());
                                            h0Var.h().loggingForLongPressTaskbarIcon(honeyPot.getContext(), "900", iVar2.b(), SALogging.Constants.Detail.LOCATION_HOTSEAT);
                                        }
                                        if (QuickOptionUtil.Companion.isShowQuickOption()) {
                                            LogTagBuildersKt.info(h0Var, "hotseatdnd - isShowQuickOption()");
                                            return true;
                                        }
                                        parent = honeyPot.getParent();
                                        if (parent == null) {
                                            z3 = false;
                                        } else {
                                            if (parent instanceof HoneyPot) {
                                                honeyPot2 = (HoneyPot) parent;
                                            } else {
                                                honeyPot2 = null;
                                            }
                                            if (honeyPot2 == null) {
                                                z3 = false;
                                            } else {
                                                z3 = false;
                                            }
                                        }
                                        if (z3) {
                                            LogTagBuildersKt.info(h0Var, "hotseatdnd - workspace sibling is scrolling");
                                        } else {
                                            multiSelectMode = (MultiSelectMode) hotseatViewModel2.Q.getValue();
                                            if (multiSelectMode == null && multiSelectMode.getVisibility()) {
                                                LogTagBuildersKt.info(h0Var, "hotseatdnd - else start QuickOption");
                                                gi.k.l(view2, "view");
                                                hotseatViewModel2.w(view2);
                                                return h0Var.n(view2, iVar2.b(), iVar2, iVar2.c(), true);
                                            }
                                            aVar = h0Var.A;
                                            if (aVar != null) {
                                                gi.k.l(view2, "view");
                                                return aVar.b(view2, 0, null);
                                            }
                                        }
                                    }
                                } else {
                                    z2 = hotseatViewModel2.X;
                                    honeyPot = h0Var.f13300e;
                                    if (z2) {
                                        LogTagBuildersKt.info(h0Var, "hotseatdnd - long click isTaskbarChild = true");
                                        gi.k.l(view2, "view");
                                        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view2), null, null, new v(h0Var, null), 3, null);
                                        Context context2 = view2.getContext();
                                        gi.k.l(context2, "view.context");
                                        context2.getContentResolver().call(Uri.parse(TaskbarConstants.EDGE_PROVIDER_URI), TaskbarConstants.CLOSE_EDGE_PANEL, (String) null, new Bundle());
                                        h0Var.h().loggingForLongPressTaskbarIcon(honeyPot.getContext(), "900", iVar2.b(), SALogging.Constants.Detail.LOCATION_HOTSEAT);
                                    }
                                    if (QuickOptionUtil.Companion.isShowQuickOption()) {
                                        LogTagBuildersKt.info(h0Var, "hotseatdnd - isShowQuickOption()");
                                        return true;
                                    }
                                    parent = honeyPot.getParent();
                                    if (parent == null) {
                                        z3 = false;
                                    } else {
                                        if (parent instanceof HoneyPot) {
                                            honeyPot2 = (HoneyPot) parent;
                                        } else {
                                            honeyPot2 = null;
                                        }
                                        if (honeyPot2 == null && honeyPot2.isChildPotScrolling()) {
                                            z3 = true;
                                        } else {
                                            z3 = false;
                                        }
                                    }
                                    if (z3) {
                                        LogTagBuildersKt.info(h0Var, "hotseatdnd - workspace sibling is scrolling");
                                    } else {
                                        multiSelectMode = (MultiSelectMode) hotseatViewModel2.Q.getValue();
                                        if (multiSelectMode == null && multiSelectMode.getVisibility()) {
                                            LogTagBuildersKt.info(h0Var, "hotseatdnd - else start QuickOption");
                                            gi.k.l(view2, "view");
                                            hotseatViewModel2.w(view2);
                                            return h0Var.n(view2, iVar2.b(), iVar2, iVar2.c(), true);
                                        }
                                        aVar = h0Var.A;
                                        if (aVar != null) {
                                            gi.k.l(view2, "view");
                                            return aVar.b(view2, 0, null);
                                        }
                                    }
                                }
                            }
                            return false;
                    }
                }
            });
            view.setOnKeyListener(homeKeyListener);
        } else {
            final int i10 = 1;
            view.setOnTouchListener(new View.OnTouchListener(this) { // from class: hc.l

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ h0 f13385h;

                {
                    this.f13385h = this;
                }

                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view2, MotionEvent motionEvent) {
                    int i11 = i10;
                    fc.i iVar2 = iVar;
                    h0 h0Var = this.f13385h;
                    switch (i11) {
                        case 0:
                            gi.k.m(h0Var, "this$0");
                            gi.k.m(iVar2, "$item");
                            int action = motionEvent.getAction();
                            ic.w wVar = h0Var.G;
                            if (action != 0) {
                                if (action == 1) {
                                    boolean z2 = wVar.f14296m;
                                    wVar.b();
                                    if (!z2) {
                                        return false;
                                    }
                                    QuickOptionUtil quickOptionUtil = h0Var.f13302i;
                                    gi.k.l(view2, "view");
                                    QuickOptionUtil.DefaultImpls.showForIcon$default(quickOptionUtil, iVar2, view2, h0Var.f13300e, null, false, false, 56, null);
                                } else {
                                    if (action != 2) {
                                        if (action != 3) {
                                            return false;
                                        }
                                        wVar.b();
                                        return false;
                                    }
                                    if (!wVar.a(motionEvent.getRawX(), motionEvent.getRawY())) {
                                        gi.k.k(view2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                                        if (!((IconView) view2).isOutOfArea(motionEvent.getX(), motionEvent.getY())) {
                                            return false;
                                        }
                                    }
                                    Job job = wVar.f14293j;
                                    if (!(job != null ? job.isActive() : false)) {
                                        return false;
                                    }
                                    gi.k.l(view2, "view");
                                    h0Var.m(view2, iVar2.b(), iVar2.c());
                                }
                            } else {
                                if (motionEvent.getButtonState() != 2) {
                                    gi.k.k(view2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                                    if (((IconView) view2).isOutOfArea(motionEvent.getX(), motionEvent.getY())) {
                                        return false;
                                    }
                                    wVar.c(view2, motionEvent);
                                    return false;
                                }
                                wVar.f14296m = true;
                            }
                            return true;
                        default:
                            gi.k.m(h0Var, "this$0");
                            gi.k.m(iVar2, "$item");
                            int action2 = motionEvent.getAction();
                            if (action2 != 0) {
                                if (action2 != 1 && action2 != 3) {
                                    return false;
                                }
                                h0Var.E = null;
                                return false;
                            }
                            if (motionEvent.getButtonState() == 2) {
                                gi.k.l(view2, "v");
                                h0Var.n(view2, iVar2.b(), iVar2, iVar2.c(), true);
                            }
                            h0Var.E = new PointF(motionEvent.getRawX(), motionEvent.getRawY());
                            gi.k.k(view2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                            return ((IconView) view2).isOutOfArea(motionEvent.getX(), motionEvent.getY());
                    }
                }
            });
            view.setOnLongClickListener(new View.OnLongClickListener(this) { // from class: hc.m

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ h0 f13395h;

                {
                    this.f13395h = this;
                }

                /* JADX WARN: Code duplicated, block: B:25:0x00bf  */
                /* JADX WARN: Code duplicated, block: B:27:0x00c6  */
                /* JADX WARN: Code duplicated, block: B:30:0x0116  */
                /* JADX WARN: Code duplicated, block: B:31:0x011d  */
                /* JADX WARN: Code duplicated, block: B:33:0x0123  */
                /* JADX WARN: Code duplicated, block: B:35:0x0127  */
                /* JADX WARN: Code duplicated, block: B:36:0x012a  */
                /* JADX WARN: Code duplicated, block: B:41:0x0135  */
                /* JADX WARN: Code duplicated, block: B:43:0x0138  */
                /* JADX WARN: Code duplicated, block: B:44:0x013e  */
                /* JADX WARN: Code duplicated, block: B:49:0x014f  */
                /* JADX WARN: Code duplicated, block: B:51:0x0152  */
                /* JADX WARN: Code duplicated, block: B:53:0x0156  */
                /* JADX WARN: Code duplicated, block: B:55:0x0160  */
                /* JADX WARN: Multi-variable type inference failed */
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view2) {
                    boolean z2;
                    HoneyPot honeyPot;
                    Honey parent;
                    boolean z3;
                    MultiSelectMode multiSelectMode;
                    ic.a aVar;
                    HoneyPot honeyPot2;
                    int i11 = i10;
                    fc.i iVar2 = iVar;
                    h0 h0Var = this.f13395h;
                    switch (i11) {
                        case 0:
                            gi.k.m(h0Var, "this$0");
                            gi.k.m(iVar2, "$item");
                            h0Var.h().loggingForLaunchingIconDeX(h0Var.f13300e.getContext(), "900", SALogging.Constants.Event.NEW_DEX_LONG_CLICK_ICON_IN_TASKBAR, iVar2.c(), SALogging.Constants.Detail.NEW_DEX_HOTSEAT_ITEM_POSITION, iVar2.b());
                            HotseatViewModel hotseatViewModel = h0Var.f13301h;
                            hotseatViewModel.v();
                            gi.k.l(view2, "view");
                            hotseatViewModel.w(view2);
                            h0Var.n(view2, iVar2.b(), iVar2, iVar2.c(), false);
                            h0Var.G.d(new p8.t(h0Var, view2, 9, iVar2));
                            return true;
                        default:
                            gi.k.m(h0Var, "this$0");
                            gi.k.m(iVar2, "$item");
                            if (h0Var.f13309p.getDragging()) {
                                LogTagBuildersKt.info(h0Var, "Now dragging.");
                            } else {
                                HotseatViewModel hotseatViewModel2 = h0Var.f13301h;
                                if (hotseatViewModel2.f6999n0 instanceof OpenFolderMode) {
                                    LogTagBuildersKt.info(h0Var, "skip long click item in open folder mode");
                                    return true;
                                }
                                if (hotseatViewModel2.X) {
                                    PointF pointF = h0Var.E;
                                    if (pointF != null && h0Var.w.getSearcleAvailable().getValue().booleanValue() && SearcleData.Companion.getRegion().getValue().contains(pointF.x, pointF.y)) {
                                        LogTagBuildersKt.info(h0Var, "skip to start circle to search");
                                    } else {
                                        z2 = hotseatViewModel2.X;
                                        honeyPot = h0Var.f13300e;
                                        if (z2) {
                                            LogTagBuildersKt.info(h0Var, "hotseatdnd - long click isTaskbarChild = true");
                                            gi.k.l(view2, "view");
                                            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view2), null, null, new v(h0Var, null), 3, null);
                                            Context context2 = view2.getContext();
                                            gi.k.l(context2, "view.context");
                                            context2.getContentResolver().call(Uri.parse(TaskbarConstants.EDGE_PROVIDER_URI), TaskbarConstants.CLOSE_EDGE_PANEL, (String) null, new Bundle());
                                            h0Var.h().loggingForLongPressTaskbarIcon(honeyPot.getContext(), "900", iVar2.b(), SALogging.Constants.Detail.LOCATION_HOTSEAT);
                                        }
                                        if (QuickOptionUtil.Companion.isShowQuickOption()) {
                                            LogTagBuildersKt.info(h0Var, "hotseatdnd - isShowQuickOption()");
                                            return true;
                                        }
                                        parent = honeyPot.getParent();
                                        if (parent == null) {
                                            z3 = false;
                                        } else {
                                            if (parent instanceof HoneyPot) {
                                                honeyPot2 = (HoneyPot) parent;
                                            } else {
                                                honeyPot2 = null;
                                            }
                                            if (honeyPot2 == null) {
                                                z3 = false;
                                            } else {
                                                z3 = false;
                                            }
                                        }
                                        if (z3) {
                                            LogTagBuildersKt.info(h0Var, "hotseatdnd - workspace sibling is scrolling");
                                        } else {
                                            multiSelectMode = (MultiSelectMode) hotseatViewModel2.Q.getValue();
                                            if (multiSelectMode == null && multiSelectMode.getVisibility()) {
                                                LogTagBuildersKt.info(h0Var, "hotseatdnd - else start QuickOption");
                                                gi.k.l(view2, "view");
                                                hotseatViewModel2.w(view2);
                                                return h0Var.n(view2, iVar2.b(), iVar2, iVar2.c(), true);
                                            }
                                            aVar = h0Var.A;
                                            if (aVar != null) {
                                                gi.k.l(view2, "view");
                                                return aVar.b(view2, 0, null);
                                            }
                                        }
                                    }
                                } else {
                                    z2 = hotseatViewModel2.X;
                                    honeyPot = h0Var.f13300e;
                                    if (z2) {
                                        LogTagBuildersKt.info(h0Var, "hotseatdnd - long click isTaskbarChild = true");
                                        gi.k.l(view2, "view");
                                        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view2), null, null, new v(h0Var, null), 3, null);
                                        Context context3 = view2.getContext();
                                        gi.k.l(context3, "view.context");
                                        context3.getContentResolver().call(Uri.parse(TaskbarConstants.EDGE_PROVIDER_URI), TaskbarConstants.CLOSE_EDGE_PANEL, (String) null, new Bundle());
                                        h0Var.h().loggingForLongPressTaskbarIcon(honeyPot.getContext(), "900", iVar2.b(), SALogging.Constants.Detail.LOCATION_HOTSEAT);
                                    }
                                    if (QuickOptionUtil.Companion.isShowQuickOption()) {
                                        LogTagBuildersKt.info(h0Var, "hotseatdnd - isShowQuickOption()");
                                        return true;
                                    }
                                    parent = honeyPot.getParent();
                                    if (parent == null) {
                                        z3 = false;
                                    } else {
                                        if (parent instanceof HoneyPot) {
                                            honeyPot2 = (HoneyPot) parent;
                                        } else {
                                            honeyPot2 = null;
                                        }
                                        if (honeyPot2 == null && honeyPot2.isChildPotScrolling()) {
                                            z3 = true;
                                        } else {
                                            z3 = false;
                                        }
                                    }
                                    if (z3) {
                                        LogTagBuildersKt.info(h0Var, "hotseatdnd - workspace sibling is scrolling");
                                    } else {
                                        multiSelectMode = (MultiSelectMode) hotseatViewModel2.Q.getValue();
                                        if (multiSelectMode == null && multiSelectMode.getVisibility()) {
                                            LogTagBuildersKt.info(h0Var, "hotseatdnd - else start QuickOption");
                                            gi.k.l(view2, "view");
                                            hotseatViewModel2.w(view2);
                                            return h0Var.n(view2, iVar2.b(), iVar2, iVar2.c(), true);
                                        }
                                        aVar = h0Var.A;
                                        if (aVar != null) {
                                            gi.k.l(view2, "view");
                                            return aVar.b(view2, 0, null);
                                        }
                                    }
                                }
                            }
                            return false;
                    }
                }
            });
            view.setOnKeyListener(homeKeyListener);
        }
        view.setOnHoverListener(this.B);
    }

    @Override // jc.a
    public final void b(fc.f fVar, fc.i iVar) {
        View viewM;
        int cellX = fVar.f10982k;
        HotseatCellLayout hotseatCellLayout = this.f13309p;
        if (iVar != null && (viewM = hotseatCellLayout.m(iVar)) != null) {
            ViewGroup.LayoutParams layoutParams = viewM.getLayoutParams();
            CellLayout.LayoutParams layoutParams2 = layoutParams instanceof CellLayout.LayoutParams ? (CellLayout.LayoutParams) layoutParams : null;
            if (layoutParams2 != null) {
                LogTagBuildersKt.info(this, "TargetPosition changed " + cellX + ", " + iVar);
                cellX = layoutParams2.getCellX();
            }
        }
        hotseatCellLayout.getOccupied().markCells(cellX, 0, 1, 1, false);
        View viewC = c(fVar);
        if (viewC != null) {
            LogTagBuildersKt.info(this, "onFolderItemAdded: " + fVar);
            CellLayout.addItem$default(this.f13309p, viewC, cellX, 0, 0, 0, 24, null);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v2, types: [android.content.ComponentName] */
    /* JADX WARN: Type inference failed for: r2v8 */
    /* JADX WARN: Type inference failed for: r3v19 */
    /* JADX WARN: Type inference failed for: r3v20, types: [com.honeyspace.ui.common.iconview.IconView] */
    /* JADX WARN: Type inference failed for: r3v27 */
    /* JADX WARN: Type inference failed for: r3v28, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v33, types: [com.honeyspace.ui.common.iconview.IconView] */
    /* JADX WARN: Type inference failed for: r3v43 */
    /* JADX WARN: Type inference failed for: r3v44 */
    /* JADX WARN: Type inference failed for: r3v45 */
    /* JADX WARN: Type inference failed for: r9v23 */
    /* JADX WARN: Type inference failed for: r9v24, types: [com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable] */
    /* JADX WARN: Type inference failed for: r9v25 */
    public final View c(fc.i iVar) {
        View view;
        IconStyle iconStyle;
        View view2;
        View view3;
        View viewJ;
        ?? r10;
        boolean z2 = iVar instanceof fc.c;
        HoneyPot honeyPot = this.f13300e;
        CombinedDexInfo combinedDexInfo = this.f13311r;
        HotseatViewModel hotseatViewModel = this.f13301h;
        if (z2) {
            IconItem iconItemB = iVar.b();
            gi.k.k(iconItemB, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            AppItem appItem = (AppItem) iconItemB;
            appItem.setMultiSelectMode(hotseatViewModel.Q);
            Object[] objArr = new Object[2];
            objArr[0] = ItemType.APP.getValue();
            fc.m mVar = (fc.m) hotseatViewModel.K().getValue();
            appItem.setStyle(new MutableLiveData<>(mVar != null ? mVar.f11011i : null));
            objArr[1] = appItem;
            Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this.f13300e, null, HoneyType.APPICON.getType(), appItem.getId(), uh.a.Q(objArr), 1, null);
            if (honeyCreateHoney$default == null) {
                LogTagBuildersKt.info(this, "HoneyIcon is null...");
                viewJ = null;
            } else {
                viewJ = honeyCreateHoney$default.getView();
                if (iVar.f10989i) {
                    ActivityManager.RunningTaskInfo[] runningTasks = ActivityManagerWrapper.getInstance().getRunningTasks(Integer.MAX_VALUE, false, -1);
                    if (iVar.b() instanceof AppItem) {
                        IconItem iconItemB2 = iVar.b();
                        gi.k.k(iconItemB2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                        ((AppItem) iconItemB2).setRunningTaskId(-1);
                        IconItem iconItemB3 = iVar.b();
                        gi.k.k(iconItemB3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                        ((AppItem) iconItemB3).getRunningTaskIdList().clear();
                        IconItem iconItemB4 = iVar.b();
                        gi.k.k(iconItemB4, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                        IconItem iconItemB5 = iVar.b();
                        gi.k.k(iconItemB5, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                        ((AppItem) iconItemB4).setMultiInstance(this.f13314u.c(((AppItem) iconItemB5).getComponent().getComponentName()));
                        gi.k.l(runningTasks, "tasks");
                        for (ActivityManager.RunningTaskInfo runningTaskInfo : runningTasks) {
                            IconItem iconItemB6 = iVar.b();
                            gi.k.k(iconItemB6, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                            String packageName = ((AppItem) iconItemB6).getComponent().getPackageName();
                            ComponentName component = runningTaskInfo.baseIntent.getComponent();
                            if (gi.k.d(packageName, component != null ? component.getPackageName() : null)) {
                                IconItem iconItemB7 = iVar.b();
                                gi.k.k(iconItemB7, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                                if (((AppItem) iconItemB7).getComponent().getUserId() == RunningTaskInfoExtensionKt.getUserId(runningTaskInfo)) {
                                    IconItem iconItemB8 = iVar.b();
                                    gi.k.k(iconItemB8, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                                    ((AppItem) iconItemB8).setRunningTaskId(runningTaskInfo.taskId);
                                    IconItem iconItemB9 = iVar.b();
                                    gi.k.k(iconItemB9, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                                    ((AppItem) iconItemB9).addTaskId(runningTaskInfo.taskId);
                                }
                            }
                        }
                    }
                    gi.k.k(viewJ, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                    IconView iconView = (IconView) viewJ;
                    IconItem iconItemB10 = iVar.b();
                    gi.k.k(iconItemB10, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                    iconView.updateRunningCueVisibility(((AppItem) iconItemB10).getRunningTaskIdList().size() > 0);
                }
                LiveIconSupplier.Companion.attach(appItem, viewJ);
                gi.k.k(viewJ, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                ((IconView) viewJ).setDockedTaskbarChild(combinedDexInfo.isDockedTaskbar().getValue().booleanValue());
            }
            view2 = viewJ;
            iconStyle = null;
        } else if (iVar instanceof fc.f) {
            IconItem iconItemB11 = iVar.b();
            gi.k.k(iconItemB11, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
            FolderItem folderItem = (FolderItem) iconItemB11;
            folderItem.setMultiSelectMode(hotseatViewModel.Q);
            Object[] objArr2 = new Object[2];
            objArr2[0] = ItemType.FOLDER.getValue();
            fc.m mVar2 = (fc.m) hotseatViewModel.K().getValue();
            folderItem.setStyle(new MutableLiveData<>(mVar2 != null ? mVar2.f11011i : null));
            LogTagBuildersKt.info(this, "folder style : " + folderItem.getStyle().getValue());
            HomeScreen.Normal normal = HomeScreen.Normal.INSTANCE;
            r rVar = new r(this, folderItem);
            int i6 = hotseatViewModel.X ? 5 : 2;
            HotseatSharedViewModel hotseatSharedViewModel = this.f13315v;
            objArr2[1] = new FolderOption(folderItem, normal, rVar, i6, hotseatSharedViewModel.f6976i == DisplayType.MAIN ? hotseatSharedViewModel.f6978k : hotseatSharedViewModel.f6977j, false, hotseatViewModel.f7003p0, 32, null);
            Honey honeyCreateHoney$default2 = HoneyPot.createHoney$default(this.f13300e, null, HoneyType.FOLDER.getType(), folderItem.getId(), uh.a.Q(objArr2), 1, null);
            if (honeyCreateHoney$default2 == null) {
                LogTagBuildersKt.info(this, "HoneyIcon is null...");
                viewJ = null;
                view2 = viewJ;
                iconStyle = null;
            } else {
                view3 = honeyCreateHoney$default2.getView();
                viewJ = view3;
                view2 = viewJ;
                iconStyle = null;
            }
        } else if ((iVar instanceof fc.h) || (iVar instanceof fc.e)) {
            viewJ = j(iVar);
            view2 = viewJ;
            iconStyle = null;
        } else if (iVar instanceof fc.d) {
            IconItem iconItemB12 = iVar.b();
            gi.k.k(iconItemB12, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppsButtonItem");
            AppsButtonItem appsButtonItem = (AppsButtonItem) iconItemB12;
            Object[] objArr3 = new Object[2];
            objArr3[0] = ItemType.SHORTCUT.getValue();
            fc.m mVar3 = (fc.m) hotseatViewModel.K().getValue();
            appsButtonItem.setStyle(new MutableLiveData<>(mVar3 != null ? mVar3.f11011i : null));
            appsButtonItem.getSupplier().setValue(new AllAppsIconSupplier(honeyPot.getContext()));
            objArr3[1] = appsButtonItem;
            Honey honeyCreateHoney$default3 = HoneyPot.createHoney$default(this.f13300e, null, HoneyType.APPICON.getType(), 0, uh.a.Q(objArr3), 5, null);
            if (honeyCreateHoney$default3 == null) {
                LogTagBuildersKt.info(this, "HoneyIcon is null...");
                viewJ = null;
                view2 = viewJ;
                iconStyle = null;
            } else {
                view3 = honeyCreateHoney$default3.getView();
                LogTagBuildersKt.info(this, "apps Button created");
                viewJ = view3;
                view2 = viewJ;
                iconStyle = null;
            }
        } else {
            if (!(iVar instanceof fc.g)) {
                throw new androidx.fragment.app.y();
            }
            IconItem iconItemB13 = iVar.b();
            gi.k.k(iconItemB13, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem");
            PairAppsItem pairAppsItem = (PairAppsItem) iconItemB13;
            pairAppsItem.setMultiSelectMode(hotseatViewModel.Q);
            Object[] objArr4 = new Object[2];
            objArr4[0] = ItemType.PAIR_APPS.getValue();
            fc.m mVar4 = (fc.m) hotseatViewModel.K().getValue();
            pairAppsItem.setStyle(new MutableLiveData<>(mVar4 != null ? mVar4.f11011i : null));
            objArr4[1] = pairAppsItem;
            Honey honeyCreateHoney$default4 = HoneyPot.createHoney$default(this.f13300e, null, HoneyType.APPICON.getType(), pairAppsItem.getId(), uh.a.Q(objArr4), 1, null);
            if (honeyCreateHoney$default4 == null) {
                LogTagBuildersKt.info(this, "HoneyIcon is null...");
                view = null;
                iconStyle = null;
            } else {
                view = honeyCreateHoney$default4.getView();
                iconStyle = null;
                BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view), null, null, new t(this, pairAppsItem, view, null), 3, null);
            }
            view2 = view;
        }
        if (view2 == null) {
            return iconStyle;
        }
        boolean z3 = view2 instanceof IconView;
        if (z3) {
            ((IconView) view2).setTaskbarIcon(hotseatViewModel.X);
        }
        view2.setTag(iVar);
        a(view2, iVar);
        IconView iconView2 = z3 ? (IconView) view2 : iconStyle;
        IconStyle iconStyle2 = iconView2 != null ? iconView2.getIconStyle() : iconStyle;
        if (iconStyle2 != null) {
            iconStyle2.setAdjustIconSize(false);
        }
        ?? r11 = z3 ? (IconView) view2 : iconStyle;
        if (r11 != null) {
            r11.setDockedTaskbarChild(combinedDexInfo.isDockedTaskbar().getValue().booleanValue());
        }
        ?? r12 = view2 instanceof UniversalSwitchOperable ? (UniversalSwitchOperable) view2 : iconStyle;
        if (r12 != null) {
            boolean zIsHomeOnlySpace = honeyPot.getHoneySpaceInfo().isHomeOnlySpace();
            if (iVar instanceof fc.f) {
                r10 = UniversalSwitchEvent.TYPE_HOME_FOLDER;
            } else if (iVar instanceof fc.d) {
                r10 = iconStyle;
            } else {
                r10 = zIsHomeOnlySpace ? UniversalSwitchEvent.TYPE_SHORTCUT_HOME_ONLY : "Shortcut";
            }
            r12.setUniversalSwitchInfo(new UniversalSwitchInfo(iVar, z2 ? ((fc.c) iVar).f10975j.getComponent().getComponentName() : iconStyle, r10, s.f13472e, this.F, this.f13300e));
        }
        return view2;
    }

    @Override // jc.a
    public final void d(fc.i iVar, AppItem appItem) {
        Honey honeyE;
        gi.k.m(iVar, ParserConstants.TAG_ITEM);
        LogTagBuildersKt.info(this, "notifyLocateApp() item: " + iVar + ", itemInFolder: " + appItem);
        if (!(iVar instanceof fc.c)) {
            if (!(iVar instanceof fc.f) || (honeyE = e(iVar)) == null) {
                return;
            }
            ((ItemSearchable) honeyE).locateApp(appItem);
            return;
        }
        Honey honeyE2 = e(iVar);
        if (honeyE2 != null) {
            ItemSearchable itemSearchable = (ItemSearchable) honeyE2;
            itemSearchable.locateApp(appItem);
            this.f13308o.setLocatedApp(itemSearchable);
        }
    }

    public final Honey e(fc.i iVar) {
        Object next;
        Iterator<T> it = this.f13300e.getHoneys().iterator();
        while (it.hasNext()) {
            next = it.next();
            HoneyData data = ((Honey) next).getData();
            boolean z2 = false;
            if (data != null && data.getId() == iVar.b().getId()) {
                z2 = true;
            }
            if (z2) {
                return (Honey) next;
            }
        }
        next = null;
        return (Honey) next;
    }

    @Override // jc.a
    public final void f(ArrayList arrayList, jc.c cVar) {
        AnimatorSet animatorSet = new AnimatorSet();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            IconView iconViewG = g((BaseItem) it.next());
            AnimatorSet removeAnimation$default = null;
            if (iconViewG != null) {
                removeAnimation$default = IconView.getRemoveAnimation$default(iconViewG, null, 1, null);
            }
            animatorSet.play(removeAnimation$default);
        }
        animatorSet.addListener(new m6.s(8, cVar));
        animatorSet.start();
    }

    public final IconView g(BaseItem baseItem) {
        HotseatCellLayout hotseatCellLayout = this.f13309p;
        int childCount = hotseatCellLayout.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = hotseatCellLayout.getChildAt(i6);
            gi.k.l(childAt, "getChildAt(index)");
            if (childAt instanceof IconView) {
                IconView iconView = (IconView) childAt;
                if (iconView.getItemId() == baseItem.getId()) {
                    return iconView;
                }
            }
        }
        return null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13316x;
    }

    public final SALogging h() {
        return (SALogging) this.D.getValue();
    }

    @Override // jc.a
    public final String i() {
        return this.f13300e.getHoneys().toString();
    }

    public final View j(fc.i iVar) {
        IconItem iconItemB = iVar.b();
        gi.k.k(iconItemB, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.ShortcutItem");
        ShortcutItem shortcutItem = (ShortcutItem) iconItemB;
        HotseatViewModel hotseatViewModel = this.f13301h;
        shortcutItem.setMultiSelectMode(hotseatViewModel.Q);
        Object[] objArr = new Object[2];
        objArr[0] = ItemType.SHORTCUT.getValue();
        fc.m mVar = (fc.m) hotseatViewModel.K().getValue();
        shortcutItem.setStyle(new MutableLiveData<>(mVar != null ? mVar.f11011i : null));
        objArr[1] = shortcutItem;
        Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this.f13300e, null, HoneyType.APPICON.getType(), shortcutItem.getId(), uh.a.Q(objArr), 1, null);
        if (honeyCreateHoney$default == null) {
            LogTagBuildersKt.info(this, "HoneyIcon is null...");
            return null;
        }
        View view = honeyCreateHoney$default.getView();
        if (shortcutItem.isDeepShortcut()) {
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view), null, null, new u(this, shortcutItem, view, iVar, null), 3, null);
        }
        return view;
    }

    public final void k(ArrayList arrayList, boolean z2) {
        gi.k.m(arrayList, "newItems");
        TraceUtils.INSTANCE.setTag("hotseat setItems", new androidx.compose.ui.platform.j(this, arrayList, z2));
    }

    @Override // jc.a
    public final void l(fc.i iVar, um.a aVar) {
        Object obj;
        HoneyData honeyData;
        Iterator<T> it = this.f13300e.getHoneys().iterator();
        while (true) {
            obj = null;
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            Honey honey = (Honey) next;
            HoneyPot honeyPot = honey instanceof HoneyPot ? (HoneyPot) honey : null;
            if ((honeyPot == null || (honeyData = honeyPot.getHoneyData()) == null || honeyData.getId() != iVar.b().getId()) ? false : true) {
                obj = next;
                break;
            }
        }
        Honey honey2 = (Honey) obj;
        if (honey2 != null) {
            honey2.onDataChanged(aVar);
        }
    }

    public final void m(View view, IconItem iconItem, int i6) {
        HotseatViewModel hotseatViewModel = this.f13301h;
        hotseatViewModel.v();
        hotseatViewModel.w(view);
        this.f13302i.close();
        HoneyScreenManager honeyScreenManager = this.f13306m;
        if (honeyScreenManager.isOpenFolderMode() && (iconItem instanceof FolderItem)) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f13306m, honeyScreenManager.getCurrentHoneyScreen() == HoneyScreen.Name.HOME ? HomeScreen.Normal.INSTANCE : AppScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
        }
        ic.w wVar = this.G;
        wVar.b();
        startDrag(iconItem, view, i6, new PointF(wVar.f14291h, wVar.f14292i));
    }

    public final boolean n(View view, IconItem iconItem, fc.i iVar, int i6, boolean z2) {
        if (this.f13311r.isDockedTaskbar().getValue().booleanValue()) {
            HoneyScreenManager honeyScreenManager = this.f13306m;
            if (honeyScreenManager.isAddWidgetState()) {
                honeyScreenManager.gotoScreen(honeyScreenManager.getCurrentHoneyScreen() == HoneyScreen.Name.HOME ? HomeScreen.Normal.INSTANCE : AppScreen.Normal.INSTANCE);
            }
            SALogging.insertEventLogDeX$default(h(), this.f13300e.getContext(), "900", SALogging.Constants.Event.NEW_DEX_VIEW_QUICK_OPTION_TASKBAR, 0L, null, null, 56, null);
        }
        if (view instanceof IconView) {
            if (!z2) {
                QuickOptionUtil.DefaultImpls.showForIcon$default(this.f13302i, iVar, view, this.f13300e, null, false, false, 56, null);
            } else if (this.f13301h.X) {
                ic.a aVar = this.A;
                if (aVar != null) {
                    return aVar.b(view, i6, null);
                }
            } else {
                this.f13302i.setDragListener(this, iconItem, view, i6);
                QuickOptionUtil.DefaultImpls.showForIcon$default(this.f13302i, iVar, view, this.f13300e, null, false, false, 56, null);
            }
        }
        return true;
    }

    public final void o(int i6) {
        Honey honeyE;
        View view;
        for (fc.i iVar : this.f13317y) {
            if (iVar.b() instanceof AppItem) {
                AppShortcutBadgeCreator appShortcutBadgeCreator = AppShortcutBadgeCreator.INSTANCE;
                Context context = this.f13300e.getContext();
                IconItem iconItemB = iVar.b();
                gi.k.k(iconItemB, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                AppShortcutBadge appShortcutBadgeCreate = appShortcutBadgeCreator.create(context, ((AppItem) iconItemB).getComponent());
                if (appShortcutBadgeCreate != null && (honeyE = e(iVar)) != null && (view = honeyE.getView()) != null && (view instanceof IconView)) {
                    BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view), null, null, new e0(this, iVar, appShortcutBadgeCreate, i6, null), 3, null);
                }
            }
        }
    }

    @Override // com.honeyspace.sdk.quickoption.DragListener
    public final void onChangeTargetScreen(View view) {
        DragListener.DefaultImpls.onChangeTargetScreen(this, view);
    }

    public final void p(int i6) {
        Object next;
        IconStyle value;
        h0 h0Var = this;
        int i10 = i6;
        cn.f fVar = new cn.f(cn.m.z0(k9.a.B(h0Var.f13309p), fa.d.f10851x));
        while (fVar.hasNext()) {
            IconView iconView = (IconView) fVar.next();
            Iterator it = h0Var.f13301h.P.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((fc.i) next).b().getId() == iconView.getItemId()));
            fc.i iVar = (fc.i) next;
            if (iVar != null && (value = iVar.b().getStyle().getValue()) != null) {
                value.setIconSize(i10);
            }
            IconStyle iconStyle = iconView.getIconStyle();
            cn.f fVar2 = fVar;
            int i11 = i10;
            iconView.setIconStyle(iconStyle.copy((32766 & 1) != 0 ? iconStyle.iconSize : i6, (32766 & 2) != 0 ? iconStyle.hideLabel : false, (32766 & 4) != 0 ? iconStyle.orientation : 0, (32766 & 8) != 0 ? iconStyle.maxLine : 0, (32766 & 16) != 0 ? iconStyle.textColor : 0, (32766 & 32) != 0 ? iconStyle.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle.hideBadge : false, (32766 & 256) != 0 ? iconStyle.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle.applyThemeLabel : false));
            if (iconView.getIconSupplier() instanceof IconSupplier) {
                x0.h iconSupplier = iconView.getIconSupplier();
                gi.k.k(iconSupplier, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconSupplier");
                ((IconSupplier) iconSupplier).updateIconSize(i11);
                iconView.invalidate();
            }
            i10 = i11;
            fVar = fVar2;
            h0Var = this;
        }
    }

    public final void q(IconStyle iconStyle) {
        gi.k.m(iconStyle, "iconStyle");
        for (fc.i iVar : this.f13317y) {
            MutableLiveData<IconStyle> style = iVar.b().getStyle();
            IconStyle value = iVar.b().getStyle().getValue();
            style.setValue(value != null ? value.copy((32766 & 1) != 0 ? value.iconSize : iconStyle.getIconSize(), (32766 & 2) != 0 ? value.hideLabel : false, (32766 & 4) != 0 ? value.orientation : 0, (32766 & 8) != 0 ? value.maxLine : 0, (32766 & 16) != 0 ? value.textColor : 0, (32766 & 32) != 0 ? value.drawablePadding : iconStyle.getDrawablePadding(), (32766 & 64) != 0 ? value.textSize : 0.0f, (32766 & 128) != 0 ? value.hideBadge : false, (32766 & 256) != 0 ? value.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? value.shadowDx : 0.0f, (32766 & 1024) != 0 ? value.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? value.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? value.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? value.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? value.applyThemeLabel : false) : null);
        }
    }

    public final void r() {
        int size = this.f13317y.size();
        HotseatCellLayout hotseatCellLayout = this.f13309p;
        t(this, hotseatCellLayout, size);
        for (View view : k9.a.B(hotseatCellLayout)) {
            view.getLayoutParams().width = ((Number) this.f13301h.Z.getValue()).intValue();
            view.setScaleX(1.0f);
            view.setScaleY(1.0f);
            view.requestLayout();
        }
    }

    public final mm.n s(IconItem iconItem, boolean z2) {
        View view;
        FrameLayout frameLayout;
        MultiSelectPanelBinding multiSelectPanelBinding;
        MultiSelectPanel vm2;
        Honey root = this.f13300e.getRoot();
        if (root == null || (view = root.getView()) == null || (frameLayout = (FrameLayout) view.findViewById(com.sec.android.app.launcher.R.id.multi_select_panel)) == null || (multiSelectPanelBinding = (MultiSelectPanelBinding) DataBindingUtil.getBinding(frameLayout)) == null || (vm2 = multiSelectPanelBinding.getVm()) == null) {
            return null;
        }
        if (z2) {
            vm2.addItem(iconItem, g(iconItem), new DragType(HomeScreen.Normal.INSTANCE, HoneyType.HOTSEAT, null, 0, null, 28, null));
        } else {
            vm2.removeItem(iconItem);
        }
        return mm.n.f17980a;
    }

    @Override // com.honeyspace.sdk.quickoption.DragListener
    public final boolean startDrag(BaseItem baseItem, View view, int i6, PointF pointF) {
        gi.k.m(baseItem, "iconItem");
        gi.k.m(view, "view");
        LogTagBuildersKt.info(this, "hotseatdnd - override startDrag called " + pointF);
        if (baseItem instanceof AppsButtonItem) {
            return false;
        }
        this.f13313t.performHapticFeedback(view, VibratorUtil.Companion.getVIBRATION_DRAG_AND_DROP());
        ic.a aVar = this.A;
        ic.t tVar = aVar instanceof ic.t ? (ic.t) aVar : null;
        if (tVar != null) {
            tVar.r(tVar.f14268m);
        }
        HoneyPot honeyPot = this.f13300e;
        gi.k.k(honeyPot, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.hotseat.presentation.DragOperationHoneyPot");
        ((e) honeyPot).b();
        ic.a aVar2 = this.A;
        if (aVar2 == null) {
            return true;
        }
        aVar2.b(view, i6, pointF);
        return true;
    }
}
