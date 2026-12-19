package com.honeyspace.ui.honeypots.hotseat.viewmodel;

import android.app.Activity;
import android.app.AppOpsManager;
import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ActivityInfo;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ShortcutInfo;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.os.UserHandle;
import android.text.TextUtils;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import cc.c;
import com.android.systemui.shared.launcher.ViewCompat;
import com.android.systemui.shared.system.MultiWindowManagerWrapper;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.common.utils.IconBaseInfo;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.sdk.ActivityResultInfo;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.ExternalMethodEventSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AddToHomeSharedEventData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.AppsButtonItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.ChangeDialer;
import com.honeyspace.ui.common.model.ChangeMessage;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.common.model.StkOperator;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import f.h0;
import f9.y1;
import fa.d;
import fc.i;
import fc.m;
import gc.b;
import gi.k;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import javax.inject.Inject;
import jc.a;
import jc.a0;
import jc.a1;
import jc.b0;
import jc.b1;
import jc.c0;
import jc.c1;
import jc.d0;
import jc.d1;
import jc.e0;
import jc.e1;
import jc.f1;
import jc.g;
import jc.g0;
import jc.g1;
import jc.h;
import jc.h1;
import jc.i0;
import jc.i1;
import jc.j0;
import jc.k0;
import jc.l;
import jc.l0;
import jc.m0;
import jc.p;
import jc.p0;
import jc.q;
import jc.r0;
import jc.t;
import jc.u;
import jc.v;
import jc.w0;
import jc.x0;
import jc.y;
import jc.y0;
import jc.z;
import jc.z0;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.f;
import mm.j;
import mm.n;
import nm.o;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class HotseatViewModel extends ViewModel implements LogTag {
    public final DeviceStatusSource A;
    public a A0;
    public final StkOperator B;
    public final AppItemCreator C;
    public final SALogging D;
    public final HoneySystemController E;
    public final c F;
    public final ShortcutDataSource G;
    public final HoneySpacePackageSource H;
    public final CoroutineDispatcher I;
    public final TaskbarController J;
    public final AppTimerDataSource K;
    public int L;
    public final String M;
    public final MutableSharedFlow N;
    public final SharedFlow O;
    public final ArrayList P;
    public final MutableLiveData Q;
    public final MutableSharedFlow R;
    public final MutableSharedFlow S;
    public final SharedFlow T;
    public final MutableLiveData U;
    public final MutableLiveData V;
    public final j W;
    public boolean X;
    public final MutableStateFlow Y;
    public final MutableStateFlow Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final MutableStateFlow f6979a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final StateFlow f6980b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public final MutableSharedFlow f6981c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public f f6982d0;

    @Inject
    public DisplayHelper displayHelper;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f6983e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public PendingItem f6984e0;
    public final j f0;

    @Inject
    public FolderStyle folderStyle;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final j f6985g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySystemSource f6986h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public m f6987h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ChangeMessage f6988i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public boolean f6989i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final PackageEventOperator f6990j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public final MutableStateFlow f6991j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final gc.a f6992k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final MutableStateFlow f6993k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HoneyDataSource f6994l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final h0 f6995l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final IconItemDataCreator f6996m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public boolean f6997m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final HoneyActionController f6998n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public HoneyState f6999n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final HoneySpaceInfo f7000o;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public boolean f7001o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final b f7002p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public boolean f7003p0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ChangeDialer f7004q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public um.c f7005q0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final GlobalSettingsDataSource f7006r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public e f7007r0;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final CommonSettingsDataSource f7008s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public um.c f7009s0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final BroadcastDispatcher f7010t;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public um.a f7011t0;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final PreferenceDataSource f7012u;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public um.a f7013u0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final HoneySharedData f7014v;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public final MutableStateFlow f7015v0;
    public final HoneyScreenManager w;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public final MutableStateFlow f7016w0;

    @Inject
    public WhiteBgColorUpdater whiteBgColorUpdater;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final cc.f f7017x;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public final MutableStateFlow f7018x0;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final CombinedDexInfo f7019y;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public final MutableStateFlow f7020y0;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final ExternalMethodEventSource f7021z;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public Map f7022z0;

    @Inject
    public HotseatViewModel(@ApplicationContext Context context, HoneySystemSource honeySystemSource, ChangeMessage changeMessage, PackageEventOperator<i> packageEventOperator, gc.a aVar, HoneyDataSource honeyDataSource, IconItemDataCreator iconItemDataCreator, HoneyActionController honeyActionController, HoneySpaceInfo honeySpaceInfo, b bVar, ChangeDialer changeDialer, GlobalSettingsDataSource globalSettingsDataSource, CommonSettingsDataSource commonSettingsDataSource, BroadcastDispatcher broadcastDispatcher, PreferenceDataSource preferenceDataSource, HoneySharedData honeySharedData, HoneyScreenManager honeyScreenManager, cc.f fVar, CombinedDexInfo combinedDexInfo, ExternalMethodEventSource externalMethodEventSource, DeviceStatusSource deviceStatusSource, StkOperator stkOperator, AppItemCreator appItemCreator, SALogging sALogging, HoneySystemController honeySystemController, c cVar, ShortcutDataSource shortcutDataSource, HoneySpacePackageSource honeySpacePackageSource, CoroutineDispatcher coroutineDispatcher, TaskbarController taskbarController, AppTimerDataSource appTimerDataSource) {
        k.m(context, "context");
        k.m(honeySystemSource, "systemSource");
        k.m(changeMessage, "changeMessage");
        k.m(packageEventOperator, "packageEventOperator");
        k.m(aVar, "hotseatRepository");
        k.m(honeyDataSource, "honeyDataSource");
        k.m(iconItemDataCreator, "iconItemDataCreator");
        k.m(honeyActionController, "honeyActionController");
        k.m(honeySpaceInfo, "spaceInfo");
        k.m(bVar, "runningTaskRepository");
        k.m(changeDialer, "changeDialer");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(commonSettingsDataSource, "commonSettingsDataSource");
        k.m(broadcastDispatcher, "broadcastDispatcher");
        k.m(preferenceDataSource, "preferenceDataSource");
        k.m(honeySharedData, "honeySharedData");
        k.m(honeyScreenManager, "honeyScreenManager");
        k.m(fVar, "taskUtil");
        k.m(combinedDexInfo, "dexInfo");
        k.m(externalMethodEventSource, "externalMethodEventSource");
        k.m(deviceStatusSource, "deviceStatusSource");
        k.m(stkOperator, "stkOperator");
        k.m(appItemCreator, "appItemCreator");
        k.m(sALogging, "saLogging");
        k.m(honeySystemController, "honeySystemController");
        k.m(cVar, "previewPresenter");
        k.m(shortcutDataSource, "shortcutDataSource");
        k.m(honeySpacePackageSource, "honeySpacePackageSource");
        k.m(coroutineDispatcher, "defaultDispatcher");
        k.m(taskbarController, "taskbarController");
        k.m(appTimerDataSource, "appTimerDataSource");
        this.f6983e = context;
        this.f6986h = honeySystemSource;
        this.f6988i = changeMessage;
        this.f6990j = packageEventOperator;
        this.f6992k = aVar;
        this.f6994l = honeyDataSource;
        this.f6996m = iconItemDataCreator;
        this.f6998n = honeyActionController;
        this.f7000o = honeySpaceInfo;
        this.f7002p = bVar;
        this.f7004q = changeDialer;
        this.f7006r = globalSettingsDataSource;
        this.f7008s = commonSettingsDataSource;
        this.f7010t = broadcastDispatcher;
        this.f7012u = preferenceDataSource;
        this.f7014v = honeySharedData;
        this.w = honeyScreenManager;
        this.f7017x = fVar;
        this.f7019y = combinedDexInfo;
        this.f7021z = externalMethodEventSource;
        this.A = deviceStatusSource;
        this.B = stkOperator;
        this.C = appItemCreator;
        this.D = sALogging;
        this.E = honeySystemController;
        this.F = cVar;
        this.G = shortcutDataSource;
        this.H = honeySpacePackageSource;
        this.I = coroutineDispatcher;
        this.J = taskbarController;
        this.K = appTimerDataSource;
        this.L = -1;
        this.M = android.support.v4.media.e.l("HotseatViewModel@", System.identityHashCode(this));
        MutableSharedFlow mutableSharedFlowMutableSharedFlow$default = SharedFlowKt.MutableSharedFlow$default(1, 0, null, 6, null);
        this.N = mutableSharedFlowMutableSharedFlow$default;
        this.O = FlowKt.asSharedFlow(mutableSharedFlowMutableSharedFlow$default);
        this.P = new ArrayList();
        this.Q = new MutableLiveData(new MultiSelectMode(false, false));
        this.R = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        MutableSharedFlow mutableSharedFlowMutableSharedFlow$default2 = SharedFlowKt.MutableSharedFlow$default(1, 0, null, 6, null);
        this.S = mutableSharedFlowMutableSharedFlow$default2;
        this.T = FlowKt.asSharedFlow(mutableSharedFlowMutableSharedFlow$default2);
        Float fValueOf = Float.valueOf(1.0f);
        MutableLiveData mutableLiveData = new MutableLiveData(fValueOf);
        this.U = mutableLiveData;
        this.V = mutableLiveData;
        this.W = k.G(new jc.c(this, 2));
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(0);
        this.Y = MutableStateFlow;
        this.Z = MutableStateFlow;
        MutableStateFlow MutableStateFlow2 = StateFlowKt.MutableStateFlow(fValueOf);
        this.f6979a0 = MutableStateFlow2;
        this.f6980b0 = FlowKt.asStateFlow(MutableStateFlow2);
        this.f6981c0 = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.f0 = k.G(new jc.c(this, 0));
        this.f6985g0 = k.G(new jc.c(this, 4));
        this.f6989i0 = preferenceDataSource.getAppsButton().getValue().booleanValue();
        MutableStateFlow MutableStateFlow3 = StateFlowKt.MutableStateFlow(Boolean.TRUE);
        this.f6991j0 = MutableStateFlow3;
        this.f6993k0 = MutableStateFlow3;
        this.f6995l0 = new h0(5, this);
        this.f6999n0 = HomeScreen.Normal.INSTANCE;
        this.f7009s0 = d.I;
        this.f7011t0 = y1.B;
        MutableStateFlow MutableStateFlow4 = StateFlowKt.MutableStateFlow(fValueOf);
        this.f7015v0 = MutableStateFlow4;
        this.f7016w0 = MutableStateFlow4;
        MutableStateFlow MutableStateFlow5 = StateFlowKt.MutableStateFlow(Float.valueOf(0.0f));
        this.f7018x0 = MutableStateFlow5;
        this.f7020y0 = MutableStateFlow5;
        this.f7022z0 = new LinkedHashMap();
        this.A0 = new qh.a();
    }

    public static void O(HotseatViewModel hotseatViewModel, String str, int i6, String str2, int i10) {
        if ((i10 & 2) != 0) {
            i6 = -1;
        }
        int i11 = i6;
        if ((i10 & 4) != 0) {
            str2 = "";
        }
        SALogging.insertStatusLog$default(hotseatViewModel.D, hotseatViewModel.f6983e, str, i11, str2, false, 16, null);
    }

    public static void U(HotseatViewModel hotseatViewModel, int i6) {
        String name = hotseatViewModel.f7000o.getName();
        boolean z2 = hotseatViewModel.X;
        StringBuilder sbU = android.support.v4.media.e.u("load hotseat enter (", name, ", containerId=", i6, ", isTaskbarChild=");
        sbU.append(z2);
        sbU.append(")");
        LogTagBuildersKt.info(hotseatViewModel, sbU.toString());
        boolean z3 = hotseatViewModel.X;
        boolean z9 = hotseatViewModel.f7003p0;
        dc.m mVar = (dc.m) hotseatViewModel.f6992k;
        mVar.getClass();
        FlowKt.launchIn(FlowKt.onEach(FlowKt.m227catch(FlowKt.flow(new dc.b(z3, z9, mVar, i6, null)), new dc.c(null)), new p0(hotseatViewModel, false, null)), ViewModelKt.getViewModelScope(hotseatViewModel));
    }

    public static void Z(HotseatViewModel hotseatViewModel, int i6, IconItem iconItem, boolean z2, int i10) {
        Object next;
        IconItem iconItem2 = (i10 & 2) != 0 ? null : iconItem;
        boolean z3 = (i10 & 4) != 0 ? false : z2;
        hotseatViewModel.getClass();
        LogTagBuildersKt.info(hotseatViewModel, "removeFolder folderId=" + i6 + " remainItem=" + iconItem2);
        Iterator it = hotseatViewModel.P.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((i) next).b().getId() == i6));
        i iVar = (i) next;
        if (iVar == null) {
            LogTagBuildersKt.warn(hotseatViewModel, "removeFolder target folder is not exist - " + i6);
        } else {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), null, null, new w0(hotseatViewModel, i6, iconItem2, null), 3, null);
            if (hotseatViewModel.f7000o.isHomeOnlySpace() && z3) {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), null, null, new x0(hotseatViewModel, iVar, null), 3, null);
                j0(hotseatViewModel, true, false, null, true, null, false, 54);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public static final Object b(HotseatViewModel hotseatViewModel, int i6, ComponentName componentName, UserHandle userHandle, Continuation continuation) {
        g gVar;
        HotseatViewModel hotseatViewModel2;
        int i10;
        hotseatViewModel.getClass();
        if (continuation instanceof g) {
            gVar = (g) continuation;
            int i11 = gVar.f15262k;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                gVar.f15262k = i11 - Integer.MIN_VALUE;
            } else {
                gVar = new g(hotseatViewModel, continuation);
            }
        } else {
            gVar = new g(hotseatViewModel, continuation);
        }
        Object obj = gVar.f15260i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = gVar.f15262k;
        if (i12 == 0) {
            uh.a.l0(obj);
            gVar.f15258e = hotseatViewModel;
            gVar.f15259h = i6;
            gVar.f15262k = 1;
            Object objE = ((dc.m) hotseatViewModel.f6992k).e(componentName, userHandle, gVar);
            if (objE == coroutine_suspended) {
                return coroutine_suspended;
            }
            hotseatViewModel2 = hotseatViewModel;
            i10 = i6;
            obj = objE;
        } else {
            if (i12 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i10 = gVar.f15259h;
            HotseatViewModel hotseatViewModel3 = gVar.f15258e;
            uh.a.l0(obj);
            hotseatViewModel2 = hotseatViewModel3;
        }
        for (i iVar : (ArrayList) obj) {
            IconItem iconItemB = iVar.b();
            k.k(iconItemB, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            AppItem appItem = (AppItem) iconItemB;
            int size = hotseatViewModel2.P.size();
            for (int i13 = 0; i13 < size; i13++) {
                ArrayList arrayList = hotseatViewModel2.P;
                if (k.d(arrayList.get(i13), iVar)) {
                    ((i) arrayList.get(i13)).f10988h = true;
                    Object obj2 = arrayList.get(i13);
                    k.k(obj2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.hotseat.domain.model.HotseatItem.App");
                    ((fc.c) obj2).f10975j.setRunningTaskId(i10);
                    Object obj3 = arrayList.get(i13);
                    k.k(obj3, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.hotseat.domain.model.HotseatItem.App");
                    ((fc.c) obj3).f10975j.setMultiInstance(hotseatViewModel2.f7017x.c(appItem.getComponent().getComponentName()));
                    Object obj4 = arrayList.get(i13);
                    k.k(obj4, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.hotseat.domain.model.HotseatItem.App");
                    ((fc.c) obj4).f10975j.addTaskId(i10);
                    break;
                }
            }
        }
        j0(hotseatViewModel2, false, false, null, true, null, false, 55);
        return n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:51:0x015f  */
    /* JADX WARN: Code duplicated, block: B:65:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object c(HotseatViewModel hotseatViewModel, int i6, DisplayType displayType, Continuation continuation) {
        jc.i iVar;
        String component_name_tdialer;
        String component_name_tdialer2;
        i iVar2;
        Object next;
        String component;
        HotseatViewModel hotseatViewModel2;
        String str;
        i iVar3;
        HotseatViewModel hotseatViewModel3;
        i iVar4;
        hotseatViewModel.getClass();
        if (continuation instanceof jc.i) {
            iVar = (jc.i) continuation;
            int i10 = iVar.f15289l;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                iVar.f15289l = i10 - Integer.MIN_VALUE;
            } else {
                iVar = new jc.i(hotseatViewModel, continuation);
            }
        } else {
            iVar = new jc.i(hotseatViewModel, continuation);
        }
        Object obj = iVar.f15287j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = iVar.f15289l;
        n nVar = n.f17980a;
        if (i11 != 0) {
            if (i11 == 1) {
                iVar3 = iVar.f15286i;
                str = (String) iVar.f15285h;
                hotseatViewModel2 = iVar.f15284e;
                uh.a.l0(obj);
            } else {
                if (i11 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                iVar4 = (i) iVar.f15285h;
                hotseatViewModel3 = iVar.f15284e;
                uh.a.l0(obj);
            }
            j0(hotseatViewModel3, false, false, null, true, null, false, 55);
            hotseatViewModel3.f6990j.updateBadgeDirectly(iVar4);
            return nVar;
        }
        uh.a.l0(obj);
        if (i6 != 0) {
            if (i6 != 1) {
                LogTagBuildersKt.info(hotseatViewModel, "wrong value with T Dialer settings");
            } else {
                ChangeDialer.Companion companion = ChangeDialer.Companion;
                component_name_tdialer = companion.getCOMPONENT_NAME_OEM();
                k.l(component_name_tdialer, "ChangeDialer.COMPONENT_NAME_OEM");
                component_name_tdialer2 = companion.getCOMPONENT_NAME_TDIALER();
                k.l(component_name_tdialer2, "ChangeDialer.COMPONENT_NAME_TDIALER");
            }
            return nVar;
        }
        ChangeDialer.Companion companion2 = ChangeDialer.Companion;
        component_name_tdialer = companion2.getCOMPONENT_NAME_TDIALER();
        k.l(component_name_tdialer, "ChangeDialer.COMPONENT_NAME_TDIALER");
        String component_name_oem = companion2.getCOMPONENT_NAME_OEM();
        k.l(component_name_oem, "ChangeDialer.COMPONENT_NAME_OEM");
        component_name_tdialer2 = component_name_oem;
        Iterator it = hotseatViewModel.P.iterator();
        while (true) {
            if (it.hasNext()) {
                iVar2 = (i) it.next();
                if ((iVar2 instanceof fc.c) && k.d(((fc.c) iVar2).f10975j.getComponent().getComponentName().flattenToShortString(), component_name_tdialer)) {
                    StringBuilder sbM = i4.e.m("changeDialer, ", component_name_tdialer, " -> ", component_name_tdialer2, " in ");
                    sbM.append(displayType);
                    sbM.append(" hotseat");
                    LogTagBuildersKt.info(hotseatViewModel, sbM.toString());
                    if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                        hotseatViewModel.f7004q.saveNeedToChangeWorkspacePref(i6, displayType);
                    }
                    Iterator<T> it2 = hotseatViewModel.f6994l.getHiddenAppList().iterator();
                    do {
                        if (!it2.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it2.next();
                    } while (!k.d(((ItemData) next).getComponent(), component_name_tdialer2));
                    ItemData itemData = (ItemData) next;
                    if (itemData == null || (component = itemData.getComponent()) == null) {
                        break;
                        break;
                    }
                    List listO = uh.a.O(new ComponentKey(component, itemData.getProfileId()));
                    HiddenType hiddenType = HiddenType.USER;
                    iVar.f15284e = hotseatViewModel;
                    iVar.f15285h = component_name_tdialer2;
                    iVar.f15286i = iVar2;
                    iVar.f15289l = 1;
                    if (((dc.m) hotseatViewModel.f6992k).o(hiddenType, listO, iVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    hotseatViewModel2 = hotseatViewModel;
                    str = component_name_tdialer2;
                    iVar3 = iVar2;
                }
            }
            return nVar;
        }
        fc.c cVar = (fc.c) iVar2;
        cVar.f10975j.setComponent(new ComponentKey(component_name_tdialer2, cVar.f10975j.getComponent().getUser()));
        uh.a.o0(hotseatViewModel.f6992k, iVar2, hotseatViewModel.L, 0, 12);
        iVar.f15284e = hotseatViewModel;
        iVar.f15285h = iVar2;
        iVar.f15286i = null;
        iVar.f15289l = 2;
        if (hotseatViewModel.i0(((fc.c) iVar2).f10975j, iVar) == coroutine_suspended) {
            return coroutine_suspended;
        }
        hotseatViewModel3 = hotseatViewModel;
        iVar4 = iVar2;
        j0(hotseatViewModel3, false, false, null, true, null, false, 55);
        hotseatViewModel3.f6990j.updateBadgeDirectly(iVar4);
        return nVar;
        iVar2 = iVar3;
        component_name_tdialer2 = str;
        hotseatViewModel = hotseatViewModel2;
        fc.c cVar2 = (fc.c) iVar2;
        cVar2.f10975j.setComponent(new ComponentKey(component_name_tdialer2, cVar2.f10975j.getComponent().getUser()));
        uh.a.o0(hotseatViewModel.f6992k, iVar2, hotseatViewModel.L, 0, 12);
        iVar.f15284e = hotseatViewModel;
        iVar.f15285h = iVar2;
        iVar.f15286i = null;
        iVar.f15289l = 2;
        if (hotseatViewModel.i0(((fc.c) iVar2).f10975j, iVar) == coroutine_suspended) {
            return coroutine_suspended;
        }
        hotseatViewModel3 = hotseatViewModel;
        iVar4 = iVar2;
        j0(hotseatViewModel3, false, false, null, true, null, false, 55);
        hotseatViewModel3.f6990j.updateBadgeDirectly(iVar4);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object d(HotseatViewModel hotseatViewModel, Continuation continuation) {
        jc.j jVar;
        Object next;
        IconItem iconItemB;
        hotseatViewModel.getClass();
        if (continuation instanceof jc.j) {
            jVar = (jc.j) continuation;
            int i6 = jVar.f15299j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                jVar.f15299j = i6 - Integer.MIN_VALUE;
            } else {
                jVar = new jc.j(hotseatViewModel, continuation);
            }
        } else {
            jVar = new jc.j(hotseatViewModel, continuation);
        }
        Object obj = jVar.f15297h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = jVar.f15299j;
        n nVar = n.f17980a;
        if (i10 == 0) {
            uh.a.l0(obj);
            LogTagBuildersKt.info(hotseatViewModel, "changeMessage(), received change to SM");
            ArrayList arrayList = hotseatViewModel.P;
            ArrayList arrayList2 = new ArrayList();
            for (Object obj2 : arrayList) {
                if (((i) obj2).b() instanceof AppItem) {
                    arrayList2.add(obj2);
                }
            }
            Iterator it = arrayList2.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                iconItemB = ((i) next).b();
                k.k(iconItemB, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            } while (!k.d(((AppItem) iconItemB).getComponent().getComponentName().flattenToShortString(), ChangeMessage.Companion.getCOMPONENT_NAME_AM()));
            i iVar = (i) next;
            if (iVar != null) {
                IconItem iconItemB2 = iVar.b();
                k.k(iconItemB2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                UserHandle user = ((AppItem) iconItemB2).getComponent().getUser();
                IconItem iconItemB3 = iVar.b();
                k.k(iconItemB3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                String component_name_sm = ChangeMessage.Companion.getCOMPONENT_NAME_SM();
                k.l(component_name_sm, "ChangeMessage.COMPONENT_NAME_SM");
                ((AppItem) iconItemB3).setComponent(new ComponentKey(component_name_sm, user));
                uh.a.o0(hotseatViewModel.f6992k, iVar, hotseatViewModel.L, 0, 12);
                IconItem iconItemB4 = iVar.b();
                k.k(iconItemB4, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                jVar.f15296e = hotseatViewModel;
                jVar.f15299j = 1;
                if (hotseatViewModel.i0((AppItem) iconItemB4, jVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return nVar;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        hotseatViewModel = jVar.f15296e;
        uh.a.l0(obj);
        hotseatViewModel.f6988i.saveReceivedChangeToSMSharedPref();
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:48:0x0113  */
    /* JADX WARN: Code duplicated, block: B:50:0x011d  */
    /* JADX WARN: Code duplicated, block: B:58:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public static final Object e(HotseatViewModel hotseatViewModel, ComponentKey componentKey, Continuation continuation) {
        l lVar;
        Object objCreate;
        String str;
        int i6;
        AppItem appItem;
        MutableSharedFlow event;
        AddToHomeSharedEventData addToHomeSharedEventData;
        HotseatViewModel hotseatViewModel2 = hotseatViewModel;
        hotseatViewModel.getClass();
        if (continuation instanceof l) {
            lVar = (l) continuation;
            int i10 = lVar.f15316l;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                lVar.f15316l = i10 - Integer.MIN_VALUE;
            } else {
                lVar = new l(hotseatViewModel2, continuation);
            }
        } else {
            lVar = new l(hotseatViewModel2, continuation);
        }
        Object obj = lVar.f15314j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = lVar.f15316l;
        n nVar = n.f17980a;
        int i12 = 0;
        if (i11 == 0) {
            uh.a.l0(obj);
            String packageName = componentKey.getPackageName();
            StkOperator stkOperator = hotseatViewModel2.B;
            if (stkOperator.isStk(packageName)) {
                String[] strArrRestoreStkPosition = stkOperator.restoreStkPosition(packageName);
                if (!(strArrRestoreStkPosition.length == 0)) {
                    String str2 = strArrRestoreStkPosition[0];
                    int i13 = Integer.parseInt(strArrRestoreStkPosition[1]);
                    int i14 = Integer.parseInt(strArrRestoreStkPosition[4]);
                    if (k.d(str2, HoneyType.HOTSEAT.toString()) && i13 == hotseatViewModel2.L) {
                        AppItemCreator appItemCreator = hotseatViewModel2.C;
                        int newHoneyId = hotseatViewModel2.f6994l.getNewHoneyId();
                        lVar.f15311e = hotseatViewModel2;
                        lVar.f15312h = packageName;
                        lVar.f15313i = i14;
                        lVar.f15316l = 1;
                        objCreate = appItemCreator.create(newHoneyId, null, componentKey, (24 & 8) != 0 ? false : false, (24 & 16) != 0 ? false : false, lVar);
                        if (objCreate == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        str = packageName;
                        i6 = i14;
                        appItem = (AppItem) objCreate;
                        if (hotseatViewModel2.P.size() != hotseatViewModel2.L()) {
                            event = HoneySharedDataKt.getEvent(hotseatViewModel2.f7014v, "AddToHome");
                            if (event != null) {
                                addToHomeSharedEventData = new AddToHomeSharedEventData(uh.a.O(appItem), true, false, null, 12, null);
                                lVar.f15311e = null;
                                lVar.f15312h = null;
                                lVar.f15316l = 2;
                                if (event.emit(addToHomeSharedEventData, lVar) == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                            }
                        } else {
                            event = HoneySharedDataKt.getEvent(hotseatViewModel2.f7014v, "AddToHome");
                            if (event != null) {
                                addToHomeSharedEventData = new AddToHomeSharedEventData(uh.a.O(appItem), true, false, null, 12, null);
                                lVar.f15311e = null;
                                lVar.f15312h = null;
                                lVar.f15316l = 2;
                                if (event.emit(addToHomeSharedEventData, lVar) == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                            }
                        }
                    }
                }
            }
        } else if (i11 == 1) {
            int i15 = lVar.f15313i;
            String str3 = lVar.f15312h;
            HotseatViewModel hotseatViewModel3 = lVar.f15311e;
            uh.a.l0(obj);
            str = str3;
            objCreate = obj;
            i6 = i15;
            hotseatViewModel2 = hotseatViewModel3;
            appItem = (AppItem) objCreate;
            if (hotseatViewModel2.P.size() != hotseatViewModel2.L() || i6 > hotseatViewModel2.L()) {
                event = HoneySharedDataKt.getEvent(hotseatViewModel2.f7014v, "AddToHome");
                if (event != null) {
                    addToHomeSharedEventData = new AddToHomeSharedEventData(uh.a.O(appItem), true, false, null, 12, null);
                    lVar.f15311e = null;
                    lVar.f15312h = null;
                    lVar.f15316l = 2;
                    if (event.emit(addToHomeSharedEventData, lVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                fc.c cVar = new fc.c(appItem, i6);
                ((dc.m) hotseatViewModel2.f6992k).h(hotseatViewModel2.L, cVar);
                hotseatViewModel2.t(i6, cVar);
                for (Object obj2 : hotseatViewModel2.P) {
                    int i16 = i12 + 1;
                    if (i12 < 0) {
                        uh.a.k0();
                        throw null;
                    }
                    ((i) obj2).d(i12);
                    i12 = i16;
                }
                j0(hotseatViewModel2, true, true, null, true, null, false, 52);
                hotseatViewModel2.B.clearStkPref(str);
            }
        } else {
            if (i11 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar;
    }

    public static final ArrayList f(HotseatViewModel hotseatViewModel, int i6) {
        hotseatViewModel.getClass();
        ArrayList arrayList = new ArrayList();
        for (i iVar : hotseatViewModel.P) {
            if (iVar instanceof fc.c) {
                fc.c cVar = (fc.c) iVar;
                if (cVar.f10975j.getRunningTaskId() == i6 || cVar.f10975j.getRunningTaskIdList().contains(Integer.valueOf(i6))) {
                    arrayList.add(iVar);
                }
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:131:0x0270 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:78:0x0261  */
    public static void j0(HotseatViewModel hotseatViewModel, boolean z2, boolean z3, List list, boolean z9, um.a aVar, boolean z10, int i6) {
        boolean z11;
        boolean z12;
        boolean z13;
        boolean z14;
        Iterator it;
        int i10;
        Object next;
        i iVarY;
        boolean z15;
        boolean z16;
        Drawable.ConstantState constantState;
        Object next2;
        boolean z17 = (i6 & 1) != 0 ? false : z2;
        boolean z18 = (i6 & 2) != 0 ? true : z3;
        List list2 = (i6 & 4) != 0 ? o.f18313e : list;
        boolean z19 = (i6 & 8) != 0 ? false : z9;
        um.a aVar2 = (i6 & 16) != 0 ? null : aVar;
        boolean z20 = (i6 & 32) != 0 ? false : z10;
        hotseatViewModel.getClass();
        k.m(list2, "insertDbIds");
        LogTagBuildersKt.info(hotseatViewModel, "updateItem updateRank=" + z17 + " updateDb=" + z18 + ", " + hotseatViewModel.F().name() + ", isTaskbarChild=" + hotseatViewModel.X);
        if (z17) {
            ArrayList arrayList = new ArrayList();
            int iZ = hotseatViewModel.z();
            boolean z21 = hotseatViewModel.f6989i0;
            ArrayList arrayList2 = hotseatViewModel.P;
            if (z21 && (!arrayList2.isEmpty()) && !(arrayList2.get(iZ) instanceof fc.d)) {
                Iterator it2 = arrayList2.iterator();
                do {
                    if (!it2.hasNext()) {
                        next2 = null;
                        break;
                    }
                    next2 = it2.next();
                } while (!(((i) next2) instanceof fc.d));
                i iVar = (i) next2;
                if (iVar != null) {
                    arrayList2.remove(iVar);
                    hotseatViewModel.t(iZ, iVar);
                }
            }
            Iterator it3 = arrayList2.iterator();
            int i11 = 0;
            int i12 = 0;
            while (it3.hasNext()) {
                Object next3 = it3.next();
                int i13 = i11 + 1;
                if (i11 < 0) {
                    uh.a.k0();
                    throw null;
                }
                i iVar2 = (i) next3;
                iVar2.d(i11 - i12);
                if (z18) {
                    boolean zContains = list2.contains(Integer.valueOf(iVar2.b().getId()));
                    gc.a aVar3 = hotseatViewModel.f6992k;
                    if (zContains) {
                        int iC = iVar2.c();
                        IconItem iconItemB = iVar2.b();
                        it = it3;
                        String str = "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem";
                        if (iconItemB instanceof AppItem) {
                            IconItem iconItemB2 = iVar2.b();
                            k.k(iconItemB2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                            AppItem appItem = (AppItem) iconItemB2;
                            int newHoneyId = ((dc.m) aVar3).f8710i.getNewHoneyId();
                            Drawable value = appItem.getIcon().getValue();
                            MutableLiveData mutableLiveData = new MutableLiveData((value == null || (constantState = value.getConstantState()) == null) ? null : constantState.newDrawable());
                            IconState value2 = appItem.getIconState().getValue();
                            if (value2 == null) {
                                value2 = IconState.NONE;
                            }
                            i10 = i13;
                            iVarY = new fc.c(AppItem.copy$default(appItem, newHoneyId, mutableLiveData, null, null, null, null, null, new MutableLiveData(appItem.getSupplier().getValue()), new MutableLiveData(value2), null, null, null, null, null, null, false, 0, 130684, null), iC);
                            z13 = z19;
                            z14 = z20;
                        } else {
                            i10 = i13;
                            if (iconItemB instanceof FolderItem) {
                                IconItem iconItemB3 = iVar2.b();
                                k.k(iconItemB3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                                FolderItem folderItem = (FolderItem) iconItemB3;
                                int newHoneyId2 = ((dc.m) aVar3).f8710i.getNewHoneyId();
                                IconItemDataCreator iconItemDataCreator = hotseatViewModel.f6996m;
                                Integer value3 = folderItem.getColor().getValue();
                                k.j(value3);
                                z13 = z19;
                                fc.f fVar = new fc.f(iconItemDataCreator.createFolderItem(newHoneyId2, (916 & 2) != 0 ? -1 : value3.intValue(), (916 & 4) != 0 ? null : null, (916 & 8) != 0 ? "" : (String) folderItem.getLabel().getValue(), (916 & 16) == 0 ? null : null, (916 & 32) != 0 ? 0 : folderItem.getOptions(), (916 & 64) != 0 ? new LinkedHashMap() : null, (916 & 128) != 0 ? UserHandleWrapper.INSTANCE.getMyUserId() : 0, (916 & 256) != 0 ? IconItemDataCreator.AnonymousClass1.INSTANCE : null, (916 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? IconItemDataCreator.C02722.INSTANCE : new q(hotseatViewModel, 0)), iC);
                                hotseatViewModel.A0.b(fVar, null);
                                LinkedHashMap linkedHashMap = new LinkedHashMap();
                                Iterator<Map.Entry<IconItem, Integer>> it4 = folderItem.getChildren().entrySet().iterator();
                                while (it4.hasNext()) {
                                    Map.Entry<IconItem, Integer> next4 = it4.next();
                                    IconItem key = next4.getKey();
                                    k.k(key, str);
                                    AppItem appItem2 = (AppItem) key;
                                    Iterator<Map.Entry<IconItem, Integer>> it5 = it4;
                                    AppItem appItemCopy$default = AppItem.copy$default(appItem2, -1, next4.getKey().getIcon(), null, null, null, null, null, null, appItem2.getIconState(), null, null, null, null, null, null, false, 0, 130812, null);
                                    String str2 = str;
                                    appItemCopy$default.setIconState(appItem2.getIconState());
                                    IconState value4 = appItemCopy$default.getIconState().getValue();
                                    if (value4 != null) {
                                        z15 = z20;
                                        z16 = value4.isGrayOrDimState();
                                        if (z16) {
                                            appItemCopy$default.getIcon().setValue(appItem2.getIcon().getValue());
                                        }
                                        appItemCopy$default.setLabel(appItem2.getLabel());
                                        linkedHashMap.put(appItemCopy$default, next4.getValue());
                                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), null, null, new p(fVar, appItemCopy$default, null), 3, null);
                                        it4 = it5;
                                        str = str2;
                                        z20 = z15;
                                    } else {
                                        z15 = z20;
                                    }
                                    if (z16) {
                                        appItemCopy$default.getIcon().setValue(appItem2.getIcon().getValue());
                                    }
                                    appItemCopy$default.setLabel(appItem2.getLabel());
                                    linkedHashMap.put(appItemCopy$default, next4.getValue());
                                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), null, null, new p(fVar, appItemCopy$default, null), 3, null);
                                    it4 = it5;
                                    str = str2;
                                    z20 = z15;
                                }
                                z14 = z20;
                                iVarY = fVar;
                            } else {
                                z13 = z19;
                                z14 = z20;
                                if (iconItemB instanceof ShortcutItem) {
                                    IconItem iconItemB4 = iVar2.b();
                                    k.k(iconItemB4, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.ShortcutItem");
                                    iVarY = hotseatViewModel.y(iC, (ShortcutItem) iconItemB4);
                                } else {
                                    iVarY = iVar2;
                                }
                            }
                        }
                        arrayList.add(iVarY);
                        ((dc.m) aVar3).h(hotseatViewModel.L, iVarY);
                    } else {
                        z13 = z19;
                        z14 = z20;
                        it = it3;
                        i10 = i13;
                        Iterator it6 = arrayList.iterator();
                        do {
                            if (!it6.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it6.next();
                        } while (!(((i) next).b().getId() == iVar2.b().getId()));
                        if (((i) next) != null) {
                            i12++;
                            LogTagBuildersKt.warn(hotseatViewModel, "updateItem() skip adding item. skipCount = " + i12 + ", item = " + iVar2.b());
                        } else {
                            arrayList.add(iVar2);
                            if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && hotseatViewModel.f7000o.isHomeOnlySpace() && hotseatViewModel.X) {
                                uh.a.p0(aVar3, iVar2, hotseatViewModel.L, iVar2.c(), hotseatViewModel.F());
                            } else if (!hotseatViewModel.f7003p0) {
                                uh.a.o0(aVar3, iVar2, hotseatViewModel.L, iVar2.c(), 8);
                            }
                        }
                        it3 = it;
                        i11 = i10;
                        z20 = z14;
                        z19 = z13;
                    }
                } else {
                    z13 = z19;
                    z14 = z20;
                    it = it3;
                    i10 = i13;
                }
                hotseatViewModel.d0(arrayList);
                LogTagBuildersKt.info(hotseatViewModel, "updateItem " + iVar2 + ", insert=" + list2.contains(Integer.valueOf(iVar2.b().getId())));
                it3 = it;
                i11 = i10;
                z20 = z14;
                z19 = z13;
            }
            z11 = z19;
            z12 = z20;
            if (z18 && (!arrayList.isEmpty())) {
                arrayList2.clear();
                hotseatViewModel.d0(arrayList2);
                arrayList2.addAll(arrayList);
                SALogging.insertStatusLog$default(hotseatViewModel.D, hotseatViewModel.f6983e, SALogging.Constants.Status.HOTSEAT_ITEMS_COUNT, arrayList2.size(), null, false, 24, null);
            }
        } else {
            z11 = z19;
            z12 = z20;
        }
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), null, null, new i1(aVar2, z12, hotseatViewModel, z11, null), 3, null);
    }

    /* JADX WARN: Code duplicated, block: B:44:0x012e  */
    /* JADX WARN: Code duplicated, block: B:46:0x0131 A[LOOP:0: B:45:0x012f->B:46:0x0131, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    public static final Object m(HotseatViewModel hotseatViewModel, PackageOperation packageOperation, Continuation continuation) {
        z zVar;
        String[] packageNames;
        int length;
        HotseatViewModel hotseatViewModel2 = hotseatViewModel;
        PackageOperation packageOperation2 = packageOperation;
        hotseatViewModel.getClass();
        if (continuation instanceof z) {
            zVar = (z) continuation;
            int i6 = zVar.f15446k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                zVar.f15446k = i6 - Integer.MIN_VALUE;
            } else {
                zVar = new z(hotseatViewModel2, continuation);
            }
        } else {
            zVar = new z(hotseatViewModel2, continuation);
        }
        Object obj = zVar.f15444i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = zVar.f15446k;
        int i11 = 3;
        int i12 = 2;
        int i13 = 0;
        if (i10 == 0) {
            uh.a.l0(obj);
            boolean z2 = packageOperation2 instanceof PackageOperation.Removed;
            ArrayList arrayList = hotseatViewModel2.P;
            if (z2) {
                PackageOperation.Removed removed = (PackageOperation.Removed) packageOperation2;
                hotseatViewModel2.f6990j.handlePackageRemoved(arrayList, removed, new v(hotseatViewModel2, i11));
                hotseatViewModel2.q(removed.getPackageName());
            } else if (packageOperation2 instanceof PackageOperation.Added) {
                q qVar = new q(hotseatViewModel2, i12);
                d dVar = d.K;
                a0 a0Var = new a0(null);
                zVar.f15442e = hotseatViewModel2;
                zVar.f15443h = packageOperation2;
                zVar.f15446k = 1;
                if (hotseatViewModel2.f6990j.handlePackageAdded(arrayList, (PackageOperation.Added) packageOperation2, qVar, dVar, a0Var, zVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                hotseatViewModel2.q(((PackageOperation.Added) packageOperation2).getPackageName());
            } else if (packageOperation2 instanceof PackageOperation.Changed) {
                PackageEventOperator packageEventOperator = hotseatViewModel2.f6990j;
                PackageOperation.Changed changed = (PackageOperation.Changed) packageOperation2;
                b0 b0Var = hotseatViewModel2.f7000o.isHomeOnlySpace() ? new b0(hotseatViewModel2, null) : null;
                v vVar = new v(hotseatViewModel2, 4);
                c0 c0Var = c0.f15201h;
                v vVar2 = new v(hotseatViewModel2, 5);
                v vVar3 = new v(hotseatViewModel2, i13);
                zVar.f15442e = hotseatViewModel2;
                zVar.f15443h = packageOperation2;
                zVar.f15446k = 2;
                if (packageEventOperator.handlePackageChanged(arrayList, changed, true, b0Var, vVar, c0Var, vVar2, vVar3, zVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                hotseatViewModel2.q(((PackageOperation.Changed) packageOperation2).getPackageName());
            } else if (packageOperation2 instanceof PackageOperation.Available) {
                zVar.f15442e = hotseatViewModel2;
                zVar.f15443h = packageOperation2;
                zVar.f15446k = 3;
                if (PackageEventOperator.handlePackageAvailable$default(hotseatViewModel2.f6990j, arrayList, (PackageOperation.Available) packageOperation2, null, zVar, 4, null) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                packageNames = ((PackageOperation.Available) packageOperation2).getPackageNames();
                if (packageNames != null) {
                    length = packageNames.length;
                    while (i13 < length) {
                        hotseatViewModel2.q(packageNames[i13]);
                        i13++;
                    }
                }
            } else if (packageOperation2 instanceof PackageOperation.Unavailable) {
                PackageOperation.Unavailable unavailable = (PackageOperation.Unavailable) packageOperation2;
                PackageEventOperator.handlePackageUnavailable$default(hotseatViewModel2.f6990j, arrayList, unavailable, null, 4, null);
                String[] packageNames2 = unavailable.getPackageNames();
                if (packageNames2 != null) {
                    int length2 = packageNames2.length;
                    while (i13 < length2) {
                        hotseatViewModel2.q(packageNames2[i13]);
                        i13++;
                    }
                }
            } else if (packageOperation2 instanceof PackageOperation.Suspended) {
                PackageOperation.Suspended suspended = (PackageOperation.Suspended) packageOperation2;
                PackageEventOperator.handlePackageSuspended$default(hotseatViewModel2.f6990j, arrayList, suspended, null, 4, null);
                String[] packageNames3 = suspended.getPackageNames();
                int length3 = packageNames3.length;
                while (i13 < length3) {
                    hotseatViewModel2.q(packageNames3[i13]);
                    i13++;
                }
            } else if (packageOperation2 instanceof PackageOperation.ShortcutChanged) {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), hotseatViewModel2.I, null, new y(hotseatViewModel2, nm.m.W0(arrayList), packageOperation2, null), 2, null);
            }
        } else if (i10 == 1) {
            PackageOperation packageOperation3 = zVar.f15443h;
            HotseatViewModel hotseatViewModel3 = zVar.f15442e;
            uh.a.l0(obj);
            packageOperation2 = packageOperation3;
            hotseatViewModel2 = hotseatViewModel3;
            hotseatViewModel2.q(((PackageOperation.Added) packageOperation2).getPackageName());
        } else if (i10 == 2) {
            PackageOperation packageOperation4 = zVar.f15443h;
            HotseatViewModel hotseatViewModel4 = zVar.f15442e;
            uh.a.l0(obj);
            packageOperation2 = packageOperation4;
            hotseatViewModel2 = hotseatViewModel4;
            hotseatViewModel2.q(((PackageOperation.Changed) packageOperation2).getPackageName());
        } else {
            if (i10 != 3) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            PackageOperation packageOperation5 = zVar.f15443h;
            HotseatViewModel hotseatViewModel5 = zVar.f15442e;
            uh.a.l0(obj);
            packageOperation2 = packageOperation5;
            hotseatViewModel2 = hotseatViewModel5;
            packageNames = ((PackageOperation.Available) packageOperation2).getPackageNames();
            if (packageNames != null) {
                length = packageNames.length;
                while (i13 < length) {
                    hotseatViewModel2.q(packageNames[i13]);
                    i13++;
                }
            }
        }
        return n.f17980a;
    }

    public static final void o(int i6, i iVar, HotseatViewModel hotseatViewModel) {
        hotseatViewModel.getClass();
        IconItem iconItemB = iVar.b();
        k.k(iconItemB, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
        AppItem appItem = (AppItem) iconItemB;
        appItem.removeTaskId(i6);
        if (appItem.getRunningTaskIdList().size() == 0) {
            iVar.f10988h = false;
            appItem.setRunningTaskId(-1);
        }
        j0(hotseatViewModel, false, false, null, true, null, false, 55);
    }

    /* JADX WARN: Code duplicated, block: B:72:0x01b8  */
    /* JADX WARN: Code duplicated, block: B:74:0x01ee  */
    /* JADX WARN: Code duplicated, block: B:7:0x001e  */
    public static final Object p(HotseatViewModel hotseatViewModel, int i6, DisplayType displayType, Continuation continuation) {
        z0 z0Var;
        String component_name_tdialer;
        String component_name_tdialer2;
        i iVar;
        Object next;
        Object next2;
        AppItem appItem;
        Object next3;
        String component;
        String str;
        ItemData honeyData;
        i iVarG;
        HotseatViewModel hotseatViewModel2 = hotseatViewModel;
        int i10 = i6;
        DisplayType displayType2 = displayType;
        hotseatViewModel.getClass();
        if (continuation instanceof z0) {
            z0Var = (z0) continuation;
            int i11 = z0Var.f15455o;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                z0Var.f15455o = i11 - Integer.MIN_VALUE;
            } else {
                z0Var = new z0(hotseatViewModel2, continuation);
            }
        } else {
            z0Var = new z0(hotseatViewModel2, continuation);
        }
        Object obj = z0Var.f15453m;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = z0Var.f15455o;
        n nVar = n.f17980a;
        Continuation continuation2 = null;
        if (i12 == 0) {
            uh.a.l0(obj);
            if (i10 != 0) {
                if (i10 != 1) {
                    LogTagBuildersKt.info(hotseatViewModel2, "wrong value with T Dialer settings");
                } else {
                    ChangeDialer.Companion companion = ChangeDialer.Companion;
                    component_name_tdialer = companion.getCOMPONENT_NAME_OEM();
                    k.l(component_name_tdialer, "ChangeDialer.COMPONENT_NAME_OEM");
                    component_name_tdialer2 = companion.getCOMPONENT_NAME_TDIALER();
                    k.l(component_name_tdialer2, "ChangeDialer.COMPONENT_NAME_TDIALER");
                }
                return nVar;
            }
            ChangeDialer.Companion companion2 = ChangeDialer.Companion;
            component_name_tdialer = companion2.getCOMPONENT_NAME_TDIALER();
            k.l(component_name_tdialer, "ChangeDialer.COMPONENT_NAME_TDIALER");
            String component_name_oem = companion2.getCOMPONENT_NAME_OEM();
            k.l(component_name_oem, "ChangeDialer.COMPONENT_NAME_OEM");
            component_name_tdialer2 = component_name_oem;
            Iterator it = hotseatViewModel2.P.iterator();
            while (true) {
                if (it.hasNext()) {
                    iVar = (i) it.next();
                    boolean z2 = iVar instanceof fc.c;
                    ChangeDialer changeDialer = hotseatViewModel2.f7004q;
                    if (z2) {
                        changeDialer.saveNeedToChangeWorkspacePref(i10, displayType2);
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), null, null, new a1(hotseatViewModel2, i10, displayType2, continuation2), 3, null);
                    } else if (iVar instanceof fc.f) {
                        Set<IconItem> setKeySet = ((fc.f) iVar).f10981j.getChildren().keySet();
                        ArrayList arrayList = new ArrayList();
                        for (Object obj2 : setKeySet) {
                            if (obj2 instanceof AppItem) {
                                arrayList.add(obj2);
                            }
                        }
                        Iterator it2 = arrayList.iterator();
                        do {
                            if (!it2.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it2.next();
                        } while (!k.d(((AppItem) next).getComponent().getComponentName().flattenToShortString(), component_name_tdialer2));
                        if (!(next != null)) {
                            Iterator it3 = arrayList.iterator();
                            do {
                                if (!it3.hasNext()) {
                                    next2 = null;
                                    break;
                                }
                                next2 = it3.next();
                            } while (!k.d(((AppItem) next2).getComponent().getComponentName().flattenToShortString(), component_name_tdialer));
                            appItem = (AppItem) next2;
                            if (appItem != null) {
                                StringBuilder sbM = i4.e.m("changeDialer, ", component_name_tdialer, " -> ", component_name_tdialer2, " in ");
                                sbM.append(displayType2);
                                sbM.append(" hotseat folder");
                                LogTagBuildersKt.info(hotseatViewModel2, sbM.toString());
                                changeDialer.saveNeedToChangeWorkspacePref(i10, displayType2);
                                Iterator<T> it4 = hotseatViewModel2.f6994l.getHiddenAppList().iterator();
                                do {
                                    if (!it4.hasNext()) {
                                        next3 = null;
                                        break;
                                    }
                                    next3 = it4.next();
                                } while (!k.d(((ItemData) next3).getComponent(), component_name_tdialer2));
                                ItemData itemData = (ItemData) next3;
                                if (itemData == null || (component = itemData.getComponent()) == null) {
                                    break;
                                    break;
                                }
                                List listO = uh.a.O(new ComponentKey(component, itemData.getProfileId()));
                                HiddenType hiddenType = HiddenType.USER;
                                z0Var.f15447e = hotseatViewModel2;
                                z0Var.f15448h = displayType2;
                                z0Var.f15449i = component_name_tdialer2;
                                z0Var.f15450j = iVar;
                                z0Var.f15451k = appItem;
                                z0Var.f15452l = i10;
                                z0Var.f15455o = 1;
                                if (((dc.m) hotseatViewModel2.f6992k).o(hiddenType, listO, z0Var) == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                                str = component_name_tdialer2;
                            }
                        }
                        continuation2 = null;
                    } else {
                        continue;
                    }
                }
                return nVar;
            }
            honeyData = hotseatViewModel2.f6994l.getHoneyData(appItem.getId());
            if (honeyData != null) {
                honeyData.setComponent(component_name_tdialer2);
                appItem.setComponent(new ComponentKey(component_name_tdialer2, honeyData.getProfileId()));
                uh.a.o0(hotseatViewModel2.f6992k, iVar, hotseatViewModel2.L, 0, 12);
                j0(hotseatViewModel2, false, false, null, true, null, false, 55);
                iVarG = hotseatViewModel2.G(((fc.f) iVar).f10981j.getId());
                if (iVarG != null) {
                    hotseatViewModel2.A0.l(iVarG, null);
                }
                hotseatViewModel2.f6990j.updateBadgeDirectly(iVar);
            }
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel2), null, null, new b1(hotseatViewModel2, i10, iVar, appItem, component_name_tdialer2, displayType2, null), 3, null);
            return nVar;
        }
        if (i12 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        int i13 = z0Var.f15452l;
        AppItem appItem2 = z0Var.f15451k;
        i iVar2 = z0Var.f15450j;
        str = z0Var.f15449i;
        DisplayType displayType3 = z0Var.f15448h;
        HotseatViewModel hotseatViewModel3 = z0Var.f15447e;
        uh.a.l0(obj);
        appItem = appItem2;
        iVar = iVar2;
        displayType2 = displayType3;
        i10 = i13;
        hotseatViewModel2 = hotseatViewModel3;
        component_name_tdialer2 = str;
        honeyData = hotseatViewModel2.f6994l.getHoneyData(appItem.getId());
        if (honeyData != null) {
            honeyData.setComponent(component_name_tdialer2);
            appItem.setComponent(new ComponentKey(component_name_tdialer2, honeyData.getProfileId()));
            uh.a.o0(hotseatViewModel2.f6992k, iVar, hotseatViewModel2.L, 0, 12);
            j0(hotseatViewModel2, false, false, null, true, null, false, 55);
            iVarG = hotseatViewModel2.G(((fc.f) iVar).f10981j.getId());
            if (iVarG != null) {
                hotseatViewModel2.A0.l(iVarG, null);
            }
            hotseatViewModel2.f6990j.updateBadgeDirectly(iVar);
        }
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel2), null, null, new b1(hotseatViewModel2, i10, iVar, appItem, component_name_tdialer2, displayType2, null), 3, null);
        return nVar;
    }

    public final boolean A() {
        return this.P.size() < L();
    }

    public final boolean B() {
        WeakReference<Activity> activity;
        Activity activity2;
        if (this.f7019y.isDockedTaskbar().getValue().booleanValue()) {
            HoneySystemController.HoneyActivityData activityData = this.E.getActivityData();
            if (k.d((activityData == null || (activity = activityData.getActivity()) == null || (activity2 = activity.get()) == null) ? null : Boolean.valueOf(activity2.semIsResumed()), Boolean.TRUE)) {
                return true;
            }
        }
        return false;
    }

    public final PendingItem C() {
        return this.f6984e0;
    }

    public final boolean D() {
        StateFlow<Boolean> coverMainSync = this.f7008s.getCoverMainSync();
        return coverMainSync != null && coverMainSync.getValue().booleanValue();
    }

    public final int E() {
        PreferenceDataSource preferenceDataSource = this.f7012u;
        StateFlow<Integer> hotseatCountForCover = preferenceDataSource.getHotseatCountForCover();
        return hotseatCountForCover != null ? hotseatCountForCover.getValue().intValue() : preferenceDataSource.getHotseatCount().getValue().intValue();
    }

    public final DisplayType F() {
        DisplayType displayType;
        ItemGroupData honeyGroupData = this.f6994l.getHoneyGroupData(this.L);
        return (honeyGroupData == null || (displayType = honeyGroupData.getDisplayType()) == null) ? this.A.getCurrentDisplay() : displayType;
    }

    public final i G(int i6) {
        Object next;
        ArrayList arrayList = this.P;
        ArrayList arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next2 = it.next();
            if (((i) next2).b().getId() != -1) {
                arrayList2.add(next2);
            }
        }
        Iterator it2 = arrayList2.iterator();
        while (it2.hasNext()) {
            next = it2.next();
            if (((i) next).b().getId() == i6) {
                return (i) next;
            }
        }
        next = null;
        return (i) next;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object H(int i6, Continuation continuation) {
        t tVar;
        kotlin.jvm.internal.z zVar;
        if (continuation instanceof t) {
            tVar = (t) continuation;
            int i10 = tVar.f15405j;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                tVar.f15405j = i10 - Integer.MIN_VALUE;
            } else {
                tVar = new t(this, continuation);
            }
        } else {
            tVar = new t(this, continuation);
        }
        Object obj = tVar.f15403h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = tVar.f15405j;
        if (i11 == 0) {
            uh.a.l0(obj);
            kotlin.jvm.internal.z zVar2 = new kotlin.jvm.internal.z();
            Job jobLaunch$default = BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new u(zVar2, this, i6, null), 3, null);
            tVar.f15402e = zVar2;
            tVar.f15405j = 1;
            if (jobLaunch$default.join(tVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
            zVar = zVar2;
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            zVar = tVar.f15402e;
            uh.a.l0(obj);
        }
        return zVar.f16619e;
    }

    public final int I(kotlin.jvm.internal.e eVar) {
        ArrayList arrayList = new ArrayList(this.P);
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (eVar.c((i) obj)) {
                arrayList2.add(obj);
            }
        }
        return arrayList2.size();
    }

    public final ArrayList J() {
        return this.P;
    }

    public final StateFlow K() {
        return (StateFlow) this.f6985g0.getValue();
    }

    public final int L() {
        int i6 = jc.b.f15188a[F().ordinal()];
        PreferenceDataSource preferenceDataSource = this.f7012u;
        if (i6 == 1) {
            return (this.f7000o.isHomeOnlySpace() || !D()) ? E() : preferenceDataSource.getHotseatCount().getValue().intValue();
        }
        if (i6 == 2) {
            return preferenceDataSource.getHotseatCount().getValue().intValue();
        }
        throw new androidx.fragment.app.y();
    }

    public final void M() {
        Flow flowOnEach;
        Flow flowOnEach2;
        FlowKt.launchIn(FlowKt.onEach(((dc.m) this.f6992k).f8726z, new l0(this, null)), ViewModelKt.getViewModelScope(this));
        boolean zIsHomeOnlySpace = this.f7000o.isHomeOnlySpace();
        PreferenceDataSource preferenceDataSource = this.f7012u;
        if (!zIsHomeOnlySpace) {
            FlowKt.launchIn(FlowKt.onEach(preferenceDataSource.getAppsButton(), new e1(this, null)), ViewModelKt.getViewModelScope(this));
        }
        FlowKt.launchIn(FlowKt.onEach(this.f7010t.invoke(PairAppsItem.ACTION_ADD_PAIRAPP_SHORTCUT_LAUNCHER), new m0(this, null)), ViewModelKt.getViewModelScope(this));
        HoneySharedData honeySharedData = this.f7014v;
        MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "UpdateOMCItems");
        if (event != null && (flowOnEach2 = FlowKt.onEach(event, new k0(this, null))) != null) {
            FlowKt.launchIn(flowOnEach2, ViewModelKt.getViewModelScope(this));
        }
        FlowKt.launchIn(FlowKt.onEach(this.f7021z.getEvent(), new g0(this, null)), ViewModelKt.getViewModelScope(this));
        if (this.f7004q.isSupportChangeTDialer()) {
            MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "ChangeDialer");
            if (event2 != null && (flowOnEach = FlowKt.onEach(event2, new d0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach, ViewModelKt.getViewModelScope(this));
            }
            FlowKt.launchIn(FlowKt.onEach(this.f7006r.get(GlobalSettingKeys.INSTANCE.getDEFAULT_T_DIALER()), new e0(this, null)), ViewModelKt.getViewModelScope(this));
        }
        if (this.f6988i.isSupportChangeToSM()) {
            LogTagBuildersKt.info(this, "registerChangeMessageToSMReceiver");
            this.f6983e.registerReceiver(this.f6995l0, new IntentFilter(ChangeMessage.ACTION_REQ_HOTSEAT_CHANGE_TO_SM), ChangeMessage.PERMISSION_MESSAGE_CHANGED, null, 2);
        }
        FlowKt.launchIn(FlowKt.onEach(FlowKt.drop(preferenceDataSource.getHotseatCount(), 1), new i0(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(preferenceDataSource.getHomeUp().getIconView(), new j0(this, null)), ViewModelKt.getViewModelScope(this));
    }

    public final fc.f N(int i6, int i10) {
        fc.f fVar = new fc.f(this.f6996m.createFolderItem(i6, (916 & 2) != 0 ? -1 : 0, (916 & 4) != 0 ? null : null, (916 & 8) != 0 ? "" : null, (916 & 16) == 0 ? null : null, (916 & 32) != 0 ? 0 : 0, (916 & 64) != 0 ? new LinkedHashMap() : null, (916 & 128) != 0 ? UserHandleWrapper.INSTANCE.getMyUserId() : 0, (916 & 256) != 0 ? IconItemDataCreator.AnonymousClass1.INSTANCE : null, (916 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? IconItemDataCreator.C02722.INSTANCE : new q(this, 3)), i10);
        LogTagBuildersKt.info(this, "insertFolderItem() folder = " + fVar);
        ((dc.m) this.f6992k).h(this.L, fVar);
        return fVar;
    }

    public final boolean P() {
        return this.A.isCoverState(this.f7003p0);
    }

    public final boolean Q() {
        return this.X && this.f7019y.isDockedTaskbar().getValue().booleanValue();
    }

    public final boolean R() {
        Integer num;
        j jVar = this.W;
        GlobalSettingsDataSource globalSettingsDataSource = (GlobalSettingsDataSource) jVar.getValue();
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        Integer num2 = (Integer) globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()).getValue();
        return num2 != null && num2.intValue() == 1 && (num = (Integer) ((GlobalSettingsDataSource) jVar.getValue()).get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_HINT()).getValue()) != null && num.intValue() == 1 && Q();
    }

    public final boolean S() {
        MutableStateFlow state = HoneySharedDataKt.getState(this.f7014v, "TaskbarState");
        return state != null && ((Number) state.getValue()).intValue() == 1;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0068 A[Catch: SecurityException -> 0x0101, ActivityNotFoundException -> 0x0114, TRY_LEAVE, TryCatch #2 {ActivityNotFoundException -> 0x0114, SecurityException -> 0x0101, blocks: (B:3:0x0012, B:6:0x0018, B:8:0x0028, B:10:0x0035, B:25:0x00e9, B:27:0x00fb, B:11:0x0068, B:14:0x0070, B:15:0x00aa, B:17:0x00b3, B:20:0x00ba, B:22:0x00c0, B:24:0x00c6), top: B:33:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:14:0x0070 A[Catch: SecurityException -> 0x0101, ActivityNotFoundException -> 0x0114, TRY_ENTER, TryCatch #2 {ActivityNotFoundException -> 0x0114, SecurityException -> 0x0101, blocks: (B:3:0x0012, B:6:0x0018, B:8:0x0028, B:10:0x0035, B:25:0x00e9, B:27:0x00fb, B:11:0x0068, B:14:0x0070, B:15:0x00aa, B:17:0x00b3, B:20:0x00ba, B:22:0x00c0, B:24:0x00c6), top: B:33:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:15:0x00aa A[Catch: SecurityException -> 0x0101, ActivityNotFoundException -> 0x0114, TryCatch #2 {ActivityNotFoundException -> 0x0114, SecurityException -> 0x0101, blocks: (B:3:0x0012, B:6:0x0018, B:8:0x0028, B:10:0x0035, B:25:0x00e9, B:27:0x00fb, B:11:0x0068, B:14:0x0070, B:15:0x00aa, B:17:0x00b3, B:20:0x00ba, B:22:0x00c0, B:24:0x00c6), top: B:33:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:17:0x00b3 A[Catch: SecurityException -> 0x0101, ActivityNotFoundException -> 0x0114, TryCatch #2 {ActivityNotFoundException -> 0x0114, SecurityException -> 0x0101, blocks: (B:3:0x0012, B:6:0x0018, B:8:0x0028, B:10:0x0035, B:25:0x00e9, B:27:0x00fb, B:11:0x0068, B:14:0x0070, B:15:0x00aa, B:17:0x00b3, B:20:0x00ba, B:22:0x00c0, B:24:0x00c6), top: B:33:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:18:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:23:0x00c5  */
    /* JADX WARN: Instruction removed from duplicated block: B:14:0x0070, please report this as an issue */
    public final void T(View view, IconItem iconItem) {
        boolean z2;
        HoneyActionController honeyActionController;
        AppItem appItem;
        ComponentName componentName;
        ComponentKey component;
        cc.f fVar = this.f7017x;
        k.m(iconItem, ParserConstants.TAG_ITEM);
        k.m(view, "view");
        try {
            if (iconItem instanceof AppItem) {
                int runningTaskId = ((AppItem) iconItem).getRunningTaskId();
                fVar.getClass();
                if (!cc.f.e(runningTaskId) || fVar.d(((AppItem) iconItem).getRunningTaskId())) {
                    z2 = iconItem instanceof ShortcutItem;
                    honeyActionController = this.f6998n;
                    if (z2) {
                        LogTagBuildersKt.info(this, "itemClick(start ShortcutItem) - id=" + iconItem.getId() + ", component=" + ((ShortcutItem) iconItem).getIntent().getComponent());
                        um.f startActivity = honeyActionController.getStartActivity();
                        Context context = view.getContext();
                        k.l(context, "view.context");
                        startActivity.invoke(context, ((ShortcutItem) iconItem).getIntent(), iconItem);
                    } else {
                        int id2 = iconItem.getId();
                        if (iconItem instanceof AppItem) {
                            appItem = (AppItem) iconItem;
                        } else {
                            appItem = null;
                        }
                        if (appItem != null || (component = appItem.getComponent()) == null) {
                            componentName = null;
                        } else {
                            componentName = component.getComponentName();
                        }
                        LogTagBuildersKt.info(this, "itemClick(start) - id=" + id2 + ", component=" + componentName);
                        um.f startActivity2 = honeyActionController.getStartActivity();
                        Context context2 = view.getContext();
                        k.l(context2, "view.context");
                        startActivity2.invoke(context2, null, iconItem);
                    }
                } else {
                    LogTagBuildersKt.info(this, "itemClick(minimize) - id=" + iconItem.getId() + ", component=" + ((AppItem) iconItem).getComponent().getComponentName());
                    MultiWindowManagerWrapper.getInstance().minimizeTaskById(((AppItem) iconItem).getRunningTaskId());
                }
            } else {
                z2 = iconItem instanceof ShortcutItem;
                honeyActionController = this.f6998n;
                if (z2) {
                    LogTagBuildersKt.info(this, "itemClick(start ShortcutItem) - id=" + iconItem.getId() + ", component=" + ((ShortcutItem) iconItem).getIntent().getComponent());
                    um.f startActivity3 = honeyActionController.getStartActivity();
                    Context context3 = view.getContext();
                    k.l(context3, "view.context");
                    startActivity3.invoke(context3, ((ShortcutItem) iconItem).getIntent(), iconItem);
                } else {
                    int id3 = iconItem.getId();
                    if (iconItem instanceof AppItem) {
                        appItem = (AppItem) iconItem;
                    } else {
                        appItem = null;
                    }
                    if (appItem != null) {
                        componentName = null;
                    } else {
                        componentName = null;
                    }
                    LogTagBuildersKt.info(this, "itemClick(start) - id=" + id3 + ", component=" + componentName);
                    um.f startActivity4 = honeyActionController.getStartActivity();
                    Context context4 = view.getContext();
                    k.l(context4, "view.context");
                    startActivity4.invoke(context4, null, iconItem);
                }
            }
            if (this.f7019y.isDockedTaskbar().getValue().booleanValue()) {
                return;
            }
            this.J.taskbarPerformed();
        } catch (ActivityNotFoundException unused) {
            LogTagBuildersKt.info(this, "PackageUtils: Activity Not Found");
        } catch (SecurityException e3) {
            LogTagBuildersKt.errorInfo(this, "SecurityException when launching activity: " + e3);
        }
    }

    public final Job V() {
        return BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new r0(this, null), 3, null);
    }

    /* JADX WARN: Code duplicated, block: B:50:0x018f  */
    /* JADX WARN: Code duplicated, block: B:69:0x01e5  */
    public final void W(ActivityResultInfo activityResultInfo) {
        ShortcutItem shortcutItem;
        ShortcutItem shortcutItem2;
        boolean z2;
        ShortcutInfo shortcutInfo;
        k.m(activityResultInfo, "activityResult");
        int requestCode = activityResultInfo.getRequestCode();
        int resultCode = activityResultInfo.getResultCode();
        PendingItem pendingItem = this.f6984e0;
        StringBuilder sbS = android.support.v4.media.e.s("Activity result received  requestCode : ", requestCode, ", resultCode : ", resultCode, ", configWaitingItem : ");
        sbS.append(pendingItem);
        LogTagBuildersKt.info(this, sbS.toString());
        if (activityResultInfo.getRequestCode() == 3) {
            int resultCode2 = activityResultInfo.getResultCode();
            if (resultCode2 == -1) {
                PendingItem pendingItem2 = this.f6984e0;
                if (pendingItem2 != null) {
                    PendingItem pendingItemCopy = PendingItem.Companion.copy(pendingItem2);
                    Intent data = activityResultInfo.getData();
                    k.j(data);
                    k.k(pendingItemCopy, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem");
                    if (pendingItemCopy.isShortcut()) {
                        Parcelable parcelableExtra = data.getParcelableExtra("android.content.pm.extra.PIN_ITEM_REQUEST");
                        LauncherApps.PinItemRequest pinItemRequest = parcelableExtra instanceof LauncherApps.PinItemRequest ? (LauncherApps.PinItemRequest) parcelableExtra : null;
                        Context context = this.f6983e;
                        if (pinItemRequest == null || (shortcutInfo = pinItemRequest.getShortcutInfo()) == null) {
                            shortcutItem = null;
                        } else {
                            CharSequence shortLabel = shortcutInfo.getShortLabel();
                            Intent intent = ShortcutKey.Companion.getIntent(shortcutInfo);
                            UserHandle userHandle = shortcutInfo.getUserHandle();
                            Resources resources = context.getResources();
                            PackageManager packageManager = context.getPackageManager();
                            LauncherApps launcherApps = (LauncherApps) context.getSystemService(LauncherApps.class);
                            IconBaseInfo iconBaseInfo = IconBaseInfo.INSTANCE;
                            Drawable drawableSemGetDrawableForIconTray = packageManager.semGetDrawableForIconTray(launcherApps.getShortcutIconDrawable(shortcutInfo, iconBaseInfo.getIconDensity()), 16);
                            k.l(drawableSemGetDrawableForIconTray, "context.packageManager.s…QUIRCLE\n                )");
                            BitmapDrawable bitmapDrawable = new BitmapDrawable(resources, k9.a.v0(drawableSemGetDrawableForIconTray, iconBaseInfo.getRequiredIconSize(), iconBaseInfo.getRequiredIconSize(), 4));
                            this.G.addShortcutInfo(shortcutInfo);
                            pinItemRequest.accept();
                            String uri = intent.toUri(0);
                            k.l(uri, "intent.toUri(0)");
                            k.l(userHandle, "userHandle");
                            shortcutItem = new ShortcutItem(-1, new MutableLiveData(bitmapDrawable), new MutableLiveData(shortLabel), null, null, null, null, null, null, null, null, null, null, uri, userHandle, shortcutInfo.getExtras(), 8184, null);
                        }
                        int i6 = 1;
                        if (shortcutItem == null) {
                            Intent intent2 = (Intent) data.getParcelableExtra("android.intent.extra.shortcut.INTENT", Intent.class);
                            String stringExtra = data.getStringExtra("android.intent.extra.shortcut.NAME");
                            if (intent2 != null && stringExtra != null) {
                                ResolveInfo resolveInfoResolveActivity = context.getPackageManager().resolveActivity(intent2, 0);
                                if (resolveInfoResolveActivity == null) {
                                    z2 = false;
                                } else {
                                    ActivityInfo activityInfo = resolveInfoResolveActivity.activityInfo;
                                    String str = activityInfo.permission;
                                    String str2 = activityInfo.packageName;
                                    if (k.d("android.intent.action.CHOOSER", intent2.getAction())) {
                                        LogTagBuildersKt.errorInfo(this, "Can't add legacy shortcut: chooser shortcut is not valid");
                                    } else if (!resolveInfoResolveActivity.activityInfo.exported) {
                                        LogTagBuildersKt.errorInfo(this, "Can't add legacy shortcut: exported is false");
                                    } else if (TextUtils.isEmpty(str2)) {
                                        LogTagBuildersKt.errorInfo(this, "Can't add legacy shortcut: packageName is empty");
                                    } else if (TextUtils.isEmpty(str)) {
                                        z2 = true;
                                    } else if (context.getPackageManager().checkPermission(str, str2) != 0) {
                                        LogTagBuildersKt.errorInfo(this, "Can't add legacy shortcut: permission is not granted");
                                    } else if (TextUtils.isEmpty(AppOpsManager.permissionToOp(str))) {
                                        z2 = true;
                                    } else {
                                        try {
                                            z2 = context.getPackageManager().getApplicationInfo(resolveInfoResolveActivity.activityInfo.packageName, 0).targetSdkVersion >= 23;
                                            if (!z2) {
                                                LogTagBuildersKt.errorInfo(this, "Can't add legacy shortcut: targetSdkVersion is low");
                                            }
                                        } catch (PackageManager.NameNotFoundException unused) {
                                            LogTagBuildersKt.errorInfo(this, "Can't add legacy shortcut: name not found");
                                            z2 = false;
                                        }
                                    }
                                    z2 = false;
                                }
                                if (z2) {
                                    Bitmap bitmapV0 = (Bitmap) data.getParcelableExtra("android.intent.extra.shortcut.ICON", Bitmap.class);
                                    if (bitmapV0 == null) {
                                        LauncherActivityInfo activityInfo2 = pendingItemCopy.getActivityInfo();
                                        if (activityInfo2 != null) {
                                            IconBaseInfo iconBaseInfo2 = IconBaseInfo.INSTANCE;
                                            Drawable drawableSemGetBadgedIconForIconTray = activityInfo2.semGetBadgedIconForIconTray(iconBaseInfo2.getIconDensity());
                                            if (drawableSemGetBadgedIconForIconTray != null) {
                                                bitmapV0 = k9.a.v0(drawableSemGetBadgedIconForIconTray, iconBaseInfo2.getRequiredIconSize(), iconBaseInfo2.getRequiredIconSize(), 4);
                                            } else {
                                                bitmapV0 = null;
                                            }
                                        } else {
                                            bitmapV0 = null;
                                        }
                                    }
                                    String uri2 = intent2.toUri(0);
                                    k.l(uri2, "intent.toUri(0)");
                                    shortcutItem2 = new ShortcutItem(-1, new MutableLiveData(new BitmapDrawable(context.getResources(), bitmapV0)), new MutableLiveData(stringExtra), null, null, null, null, null, null, null, null, null, null, uri2, pendingItemCopy.getUser(), null, 40952, null);
                                }
                            }
                            shortcutItem = null;
                            shortcutItem2 = shortcutItem;
                        } else {
                            shortcutItem2 = shortcutItem;
                        }
                        if (shortcutItem2 != null) {
                            if (pendingItemCopy.getFolderTargetView() != null) {
                                e eVar = this.f7007r0;
                                if (eVar == null) {
                                    k.Z("shortcutFolderDropRunnable");
                                    throw null;
                                }
                                View folderTargetView = pendingItemCopy.getFolderTargetView();
                                k.k(folderTargetView, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                                ArrayList arrayList = new ArrayList();
                                View folderTargetView2 = pendingItemCopy.getFolderTargetView();
                                k.j(folderTargetView2);
                                arrayList.add(new DragItem(folderTargetView2, shortcutItem2, null, null, 0, 28, null));
                                eVar.invoke((IconView) folderTargetView, arrayList);
                            } else {
                                PendingItem pendingItem3 = this.f6984e0;
                                if (pendingItem3 != null) {
                                    i iVarY = y(pendingItem3.getCellX(), shortcutItem2);
                                    t(iVarY.c(), iVarY);
                                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new y0(this, new jc.c(this, i6), null), 3, null);
                                }
                            }
                        }
                    }
                }
            } else if (resultCode2 == 0 && this.f6984e0 != null) {
                LogTagBuildersKt.info(this, "clearPendingItem()");
                j0(this, true, false, null, true, null, false, 54);
                this.f6984e0 = null;
            }
            this.f6984e0 = null;
        }
    }

    public final void X() {
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new y0(this, new jc.c(this, 5), null), 3, null);
    }

    public final void Y() {
        ArrayList arrayList = this.P;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            Boolean value = ((i) obj).b().getDrag().getValue();
            if (value == null ? false : value.booleanValue()) {
                arrayList2.add(obj);
            }
        }
        Iterator it = arrayList2.iterator();
        while (it.hasNext()) {
            arrayList.remove((i) it.next());
        }
    }

    public final void a0(List list) {
        Object next;
        k.m(list, "baseItems");
        LogTagBuildersKt.info(this, "removeFromHome it = " + list);
        ArrayList arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            BaseItem baseItem = (BaseItem) it.next();
            ArrayList arrayList2 = this.P;
            Iterator it2 = arrayList2.iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
            } while (!(((i) next).b().getId() == baseItem.getId()));
            i iVar = (i) next;
            if (iVar != null) {
                HoneyScreenManager honeyScreenManager = this.w;
                if (honeyScreenManager.isOpenFolderMode() && (baseItem instanceof FolderItem)) {
                    if (honeyScreenManager.getCurrentHoneyScreen() == HoneyScreen.Name.APPS) {
                        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.w, AppScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
                    } else {
                        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.w, HomeScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
                    }
                }
                arrayList2.remove(iVar);
                ((dc.m) this.f6992k).a(iVar, "removeFromHome");
                if (iVar instanceof fc.c) {
                    V();
                }
                arrayList.add(baseItem);
                c0(baseItem);
            }
        }
        if (!arrayList.isEmpty()) {
            this.A0.f(arrayList, new jc.c(this, 6));
        }
    }

    public final void b0() {
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new c1(this, null), 3, null);
    }

    public final void c0(BaseItem baseItem) {
        k.m(baseItem, ParserConstants.TAG_ITEM);
        if (baseItem instanceof AppItem) {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new d1(baseItem, this, null), 3, null);
        }
    }

    public final void d0(ArrayList arrayList) {
        if (this.f7019y.isDockedTaskbar().getValue().booleanValue()) {
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                i iVar = (i) it.next();
                iVar.f10987e = true;
                iVar.f10989i = true;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0072  */
    public final void e0(m mVar) {
        this.f6987h0 = mVar;
        if (mVar != null) {
            if (this.f7019y.isDockedTaskbar().getValue().booleanValue()) {
                mVar.f11011i.setHideLabel(true);
            } else {
                ModelFeature.Companion companion = ModelFeature.Companion;
                if (companion.isTabletModel() || (companion.isFoldModel() && this.A.isMainState(this.f7003p0))) {
                    mVar.f11011i.setHideLabel(true);
                } else {
                    boolean z2 = mVar.f11003a.getResources().getConfiguration().orientation == 2;
                    mVar.f11011i.setHideLabel(!z2);
                    if (z2) {
                        HomeUpDataSource.IconViewData value = this.f7012u.getHomeUp().getIconView().getValue();
                        mVar.f11011i.setHideLabel(value.getHideLabel() || !value.getShowHomeLabel());
                    }
                }
            }
            WhiteBgColorUpdater whiteBgColorUpdater = this.whiteBgColorUpdater;
            if (whiteBgColorUpdater == null) {
                k.Z("whiteBgColorUpdater");
                throw null;
            }
            whiteBgColorUpdater.changeWhiteBgTextColor(mVar.f11011i, 1);
            Map mapQ0 = zn.a.q0(nm.u.t0(new f(HomeScreen.Select.INSTANCE, Float.valueOf((mVar.f11010h.h() * 0.06999999f) / 2))), c0.f15202i);
            this.f7022z0 = mapQ0;
            this.f7018x0.setValue(nm.u.s0(mapQ0, this.f6999n0));
        }
        ((MutableStateFlow) this.f0.getValue()).setValue(this.f6987h0);
    }

    public final void f0(PendingItem pendingItem) {
        k.m(pendingItem, "pendingItem");
        Intent intent = new Intent("android.intent.action.CREATE_SHORTCUT");
        intent.setComponent(pendingItem.getComponentName());
        pendingItem.setIntent(intent);
        this.f6984e0 = pendingItem;
        um.c cVar = this.f7005q0;
        if (cVar != null) {
            cVar.invoke(intent);
        } else {
            k.Z("shortcutConfigurationRunnable");
            throw null;
        }
    }

    public final void g0(boolean z2, boolean z3) {
        ArrayList arrayList = this.P;
        if (z2) {
            if (arrayList.size() == L()) {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new f1(this, ((i) arrayList.remove(arrayList.size() - 1)).b(), null), 3, null);
            }
            AppsButtonItem appsButtonItem = new AppsButtonItem(0, null, null, null, null, null, null, null, null, null, null, null, null, 8191, null);
            appsButtonItem.getLabel().setValue(this.f6983e.getResources().getString(R.string.apps_button_label));
            t(-1, new fc.d(appsButtonItem, z()));
        } else {
            arrayList.removeIf(new com.honeyspace.ui.common.widget.d(12, c0.f15203j));
        }
        if (z3) {
            return;
        }
        j0(this, true, true, null, true, null, false, 52);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.M;
    }

    public final void h0(int i6, BaseItem baseItem, boolean z2, boolean z3) {
        ArrayList arrayList = this.P;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            Boolean value = ((i) obj).b().getDrag().getValue();
            if (value == null ? false : value.booleanValue()) {
                arrayList2.add(obj);
            }
        }
        Iterator it = arrayList2.iterator();
        while (it.hasNext()) {
            arrayList.remove((i) it.next());
        }
        if (i6 == -1) {
            j0(this, true, false, null, false, null, false, 62);
            return;
        }
        if (baseItem != null) {
            i iVarG = G(baseItem.getId());
            if (iVarG == null) {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new g1(this, baseItem, i6, z2, z3, null), 3, null);
                return;
            }
            t(i6, iVarG);
            iVarG.b().getDrag().setValue(Boolean.TRUE);
            j0(this, true, false, null, false, null, false, 62);
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object i0(AppItem appItem, Continuation continuation) {
        h1 h1Var;
        if (continuation instanceof h1) {
            h1Var = (h1) continuation;
            int i6 = h1Var.f15283k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                h1Var.f15283k = i6 - Integer.MIN_VALUE;
            } else {
                h1Var = new h1(this, continuation);
            }
        } else {
            h1Var = new h1(this, continuation);
        }
        Object appIconAndLabel = h1Var.f15281i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = h1Var.f15283k;
        if (i10 == 0) {
            uh.a.l0(appIconAndLabel);
            IconSource iconSource = this.f6986h.getIconSource();
            ComponentKey component = appItem.getComponent();
            h1Var.f15279e = this;
            h1Var.f15280h = appItem;
            h1Var.f15283k = 1;
            appIconAndLabel = iconSource.getAppIconAndLabel(component, h1Var);
            if (appIconAndLabel == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            appItem = h1Var.f15280h;
            this = h1Var.f15279e;
            uh.a.l0(appIconAndLabel);
        }
        IconAndLabel iconAndLabel = (IconAndLabel) appIconAndLabel;
        if (iconAndLabel != null) {
            appItem.updateIconAndLabel(this.f6983e, iconAndLabel);
        }
        return n.f17980a;
    }

    public final void k0(float f10, boolean z2) {
        if (!z2) {
            f10 = 1 - f10;
        }
        this.f7015v0.setValue(Float.valueOf(1.0f - (0.06999999f * f10)));
        this.f7018x0.setValue(Float.valueOf(((Number) nm.u.s0(this.f7022z0, HomeScreen.Select.INSTANCE)).floatValue() * f10));
    }

    @Override // androidx.lifecycle.ViewModel
    public final void onCleared() {
        super.onCleared();
        if (this.f6988i.isSupportChangeToSM()) {
            try {
                LogTagBuildersKt.info(this, "unRegisterChangeMessageToSMReceiver");
                this.f6983e.unregisterReceiver(this.f6995l0);
            } catch (IllegalArgumentException e3) {
                LogTagBuildersKt.info(this, "The receiver is not registered " + e3);
            }
        }
    }

    public final void q(String str) {
        if (ModelFeature.Companion.isFoldModel()) {
            ArrayList arrayList = this.P;
            ArrayList arrayList2 = new ArrayList();
            for (Object obj : arrayList) {
                if (obj instanceof fc.f) {
                    arrayList2.add(obj);
                }
            }
            if (!arrayList2.isEmpty()) {
                return;
            }
            this.f7009s0.invoke(str);
        }
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0071  */
    /* JADX WARN: Code duplicated, block: B:25:0x007e  */
    /* JADX WARN: Code duplicated, block: B:26:0x0089  */
    /* JADX WARN: Code duplicated, block: B:29:0x00a7 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:30:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:33:0x00de A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:32:0x00dc -> B:34:0x00df). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object r(com.honeyspace.sdk.source.entity.AddFolderItemEventData r20, kotlin.coroutines.Continuation r21) {
        /*
            Method dump skipped, instruction units count: 264
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel.r(com.honeyspace.sdk.source.entity.AddFolderItemEventData, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:119:0x025a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:79:0x0218  */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Code duplicated, block: B:81:0x0231  */
    /* JADX WARN: Code duplicated, block: B:84:0x0249  */
    /* JADX WARN: Code duplicated, block: B:90:0x0263  */
    /* JADX WARN: Code duplicated, block: B:93:0x0292 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:94:0x0293  */
    /* JADX WARN: Code duplicated, block: B:97:0x02d3 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:98:0x02d4  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:50:0x0132 -> B:100:0x02f4). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:59:0x019d -> B:100:0x02f4). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:76:0x020e -> B:77:0x0212). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:98:0x02d4 -> B:99:0x02dc). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object s(com.honeyspace.sdk.source.entity.AddFolderItemEventData r26, kotlin.coroutines.Continuation r27) {
        /*
            Method dump skipped, instruction units count: 870
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel.s(com.honeyspace.sdk.source.entity.AddFolderItemEventData, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public final void t(int i6, i iVar) {
        if (this.f7019y.isDockedTaskbar().getValue().booleanValue()) {
            iVar.f10987e = true;
            iVar.f10989i = true;
        }
        ArrayList arrayList = this.P;
        if (i6 == -1) {
            arrayList.add(iVar);
        } else {
            arrayList.add(i6, iVar);
        }
    }

    public final int u(int i6, List list, boolean z2, boolean z3) {
        i iVarG = G(i6);
        if (iVarG == null) {
            return -1;
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            BaseItem baseItem = (BaseItem) it.next();
            LogTagBuildersKt.info(this, "addToExistFolder source:" + baseItem + "  targetId:" + i6);
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new h(iVarG, baseItem, z2, z3, null), 3, null);
            this.P.removeIf(new com.honeyspace.ui.common.widget.d(11, new ma.k(baseItem, 4)));
        }
        return iVarG.b().getId();
    }

    public final void v() {
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new jc.m(this, null), 3, null);
    }

    public final void w(View view) {
        k.m(view, "view");
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new jc.n(this, view, null), 3, null);
    }

    public final void x(List list) {
        k.m(list, "selectItemList");
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new jc.o(this, list, null), 3, null);
    }

    public final i y(int i6, ShortcutItem shortcutItem) {
        int newHoneyId = ((dc.m) this.f6992k).f8710i.getNewHoneyId();
        shortcutItem.updateIconState(this.G, this.f6986h, this.K);
        return shortcutItem.isDeepShortcut() ? new fc.e(shortcutItem.copy((65534 & 1) != 0 ? shortcutItem.getId() : newHoneyId, (65534 & 2) != 0 ? shortcutItem.getIcon() : null, (65534 & 4) != 0 ? shortcutItem.getLabel() : null, (65534 & 8) != 0 ? shortcutItem.getContrastWord() : null, (65534 & 16) != 0 ? shortcutItem.getBadgeCount() : null, (65534 & 32) != 0 ? shortcutItem.getBadgeType() : null, (65534 & 64) != 0 ? shortcutItem.getStyle() : null, (65534 & 128) != 0 ? shortcutItem.getSupplier() : null, (65534 & 256) != 0 ? shortcutItem.getIconState() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? shortcutItem.getDrag() : null, (65534 & 1024) != 0 ? shortcutItem.getMultiSelectMode() : null, (65534 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? shortcutItem.getShowMinusButton() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? shortcutItem.getIconBySoftwareConfig() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? shortcutItem._intent : null, (65534 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? shortcutItem.user : null, (65534 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? shortcutItem.bundle : null), i6) : new fc.h(shortcutItem.copy((65534 & 1) != 0 ? shortcutItem.getId() : newHoneyId, (65534 & 2) != 0 ? shortcutItem.getIcon() : null, (65534 & 4) != 0 ? shortcutItem.getLabel() : null, (65534 & 8) != 0 ? shortcutItem.getContrastWord() : null, (65534 & 16) != 0 ? shortcutItem.getBadgeCount() : null, (65534 & 32) != 0 ? shortcutItem.getBadgeType() : null, (65534 & 64) != 0 ? shortcutItem.getStyle() : null, (65534 & 128) != 0 ? shortcutItem.getSupplier() : null, (65534 & 256) != 0 ? shortcutItem.getIconState() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? shortcutItem.getDrag() : null, (65534 & 1024) != 0 ? shortcutItem.getMultiSelectMode() : null, (65534 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? shortcutItem.getShowMinusButton() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? shortcutItem.getIconBySoftwareConfig() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? shortcutItem._intent : null, (65534 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? shortcutItem.user : null, (65534 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? shortcutItem.bundle : null), i6);
    }

    public final int z() {
        int iMin;
        int iL;
        boolean zIsCoverState = this.A.isCoverState(this.f7003p0);
        ArrayList arrayList = this.P;
        if (!zIsCoverState || this.X ? (iMin = Integer.min(L(), arrayList.size()) - 1) > (iL = L() - 1) : (iMin = Integer.min(E(), arrayList.size()) - 1) > (iL = E() - 1)) {
            iMin = iL;
        }
        if (iMin < 0) {
            return 0;
        }
        return iMin;
    }
}
