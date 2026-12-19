package com.honeyspace.ui.honeypots.workspace.viewmodel;

import android.app.AppOpsManager;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ShortcutInfo;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcelable;
import android.os.UserHandle;
import android.text.TextUtils;
import android.util.ArrayMap;
import android.util.SparseIntArray;
import android.view.View;
import android.widget.Toast;
import androidx.databinding.ObservableArrayList;
import androidx.databinding.ObservableInt;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.di.HoneySpaceType;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.postposition.WorkspacePostPositionOperator;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.IconBaseInfo;
import com.honeyspace.common.utils.SparseArrayExtension;
import com.honeyspace.sdk.ActivityResultInfo;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.PostPositionDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.PostPositionFrontHomeData;
import com.honeyspace.sdk.database.entity.PostPositionHomeData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.ExternalMethodEventSource;
import com.honeyspace.sdk.source.GamePackageSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.InstallSessionSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.sdk.source.entity.PackageKey;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import com.honeyspace.sdk.source.entity.SpannableItem;
import com.honeyspace.sdk.source.entity.StackedWidgetItem;
import com.honeyspace.sdk.source.entity.WidgetItem;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.CellAndSpan;
import com.honeyspace.ui.common.GridOccupancy;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.common.SPayHandler;
import com.honeyspace.ui.common.animation.SpringAnimationBuilder;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.ChangeDialer;
import com.honeyspace.ui.common.model.ContainerDataRetriever;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.model.ItemDataExtensionKt;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.common.model.StkOperator;
import com.honeyspace.ui.common.pagereorder.PageReorder;
import com.honeyspace.ui.common.trace.TraceUtils;
import com.honeyspace.ui.common.util.InterpolatorUtil;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHost;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolder;
import com.honeyspace.ui.common.widget.ResizableFrameHolder;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.samsung.android.gtscell.data.FieldName;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import f.h0;
import f9.y1;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import javax.inject.Inject;
import jc.q1;
import jf.d;
import jf.q;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.channels.BufferOverflow;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import lf.a0;
import lf.b0;
import lf.c0;
import lf.e0;
import lf.f0;
import lf.i0;
import lf.r;
import lf.s;
import lf.x;
import mf.b;
import mm.j;
import nm.o;
import of.f1;
import pf.a;
import pf.a1;
import pf.b1;
import pf.b2;
import pf.c2;
import pf.d2;
import pf.e1;
import pf.e2;
import pf.g0;
import pf.g2;
import pf.h1;
import pf.h2;
import pf.i1;
import pf.j0;
import pf.k;
import pf.k2;
import pf.l0;
import pf.l2;
import pf.m;
import pf.m2;
import pf.n;
import pf.o0;
import pf.p0;
import pf.q0;
import pf.r0;
import pf.s0;
import pf.s1;
import pf.t0;
import pf.t1;
import pf.u;
import pf.u0;
import pf.v;
import pf.v0;
import pf.w;
import pf.w1;
import pf.x0;
import pf.x1;
import pf.y;
import pf.y0;
import pf.z;
import s9.d0;
import um.c;
import um.e;
import um.f;

/* JADX INFO: loaded from: classes2.dex */
public final class WorkspaceViewModel extends ViewModel implements LogTag {
    public final AppItemCreator A;
    public final MutableStateFlow A0;
    public final h0 A1;
    public final DeviceStatusSource B;
    public final MutableStateFlow B0;
    public final HoneySpaceType B1;
    public final ResizableFrameHolder C;
    public Map C0;
    public final MutableLiveData C1;
    public final HoneySpacePackageSource D;
    public final MutableStateFlow D0;
    public final MutableLiveData D1;
    public final CoverSyncHelper E;
    public final MutableStateFlow E0;
    public a E1;
    public final HoneySystemController F;
    public final MutableLiveData F0;
    public final MutableSharedFlow F1;
    public final InstallSessionSource G;
    public final MutableLiveData G0;
    public final MutableSharedFlow G1;
    public final StkOperator H;
    public final MutableStateFlow H0;
    public PageReorder H1;
    public final ChangeDialer I;
    public final MutableStateFlow I0;
    public float I1;
    public final CoroutineDispatcher J;
    public final MutableStateFlow J0;
    public float J1;
    public final GamePackageSource K;
    public final MutableStateFlow K0;
    public Point K1;
    public final AppTimerDataSource L;
    public final MutableStateFlow L0;
    public boolean L1;
    public final String M;
    public final MutableStateFlow M0;
    public HoneyState M1;
    public final HoneyAppWidgetHost N;
    public final MutableStateFlow N0;
    public HoneyState N1;
    public int O;
    public final MutableStateFlow O0;
    public final t1 O1;
    public boolean P;
    public Map P0;
    public final s1 P1;
    public boolean Q;
    public final MutableLiveData Q0;
    public um.a Q1;
    public final ArrayList R;
    public final MutableLiveData R0;
    public um.a R1;
    public Job S;
    public final MutableSharedFlow S0;
    public f S1;
    public c T;
    public final SharedFlow T0;
    public n T1;
    public um.a U;
    public final MutableSharedFlow U0;
    public final boolean U1;
    public final j V;
    public final SharedFlow V0;
    public final HashMap V1;
    public final j W;
    public final ArrayList W0;
    public final SpringAnimationBuilder W1;
    public s X;
    public final ObservableArrayList X0;
    public boolean X1;
    public float Y;
    public final ObservableArrayList Y0;
    public final ArrayList Y1;
    public float Z;
    public final ObservableArrayList Z0;
    public m Z1;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public float f7568a0;

    /* JADX INFO: renamed from: a1, reason: collision with root package name */
    public final ObservableArrayList f7569a1;

    /* JADX INFO: renamed from: a2, reason: collision with root package name */
    public d2 f7570a2;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public float f7571b0;

    /* JADX INFO: renamed from: b1, reason: collision with root package name */
    public final ObservableArrayList f7572b1;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public HashMap f7573c0;

    /* JADX INFO: renamed from: c1, reason: collision with root package name */
    public final ObservableArrayList f7574c1;

    @Inject
    public ClipDataHelper clipDataHelper;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final MutableLiveData f7575d0;

    /* JADX INFO: renamed from: d1, reason: collision with root package name */
    public final MutableLiveData f7576d1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f7577e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public final ObservableArrayList f7578e0;

    /* JADX INFO: renamed from: e1, reason: collision with root package name */
    public final MutableLiveData f7579e1;
    public final ObservableArrayList f0;

    /* JADX INFO: renamed from: f1, reason: collision with root package name */
    public final ObservableInt f7580f1;

    @Inject
    public FolderStyle folderStyle;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final MutableStateFlow f7581g0;

    /* JADX INFO: renamed from: g1, reason: collision with root package name */
    public final ObservableInt f7582g1;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final a0 f7583h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public final MutableStateFlow f7584h0;
    public boolean h1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneySystemSource f7585i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public final ArrayList f7586i0;

    /* JADX INFO: renamed from: i1, reason: collision with root package name */
    public um.a f7587i1;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final b f7588j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public final MutableStateFlow f7589j0;

    /* JADX INFO: renamed from: j1, reason: collision with root package name */
    public of.b f7590j1;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final PackageEventOperator f7591k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final MutableStateFlow f7592k0;

    /* JADX INFO: renamed from: k1, reason: collision with root package name */
    public final ArrayList f7593k1;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final BroadcastDispatcher f7594l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final MutableLiveData f7595l0;

    /* JADX INFO: renamed from: l1, reason: collision with root package name */
    public int f7596l1;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final CoroutineDispatcher f7597m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public final MutableLiveData f7598m0;

    /* JADX INFO: renamed from: m1, reason: collision with root package name */
    public i0 f7599m1;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final HoneySharedData f7600n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public final MutableStateFlow f7601n0;

    /* JADX INFO: renamed from: n1, reason: collision with root package name */
    public i0 f7602n1;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final HoneySpaceInfo f7603o;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public final MutableStateFlow f7604o0;

    /* JADX INFO: renamed from: o1, reason: collision with root package name */
    public PendingItem f7605o1;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ContainerDataRetriever f7606p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public int f7607p0;

    /* JADX INFO: renamed from: p1, reason: collision with root package name */
    public i0 f7608p1;

    @Inject
    public SPayHandler payHandler;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final PreferenceDataSource f7609q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public int f7610q0;

    /* JADX INFO: renamed from: q1, reason: collision with root package name */
    public boolean f7611q1;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final CommonSettingsDataSource f7612r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public final MutableStateFlow f7613r0;

    /* JADX INFO: renamed from: r1, reason: collision with root package name */
    public e f7614r1;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final IconItemDataCreator f7615s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public final MutableStateFlow f7616s0;

    /* JADX INFO: renamed from: s1, reason: collision with root package name */
    public c f7617s1;

    @Inject
    public k saLoggingHelper;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final HoneyDataSource f7618t;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public final MutableStateFlow f7619t0;

    /* JADX INFO: renamed from: t1, reason: collision with root package name */
    public e f7620t1;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final WorkspacePostPositionOperator f7621u;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public final MutableStateFlow f7622u0;
    public e u1;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final PostPositionDataSource f7623v;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public final MutableStateFlow f7624v0;

    /* JADX INFO: renamed from: v1, reason: collision with root package name */
    public c f7625v1;
    public final ShortcutDataSource w;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public final MutableStateFlow f7626w0;

    /* JADX INFO: renamed from: w1, reason: collision with root package name */
    public f f7627w1;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final HoneyScreenManager f7628x;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public final MutableStateFlow f7629x0;

    /* JADX INFO: renamed from: x1, reason: collision with root package name */
    public c f7630x1;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final ExternalMethodEventSource f7631y;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public final MutableStateFlow f7632y0;

    /* JADX INFO: renamed from: y1, reason: collision with root package name */
    public um.a f7633y1;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final MinusOnePageUtils f7634z;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public Map f7635z0;

    /* JADX INFO: renamed from: z1, reason: collision with root package name */
    public um.a f7636z1;

    @Inject
    public WorkspaceViewModel(@ApplicationContext Context context, a0 a0Var, HoneySystemSource honeySystemSource, b bVar, PackageEventOperator<i0> packageEventOperator, BroadcastDispatcher broadcastDispatcher, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, HoneySharedData honeySharedData, HoneySpaceInfo honeySpaceInfo, ContainerDataRetriever containerDataRetriever, PreferenceDataSource preferenceDataSource, CommonSettingsDataSource commonSettingsDataSource, IconItemDataCreator iconItemDataCreator, HoneyDataSource honeyDataSource, HoneyAppWidgetHostHolder honeyAppWidgetHostHolder, WorkspacePostPositionOperator workspacePostPositionOperator, PostPositionDataSource postPositionDataSource, ShortcutDataSource shortcutDataSource, HoneyScreenManager honeyScreenManager, ExternalMethodEventSource externalMethodEventSource, MinusOnePageUtils minusOnePageUtils, AppItemCreator appItemCreator, DeviceStatusSource deviceStatusSource, ResizableFrameHolder resizableFrameHolder, HoneySpacePackageSource honeySpacePackageSource, CoverSyncHelper coverSyncHelper, HoneySystemController honeySystemController, InstallSessionSource installSessionSource, StkOperator stkOperator, WidgetSizeUtil widgetSizeUtil, SALogging sALogging, ChangeDialer changeDialer, CoroutineDispatcher coroutineDispatcher3, GamePackageSource gamePackageSource, AppTimerDataSource appTimerDataSource) {
        gi.k.m(context, "context");
        gi.k.m(a0Var, "workProfileFolder");
        gi.k.m(honeySystemSource, "systemSource");
        gi.k.m(bVar, "workspaceRepository");
        gi.k.m(packageEventOperator, "packageEventOperator");
        gi.k.m(broadcastDispatcher, "broadcastDispatcher");
        gi.k.m(coroutineDispatcher, "ioDispatcher");
        gi.k.m(coroutineDispatcher2, "mainDispatcher");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(honeySpaceInfo, "spaceInfo");
        gi.k.m(containerDataRetriever, "containerDataRetriever");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        gi.k.m(commonSettingsDataSource, "commonSettingsDataSource");
        gi.k.m(iconItemDataCreator, "iconItemDataCreator");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(honeyAppWidgetHostHolder, "appWidgetHostHolder");
        gi.k.m(workspacePostPositionOperator, "postPositionOperator");
        gi.k.m(postPositionDataSource, "postPositionDataSource");
        gi.k.m(shortcutDataSource, "shortcutDataSource");
        gi.k.m(honeyScreenManager, "honeyScreenManager");
        gi.k.m(externalMethodEventSource, "externalMethodEventSource");
        gi.k.m(minusOnePageUtils, "minusOnePageUtils");
        gi.k.m(appItemCreator, "appItemCreator");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        gi.k.m(resizableFrameHolder, "resizableFrameHolder");
        gi.k.m(honeySpacePackageSource, "honeySpacePackageSource");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        gi.k.m(honeySystemController, "systemController");
        gi.k.m(installSessionSource, "installSessionSource");
        gi.k.m(stkOperator, "stkOperator");
        gi.k.m(widgetSizeUtil, "widgetSizeUtil");
        gi.k.m(sALogging, "saLogging");
        gi.k.m(changeDialer, "changeDialer");
        gi.k.m(coroutineDispatcher3, "defaultDispatcher");
        gi.k.m(gamePackageSource, "gamePackageSource");
        gi.k.m(appTimerDataSource, "appTimerDataSource");
        this.f7577e = context;
        this.f7583h = a0Var;
        this.f7585i = honeySystemSource;
        this.f7588j = bVar;
        this.f7591k = packageEventOperator;
        this.f7594l = broadcastDispatcher;
        this.f7597m = coroutineDispatcher;
        this.f7600n = honeySharedData;
        this.f7603o = honeySpaceInfo;
        this.f7606p = containerDataRetriever;
        this.f7609q = preferenceDataSource;
        this.f7612r = commonSettingsDataSource;
        this.f7615s = iconItemDataCreator;
        this.f7618t = honeyDataSource;
        this.f7621u = workspacePostPositionOperator;
        this.f7623v = postPositionDataSource;
        this.w = shortcutDataSource;
        this.f7628x = honeyScreenManager;
        this.f7631y = externalMethodEventSource;
        this.f7634z = minusOnePageUtils;
        this.A = appItemCreator;
        this.B = deviceStatusSource;
        this.C = resizableFrameHolder;
        this.D = honeySpacePackageSource;
        this.E = coverSyncHelper;
        this.F = honeySystemController;
        this.G = installSessionSource;
        this.H = stkOperator;
        this.I = changeDialer;
        this.J = coroutineDispatcher3;
        this.K = gamePackageSource;
        this.L = appTimerDataSource;
        this.M = "WorkspaceViewModel";
        this.N = honeyAppWidgetHostHolder.getCurrentHost();
        this.R = new ArrayList();
        this.T = f1.f19051u;
        this.U = y1.I;
        this.V = gi.k.G(new of.b(this, 1));
        this.W = gi.k.G(new of.b(this, 2));
        this.Y = 0.75f;
        this.Z = 0.656f;
        this.f7573c0 = new HashMap();
        this.f7575d0 = new MutableLiveData(new MultiSelectMode(false, false));
        ObservableArrayList observableArrayList = new ObservableArrayList();
        this.f7578e0 = observableArrayList;
        this.f0 = observableArrayList;
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(Boolean.TRUE);
        this.f7581g0 = MutableStateFlow;
        this.f7584h0 = MutableStateFlow;
        this.f7586i0 = new ArrayList();
        MutableStateFlow MutableStateFlow2 = StateFlowKt.MutableStateFlow(-1);
        this.f7589j0 = MutableStateFlow2;
        this.f7592k0 = MutableStateFlow2;
        MutableLiveData mutableLiveData = new MutableLiveData(-1);
        this.f7595l0 = mutableLiveData;
        this.f7598m0 = mutableLiveData;
        Float fValueOf = Float.valueOf(0.0f);
        MutableStateFlow MutableStateFlow3 = StateFlowKt.MutableStateFlow(fValueOf);
        this.f7601n0 = MutableStateFlow3;
        this.f7604o0 = MutableStateFlow3;
        Float fValueOf2 = Float.valueOf(1.0f);
        MutableStateFlow MutableStateFlow4 = StateFlowKt.MutableStateFlow(fValueOf2);
        this.f7613r0 = MutableStateFlow4;
        this.f7616s0 = MutableStateFlow4;
        MutableStateFlow MutableStateFlow5 = StateFlowKt.MutableStateFlow(fValueOf2);
        this.f7619t0 = MutableStateFlow5;
        this.f7622u0 = MutableStateFlow5;
        MutableStateFlow MutableStateFlow6 = StateFlowKt.MutableStateFlow(0);
        this.f7624v0 = MutableStateFlow6;
        this.f7626w0 = MutableStateFlow6;
        MutableStateFlow MutableStateFlow7 = StateFlowKt.MutableStateFlow(fValueOf2);
        this.f7629x0 = MutableStateFlow7;
        this.f7632y0 = MutableStateFlow7;
        this.f7635z0 = new LinkedHashMap();
        MutableStateFlow MutableStateFlow8 = StateFlowKt.MutableStateFlow(fValueOf);
        this.A0 = MutableStateFlow8;
        this.B0 = MutableStateFlow8;
        this.C0 = new LinkedHashMap();
        MutableStateFlow MutableStateFlow9 = StateFlowKt.MutableStateFlow(fValueOf);
        this.D0 = MutableStateFlow9;
        this.E0 = MutableStateFlow9;
        MutableLiveData mutableLiveData2 = new MutableLiveData(fValueOf2);
        this.F0 = mutableLiveData2;
        this.G0 = mutableLiveData2;
        MutableStateFlow MutableStateFlow10 = StateFlowKt.MutableStateFlow(fValueOf);
        this.H0 = MutableStateFlow10;
        this.I0 = MutableStateFlow10;
        MutableStateFlow MutableStateFlow11 = StateFlowKt.MutableStateFlow(8);
        this.J0 = MutableStateFlow11;
        this.K0 = MutableStateFlow11;
        MutableStateFlow MutableStateFlow12 = StateFlowKt.MutableStateFlow(4);
        this.L0 = MutableStateFlow12;
        this.M0 = MutableStateFlow12;
        MutableStateFlow MutableStateFlow13 = StateFlowKt.MutableStateFlow(0);
        this.N0 = MutableStateFlow13;
        this.O0 = MutableStateFlow13;
        this.P0 = new LinkedHashMap();
        MutableLiveData mutableLiveData3 = new MutableLiveData(new mm.f(Boolean.FALSE, fValueOf));
        this.Q0 = mutableLiveData3;
        this.R0 = mutableLiveData3;
        BufferOverflow bufferOverflow = BufferOverflow.SUSPEND;
        MutableSharedFlow MutableSharedFlow = SharedFlowKt.MutableSharedFlow(0, 1, bufferOverflow);
        this.S0 = MutableSharedFlow;
        this.T0 = FlowKt.asSharedFlow(MutableSharedFlow);
        MutableSharedFlow MutableSharedFlow2 = SharedFlowKt.MutableSharedFlow(0, 1, bufferOverflow);
        this.U0 = MutableSharedFlow2;
        this.V0 = FlowKt.asSharedFlow(MutableSharedFlow2);
        this.W0 = new ArrayList();
        ObservableArrayList observableArrayList2 = new ObservableArrayList();
        this.X0 = observableArrayList2;
        this.Y0 = observableArrayList2;
        ObservableArrayList observableArrayList3 = new ObservableArrayList();
        this.Z0 = observableArrayList3;
        this.f7569a1 = observableArrayList3;
        ObservableArrayList observableArrayList4 = new ObservableArrayList();
        this.f7572b1 = observableArrayList4;
        this.f7574c1 = observableArrayList4;
        MutableLiveData mutableLiveData4 = new MutableLiveData(4);
        this.f7576d1 = mutableLiveData4;
        this.f7579e1 = mutableLiveData4;
        ObservableInt observableInt = new ObservableInt(0);
        this.f7580f1 = observableInt;
        this.f7582g1 = observableInt;
        this.f7593k1 = new ArrayList();
        this.f7596l1 = -1;
        this.A1 = new h0(7, this);
        this.B1 = honeySpaceInfo.isDexSpace() ? HoneySpaceType.DEX_SPACE : honeySpaceInfo.isEasySpace() ? HoneySpaceType.EASY_SPACE : honeySpaceInfo.isHomeOnlySpace() ? HoneySpaceType.HOME_ONLY_SPACE : HoneySpaceType.ONE_UI_HOME_SPACE;
        MutableLiveData mutableLiveData5 = new MutableLiveData(new Point(b0(), c0()));
        this.C1 = mutableLiveData5;
        this.D1 = mutableLiveData5;
        this.F1 = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.G1 = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        HomeScreen.Normal normal = HomeScreen.Normal.INSTANCE;
        this.M1 = normal;
        this.N1 = normal;
        this.O1 = new t1(this);
        this.P1 = new s1(this);
        this.Q1 = a1.f20007h;
        this.R1 = y1.K;
        this.S1 = q.b.f20441k;
        this.T1 = new oc.a();
        this.U1 = honeySpaceInfo.isHomeOnlySpace();
        this.V1 = new HashMap();
        this.W1 = new SpringAnimationBuilder(context).setStiffness(145.0f).setDampingRatio(0.68f).computeParams();
        this.Y1 = new ArrayList();
        this.Z1 = new m(-1, mf.a.ALL, 0, normal, false, false);
    }

    public static void A0(WorkspaceViewModel workspaceViewModel, int i6, IconItem iconItem, boolean z2, int i10) {
        Object next;
        i0 e0Var;
        IconItem iconItem2 = (i10 & 2) != 0 ? null : iconItem;
        boolean z3 = (i10 & 4) != 0 ? false : z2;
        ObservableArrayList observableArrayList = workspaceViewModel.f7578e0;
        Iterator<T> it = observableArrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((i0) next).getItem().getId() == i6));
        i0 i0Var = (i0) next;
        if (i0Var == null) {
            LogTagBuildersKt.warn(workspaceViewModel, "removeFolder target folder is not exist - " + i6);
            return;
        }
        String str = "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem";
        if (workspaceViewModel.U1) {
            if (z3) {
                int iP = workspaceViewModel.P();
                BaseItem item = i0Var.getItem();
                gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                w(workspaceViewModel, nm.m.W0(((FolderItem) item).getChildren().keySet()), iP, true, false, null, null, 104);
            }
            BaseItem item2 = i0Var.getItem();
            gi.k.k(item2, str);
            int options = ((FolderItem) item2).getOptions();
            a0 a0Var = workspaceViewModel.f7583h;
            a0Var.getClass();
            if ((options & 2) != 0) {
                a0Var.f16891k.edit().clear().apply();
            }
        } else {
            str = "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem";
        }
        i0 i0VarH0 = workspaceViewModel.h0(i6);
        b bVar = workspaceViewModel.f7588j;
        if (i0VarH0 != null) {
            observableArrayList.remove(i0VarH0);
            ((q) bVar).i(i0VarH0, "remove workspace item");
        }
        if (iconItem2 != null) {
            if (iconItem2 instanceof AppItem) {
                e0Var = new b0((AppItem) iconItem2, i0Var.c(), i0Var.d(), i0Var.e());
            } else if (iconItem2 instanceof ShortcutItem) {
                ShortcutItem shortcutItem = (ShortcutItem) iconItem2;
                e0Var = shortcutItem.isDeepShortcut() ? new c0(shortcutItem, i0Var.c(), i0Var.d(), i0Var.e()) : new f0(shortcutItem, i0Var.c(), i0Var.d(), i0Var.e());
            } else if (iconItem2 instanceof PairAppsItem) {
                e0Var = new e0((PairAppsItem) iconItem2, i0Var.c(), i0Var.d(), i0Var.e());
            } else {
                LogTagBuildersKt.warn(workspaceViewModel, "removeFolder why this is not app? " + iconItem2);
                e0Var = null;
            }
            if ((!(e0Var instanceof b0) || !workspaceViewModel.D.getHiddenItems().contains(((b0) e0Var).f16896m.getComponent())) && e0Var != null) {
                if (workspaceViewModel.f7618t.getHoneyData(e0Var.getId()) == null) {
                    LogTagBuildersKt.info(workspaceViewModel, "removeFolder replace request but not exist - " + e0Var.getId());
                } else {
                    observableArrayList.add(e0Var);
                    ((q) bVar).D(e0Var);
                    LogTagBuildersKt.info(workspaceViewModel, "removeFolder updated into apps - " + iconItem2.getId());
                }
            }
        }
        BaseItem item3 = i0Var.getItem();
        gi.k.k(item3, str);
        workspaceViewModel.f7621u.writeRemoveFolderIdToPostPositionPref((FolderItem) item3, workspaceViewModel.B.getCurrentDisplay().getValue());
        LogTagBuildersKt.info(workspaceViewModel, "request remove folder - " + i6);
    }

    public static /* synthetic */ i0 E(WorkspaceViewModel workspaceViewModel, BaseItem baseItem, int i6, int i10, int i11, boolean z2, int i12) {
        return workspaceViewModel.D(baseItem, i6, i10, i11, (i12 & 16) != 0 ? false : z2, (i12 & 32) != 0);
    }

    public static void L(ObservableArrayList observableArrayList, c cVar, c cVar2, um.a aVar) {
        for (Object obj : observableArrayList) {
            if (((Boolean) cVar.invoke(obj)).booleanValue()) {
                cVar2.invoke(obj);
                return;
            }
        }
        aVar.mo181invoke();
    }

    public static final Object a(WorkspaceViewModel workspaceViewModel, String str, b0 b0Var, DisplayType displayType, SuspendLambda suspendLambda) {
        Object objAddItem = workspaceViewModel.f7621u.addItem(str, b0Var.f16896m, displayType, new d0(workspaceViewModel, str, 2, b0Var), suspendLambda);
        return objAddItem == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objAddItem : mm.n.f17980a;
    }

    public static final Object b(WorkspaceViewModel workspaceViewModel, LauncherActivityInfo launcherActivityInfo, ComponentKey componentKey, Continuation continuation) {
        workspaceViewModel.getClass();
        Object objWithContext = BuildersKt.withContext(workspaceViewModel.f7597m, new u(workspaceViewModel, launcherActivityInfo, componentKey, null), continuation);
        return objWithContext == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithContext : mm.n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:52:0x01a8  */
    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    /* JADX WARN: Instruction removed from duplicated block: B:52:0x01a8, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    public static final Object c(WorkspaceViewModel workspaceViewModel, PackageInstaller.SessionInfo sessionInfo, Continuation continuation) {
        v vVar;
        workspaceViewModel.getClass();
        if (continuation instanceof v) {
            vVar = (v) continuation;
            int i6 = vVar.f20289k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                vVar.f20289k = i6 - Integer.MIN_VALUE;
            } else {
                vVar = new v(workspaceViewModel, continuation);
            }
        } else {
            vVar = new v(workspaceViewModel, continuation);
        }
        v vVar2 = vVar;
        Object objCreate = vVar2.f20287i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = vVar2.f20289k;
        mm.n nVar = mm.n.f17980a;
        if (i10 == 0) {
            uh.a.l0(objCreate);
            CommonSettingsDataSource commonSettingsDataSource = workspaceViewModel.f7612r;
            boolean zBooleanValue = commonSettingsDataSource.getWorkspaceLock().getValue().booleanValue();
            boolean zBooleanValue2 = commonSettingsDataSource.getAddNewAppAutomatic().getValue().booleanValue();
            if (zBooleanValue || !zBooleanValue2) {
                LogTagBuildersKt.info(workspaceViewModel, "skip addPromiseItem " + zBooleanValue + " " + zBooleanValue2);
            } else {
                boolean z2 = sessionInfo.getInstallReason() == 4;
                boolean z3 = sessionInfo.getAppIcon() != null;
                CharSequence appLabel = sessionInfo.getAppLabel();
                boolean z9 = !(appLabel == null || appLabel.length() == 0);
                LogTagBuildersKt.info(workspaceViewModel, "verifySessionInfo " + z2 + " " + z3 + " " + z9);
                if (z2 && z3 && z9) {
                    String appPackageName = sessionInfo.getAppPackageName();
                    if (appPackageName != null) {
                        UserHandle user = sessionInfo.getUser();
                        gi.k.l(user, "sessionInfo.user");
                        if (workspaceViewModel.n0(appPackageName, user)) {
                            LogTagBuildersKt.info(workspaceViewModel, appPackageName.concat(" already exists on Home screen so no need to add another app"));
                        } else {
                            LogTagBuildersKt.info(workspaceViewModel, "addPromiseItem : " + sessionInfo.getAppPackageName() + " " + sessionInfo.getUser());
                            ComponentName componentName = new ComponentName(appPackageName, ".");
                            UserHandle user2 = sessionInfo.getUser();
                            gi.k.l(user2, "sessionInfo.user");
                            ComponentKey componentKey = new ComponentKey(componentName, user2);
                            AppItemCreator appItemCreator = workspaceViewModel.A;
                            int iQ = ((q) workspaceViewModel.f7588j).q();
                            vVar2.f20285e = workspaceViewModel;
                            vVar2.f20286h = sessionInfo;
                            vVar2.f20289k = 1;
                            objCreate = appItemCreator.create(iQ, null, componentKey, (24 & 8) != 0 ? false : false, (24 & 16) != 0 ? false : false, vVar2);
                            if (objCreate == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        }
                    }
                } else {
                    LogTagBuildersKt.info(workspaceViewModel, "skip addPromiseItem " + zBooleanValue + " " + zBooleanValue2);
                }
            }
            return nVar;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        sessionInfo = vVar2.f20286h;
        workspaceViewModel = vVar2.f20285e;
        uh.a.l0(objCreate);
        b0 b0Var = new b0((AppItem) objCreate, -1, -1, -1);
        b0Var.j().setIconState(new MutableLiveData<>(IconState.AUTOINSTALL));
        b0Var.j().setLabel(new MutableLiveData<>(sessionInfo.getAppLabel()));
        b0Var.j().setIcon(new MutableLiveData<>(workspaceViewModel.f7577e.getPackageManager().semGetDrawableForIconTray(new BitmapDrawable(workspaceViewModel.f7577e.getResources(), sessionInfo.getAppIcon()), 16)));
        ((q) workspaceViewModel.f7588j).v(b0Var);
        workspaceViewModel.A.updateSessionInfo();
        MutableStateFlow mutableStateFlow = workspaceViewModel.f7592k0;
        int iIntValue = ((Number) mutableStateFlow.getValue()).intValue();
        workspaceViewModel.u(b0Var);
        workspaceViewModel.e0().c(SALogging.Constants.Event.ADD_SHORTCUT_PLAY_STORE, ((Number) mutableStateFlow.getValue()).intValue() > iIntValue);
        workspaceViewModel.N0(b0Var.c());
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public static final Object d(WorkspaceViewModel workspaceViewModel, ComponentKey componentKey, Continuation continuation) {
        pf.f0 f0Var;
        int i6;
        Object objCreate;
        String str;
        int i10;
        int i11;
        WorkspaceViewModel workspaceViewModel2 = workspaceViewModel;
        workspaceViewModel.getClass();
        if (continuation instanceof pf.f0) {
            f0Var = (pf.f0) continuation;
            int i12 = f0Var.f20068n;
            if ((i12 & Integer.MIN_VALUE) != 0) {
                f0Var.f20068n = i12 - Integer.MIN_VALUE;
            } else {
                f0Var = new pf.f0(workspaceViewModel2, continuation);
            }
        } else {
            f0Var = new pf.f0(workspaceViewModel2, continuation);
        }
        pf.f0 f0Var2 = f0Var;
        Object obj = f0Var2.f20066l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i13 = f0Var2.f20068n;
        if (i13 == 0) {
            uh.a.l0(obj);
            String packageName = componentKey.getPackageName();
            StkOperator stkOperator = workspaceViewModel2.H;
            if (!stkOperator.isStk(packageName)) {
                return Boxing.boxBoolean(false);
            }
            String[] strArrRestoreStkPosition = stkOperator.restoreStkPosition(packageName);
            if (strArrRestoreStkPosition.length == 0) {
                return Boxing.boxBoolean(false);
            }
            String str2 = strArrRestoreStkPosition[0];
            i6 = Integer.parseInt(strArrRestoreStkPosition[1]);
            int i14 = Integer.parseInt(strArrRestoreStkPosition[2]);
            int i15 = Integer.parseInt(strArrRestoreStkPosition[3]);
            if (gi.k.d(str2, HoneyType.HOTSEAT.toString())) {
                return Boxing.boxBoolean(true);
            }
            if (gi.k.d(str2, HoneyType.FOLDER.toString())) {
                return Boxing.boxBoolean(workspaceViewModel2.f7618t.getHoneyData(i6) != null);
            }
            q qVar = (q) workspaceViewModel2.f7588j;
            if (qVar.n().indexOfValue(i6) == -1) {
                return Boxing.boxBoolean(false);
            }
            AppItemCreator appItemCreator = workspaceViewModel2.A;
            int iQ = qVar.q();
            f0Var2.f20061e = workspaceViewModel2;
            f0Var2.f20062h = packageName;
            f0Var2.f20063i = i6;
            f0Var2.f20064j = i14;
            f0Var2.f20065k = i15;
            f0Var2.f20068n = 1;
            objCreate = appItemCreator.create(iQ, null, componentKey, (24 & 8) != 0 ? false : false, (24 & 16) != 0 ? false : false, f0Var2);
            if (objCreate == coroutine_suspended) {
                return coroutine_suspended;
            }
            str = packageName;
            i10 = i14;
            i11 = i15;
        } else {
            if (i13 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            int i16 = f0Var2.f20065k;
            i10 = f0Var2.f20064j;
            int i17 = f0Var2.f20063i;
            str = f0Var2.f20062h;
            WorkspaceViewModel workspaceViewModel3 = f0Var2.f20061e;
            uh.a.l0(obj);
            i6 = i17;
            objCreate = obj;
            i11 = i16;
            workspaceViewModel2 = workspaceViewModel3;
        }
        b0 b0Var = new b0((AppItem) objCreate, i6, i10, i11);
        if (workspaceViewModel2.q0(b0Var)) {
            return Boxing.boxBoolean(false);
        }
        ((q) workspaceViewModel2.f7588j).v(b0Var);
        workspaceViewModel2.f7578e0.add(b0Var);
        workspaceViewModel2.H.clearStkPref(str);
        return Boxing.boxBoolean(true);
    }

    /* JADX WARN: Code duplicated, block: B:60:0x01c1  */
    /* JADX WARN: Code duplicated, block: B:62:0x01c4 A[LOOP:0: B:61:0x01c2->B:62:0x01c4, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    public static final Object g(PackageOperation packageOperation, WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        pf.f1 f1Var;
        Continuation continuation2;
        String[] packageNames;
        int length;
        PackageOperation packageOperation2 = packageOperation;
        WorkspaceViewModel workspaceViewModel2 = workspaceViewModel;
        workspaceViewModel.getClass();
        if (continuation instanceof pf.f1) {
            f1Var = (pf.f1) continuation;
            int i6 = f1Var.f20073k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                f1Var.f20073k = i6 - Integer.MIN_VALUE;
            } else {
                f1Var = new pf.f1(workspaceViewModel2, continuation);
            }
        } else {
            f1Var = new pf.f1(workspaceViewModel2, continuation);
        }
        Object obj = f1Var.f20071i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = f1Var.f20073k;
        mm.n nVar = mm.n.f17980a;
        int i11 = 1;
        int i12 = 0;
        if (i10 == 0) {
            uh.a.l0(obj);
            Rune.Companion companion = Rune.Companion;
            boolean z2 = companion.getSUPPORT_CHINA_MODEL() && workspaceViewModel2.U1 && (packageOperation2 instanceof PackageOperation.Added);
            if (!workspaceViewModel2.Q || (companion.getSUPPORT_CHINA_MODEL() && !z2)) {
                boolean z3 = packageOperation2 instanceof PackageOperation.Removed;
                ObservableArrayList observableArrayList = workspaceViewModel2.f0;
                if (z3) {
                    PackageOperation.Removed removed = (PackageOperation.Removed) packageOperation2;
                    workspaceViewModel2.f7591k.handlePackageRemoved(observableArrayList, removed, new v0(workspaceViewModel2, 4));
                    String packageName = removed.getPackageName();
                    q qVar = (q) workspaceViewModel2.f7588j;
                    BuildersKt__Builders_commonKt.launch$default(qVar.D, null, null, new jf.b(qVar, packageName, null), 3, null);
                } else if (packageOperation2 instanceof PackageOperation.Added) {
                    int i13 = 5;
                    pf.h0 h0Var = new pf.h0(workspaceViewModel2, i13);
                    v0 v0Var = new v0(workspaceViewModel2, i13);
                    h1 h1Var = new h1(packageOperation2, workspaceViewModel2, null);
                    f1Var.f20069e = workspaceViewModel2;
                    f1Var.f20070h = packageOperation2;
                    f1Var.f20073k = 1;
                    if (workspaceViewModel2.f7591k.handlePackageAdded(observableArrayList, (PackageOperation.Added) packageOperation2, h0Var, v0Var, h1Var, f1Var) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    workspaceViewModel2.p(((PackageOperation.Added) packageOperation2).getPackageName());
                } else if (packageOperation2 instanceof PackageOperation.Changed) {
                    List appItems$default = ContainerDataRetriever.getAppItems$default(workspaceViewModel2.f7606p, HoneyType.HOTSEAT.getType(), null, false, 6, null);
                    ArrayList arrayList = new ArrayList();
                    for (Object obj2 : appItems$default) {
                        PackageOperation.Changed changed = (PackageOperation.Changed) packageOperation2;
                        if (((ComponentKey) obj2).equalsTo(changed.getPackageName(), changed.getUser())) {
                            arrayList.add(obj2);
                        }
                    }
                    i1 i1Var = new i1(workspaceViewModel2, arrayList, packageOperation2, null);
                    v0 v0Var2 = new v0(workspaceViewModel2, 6);
                    f1 f1Var2 = f1.f19055z;
                    v0 v0Var3 = new v0(workspaceViewModel2, 7);
                    v0 v0Var4 = new v0(workspaceViewModel2, i11);
                    f1Var.f20069e = workspaceViewModel2;
                    f1Var.f20070h = packageOperation2;
                    f1Var.f20073k = 2;
                    continuation2 = null;
                    if (workspaceViewModel2.f7591k.handlePackageChanged(observableArrayList, (PackageOperation.Changed) packageOperation2, true, i1Var, v0Var2, f1Var2, v0Var3, v0Var4, f1Var) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    PackageOperation.Changed changed2 = (PackageOperation.Changed) packageOperation2;
                    q qVar2 = (q) workspaceViewModel2.f7588j;
                    BuildersKt__Builders_commonKt.launch$default(qVar2.D, null, null, new jf.b(qVar2, changed2.getPackageName(), continuation2), 3, null);
                    workspaceViewModel2.p(changed2.getPackageName());
                } else if (packageOperation2 instanceof PackageOperation.Available) {
                    f1Var.f20069e = workspaceViewModel2;
                    f1Var.f20070h = packageOperation2;
                    f1Var.f20073k = 3;
                    if (PackageEventOperator.handlePackageAvailable$default(workspaceViewModel2.f7591k, observableArrayList, (PackageOperation.Available) packageOperation2, null, f1Var, 4, null) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    packageNames = ((PackageOperation.Available) packageOperation2).getPackageNames();
                    if (packageNames != null) {
                        length = packageNames.length;
                        while (i12 < length) {
                            workspaceViewModel2.p(packageNames[i12]);
                            i12++;
                        }
                    }
                } else if (packageOperation2 instanceof PackageOperation.Unavailable) {
                    PackageOperation.Unavailable unavailable = (PackageOperation.Unavailable) packageOperation2;
                    PackageEventOperator.handlePackageUnavailable$default(workspaceViewModel2.f7591k, observableArrayList, unavailable, null, 4, null);
                    String[] packageNames2 = unavailable.getPackageNames();
                    if (packageNames2 != null) {
                        int length2 = packageNames2.length;
                        while (i12 < length2) {
                            workspaceViewModel2.p(packageNames2[i12]);
                            i12++;
                        }
                    }
                } else if (packageOperation2 instanceof PackageOperation.Suspended) {
                    PackageOperation.Suspended suspended = (PackageOperation.Suspended) packageOperation2;
                    PackageEventOperator.handlePackageSuspended$default(workspaceViewModel2.f7591k, observableArrayList, suspended, null, 4, null);
                    String[] packageNames3 = suspended.getPackageNames();
                    int length3 = packageNames3.length;
                    while (i12 < length3) {
                        workspaceViewModel2.p(packageNames3[i12]);
                        i12++;
                    }
                } else if (packageOperation2 instanceof PackageOperation.ShortcutChanged) {
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModel), workspaceViewModel2.f7597m, null, new b1(packageOperation2, workspaceViewModel2, null), 2, null);
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModel), workspaceViewModel2.J, null, new e1(workspaceViewModel2, nm.m.W0(observableArrayList), packageOperation2, null), 2, null);
                }
            } else {
                LogTagBuildersKt.info(workspaceViewModel2, "handlePackageEvent[" + z2 + "]: animation is running! So, operation is postponed.");
                workspaceViewModel2.R.add(packageOperation2);
            }
        } else if (i10 == 1) {
            packageOperation2 = f1Var.f20070h;
            workspaceViewModel2 = f1Var.f20069e;
            uh.a.l0(obj);
            workspaceViewModel2.p(((PackageOperation.Added) packageOperation2).getPackageName());
        } else if (i10 == 2) {
            packageOperation2 = f1Var.f20070h;
            workspaceViewModel2 = f1Var.f20069e;
            uh.a.l0(obj);
            continuation2 = null;
            PackageOperation.Changed changed3 = (PackageOperation.Changed) packageOperation2;
            q qVar3 = (q) workspaceViewModel2.f7588j;
            BuildersKt__Builders_commonKt.launch$default(qVar3.D, null, null, new jf.b(qVar3, changed3.getPackageName(), continuation2), 3, null);
            workspaceViewModel2.p(changed3.getPackageName());
        } else {
            if (i10 != 3) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            packageOperation2 = f1Var.f20070h;
            workspaceViewModel2 = f1Var.f20069e;
            uh.a.l0(obj);
            packageNames = ((PackageOperation.Available) packageOperation2).getPackageNames();
            if (packageNames != null) {
                length = packageNames.length;
                while (i12 < length) {
                    workspaceViewModel2.p(packageNames[i12]);
                    i12++;
                }
            }
        }
        return nVar;
    }

    public static int g0(Map map, HomeScreen homeScreen, float f10) {
        HomeScreen.Normal normal = HomeScreen.Normal.INSTANCE;
        gi.k.m(map, "<this>");
        return (int) ((f10 * (((Number) zn.a.y(map, homeScreen)).intValue() - ((Number) zn.a.y(map, normal)).intValue())) + ((Number) zn.a.y(map, normal)).floatValue());
    }

    public static final void h(WorkspaceViewModel workspaceViewModel, ComponentKey componentKey) {
        if (workspaceViewModel.K.getGameAppList().contains(new PackageKey(componentKey.getPackageName(), componentKey.getUser()))) {
            GlobalSettingsDataSource globalSettingsDataSource = workspaceViewModel.globalSettingsDataSource;
            if (globalSettingsDataSource == null) {
                gi.k.Z("globalSettingsDataSource");
                throw null;
            }
            Integer num = (Integer) globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getGAME_HIDDEN_ENABLED()).getValue();
            if (num != null && num.intValue() == 1) {
                workspaceViewModel.k0(HiddenType.GAME, uh.a.O(componentKey));
            }
        }
    }

    public static final lf.d0 i(WorkspaceViewModel workspaceViewModel, int i6, int i10, int i11, int i12) {
        lf.d0 d0Var = new lf.d0(workspaceViewModel.f7615s.createFolderItem(i6, (916 & 2) != 0 ? -1 : 0, (916 & 4) != 0 ? null : null, (916 & 8) != 0 ? "" : null, (916 & 16) == 0 ? null : null, (916 & 32) != 0 ? 0 : 0, (916 & 64) != 0 ? new LinkedHashMap() : null, (916 & 128) != 0 ? UserHandleWrapper.INSTANCE.getMyUserId() : 0, (916 & 256) != 0 ? IconItemDataCreator.AnonymousClass1.INSTANCE : null, (916 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? IconItemDataCreator.C02722.INSTANCE : new pf.h0(workspaceViewModel, 7)), i10, i11, i12);
        LogTagBuildersKt.info(workspaceViewModel, "insertFolderItem folder=" + d0Var);
        ((q) workspaceViewModel.f7588j).v(d0Var);
        return d0Var;
    }

    /* JADX WARN: Code duplicated, block: B:115:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:53:0x0132  */
    /* JADX WARN: Code duplicated, block: B:59:0x0143  */
    /* JADX WARN: Code duplicated, block: B:61:0x0151  */
    /* JADX WARN: Code duplicated, block: B:66:0x019a  */
    /* JADX WARN: Code duplicated, block: B:69:0x01a5  */
    /* JADX WARN: Code duplicated, block: B:72:0x01ae  */
    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    public static final Object j(WorkspaceViewModel workspaceViewModel, Outcome outcome, Continuation continuation) {
        w1 w1Var;
        Iterator it;
        DisplayType currentDisplay$default;
        ChangeDialer changeDialer;
        int needToChangeWorkspace;
        Object objWithContext;
        d2 d2Var;
        WorkspaceViewModel workspaceViewModel2 = workspaceViewModel;
        workspaceViewModel.getClass();
        if (continuation instanceof w1) {
            w1Var = (w1) continuation;
            int i6 = w1Var.f20310k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                w1Var.f20310k = i6 - Integer.MIN_VALUE;
            } else {
                w1Var = new w1(workspaceViewModel2, continuation);
            }
        } else {
            w1Var = new w1(workspaceViewModel2, continuation);
        }
        Object obj = w1Var.f20308i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = w1Var.f20310k;
        mm.n nVar = mm.n.f17980a;
        if (i10 != 0) {
            if (i10 == 1) {
                Iterator it2 = w1Var.f20307h;
                WorkspaceViewModel workspaceViewModel3 = w1Var.f20306e;
                uh.a.l0(obj);
                it = it2;
                workspaceViewModel2 = workspaceViewModel3;
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                workspaceViewModel2 = w1Var.f20306e;
                uh.a.l0(obj);
            }
            PackageEventOperator.registerAppBadgeEvent$default(workspaceViewModel2.f7591k, workspaceViewModel2.f7578e0, ViewModelKt.getViewModelScope(workspaceViewModel2), workspaceViewModel2.M, 0, 8, null);
            CoroutineScope viewModelScope = ViewModelKt.getViewModelScope(workspaceViewModel2);
            PackageEventOperator packageEventOperator = workspaceViewModel2.f7591k;
            ObservableArrayList observableArrayList = workspaceViewModel2.f7578e0;
            packageEventOperator.registerAppTimerEvent(observableArrayList, viewModelScope);
            packageEventOperator.checkValidationForSecureFolder(observableArrayList, new v0(workspaceViewModel2, 8));
            workspaceViewModel2.f7581g0.setValue(Boxing.boxBoolean(false));
            workspaceViewModel2.G0();
            if (workspaceViewModel2.U1) {
                workspaceViewModel2.D.updateGameItems();
            }
            if (workspaceViewModel2.Z1.f20173e) {
                workspaceViewModel2.U.mo181invoke();
            }
            d2Var = workspaceViewModel2.f7570a2;
            if (d2Var != null) {
                d2Var.mo181invoke();
                workspaceViewModel2.f7570a2 = null;
            }
            return nVar;
        }
        uh.a.l0(obj);
        if (outcome instanceof Outcome.Start) {
            workspaceViewModel2.x0(((Outcome.Start) outcome).getCount());
        } else {
            boolean z2 = outcome instanceof Outcome.Success;
            ArrayList arrayList = workspaceViewModel2.f7586i0;
            ArrayList arrayList2 = workspaceViewModel2.W0;
            MutableStateFlow mutableStateFlow = workspaceViewModel2.f7581g0;
            if (z2) {
                Outcome.Success success = (Outcome.Success) outcome;
                LogTagBuildersKt.info(workspaceViewModel2, "loadItems[Success] items = " + success.getData());
                if (workspaceViewModel2.X1) {
                    mutableStateFlow.setValue(Boxing.boxBoolean(false));
                } else {
                    ArrayList<i0> arrayList3 = new ArrayList();
                    for (Object obj2 : arrayList) {
                        if (((i0) obj2).c() == -1) {
                            arrayList3.add(obj2);
                        }
                    }
                    for (i0 i0Var : arrayList3) {
                        workspaceViewModel2.u(i0Var);
                        LogTagBuildersKt.info(workspaceViewModel2, "add item to another page: " + i0Var);
                    }
                    Iterator it3 = arrayList2.iterator();
                    while (it3.hasNext()) {
                        workspaceViewModel2.u((i0) it3.next());
                    }
                    if (success.getData() != null) {
                        Object data = success.getData();
                        gi.k.k(data, "null cannot be cast to non-null type kotlin.collections.List<com.honeyspace.ui.honeypots.workspace.domain.model.WorkspaceItem>");
                        it = ((List) data).iterator();
                    } else if (workspaceViewModel2.I.isSupportChangeTDialer()) {
                        currentDisplay$default = CoverSyncHelper.getCurrentDisplay$default(workspaceViewModel2.E, false, 1, null);
                        changeDialer = workspaceViewModel2.I;
                        if (changeDialer.needToChangeWorkspace(currentDisplay$default)) {
                            needToChangeWorkspace = changeDialer.getNeedToChangeWorkspace(currentDisplay$default);
                            w1Var.f20306e = workspaceViewModel2;
                            w1Var.f20307h = null;
                            w1Var.f20310k = 2;
                            if (workspaceViewModel2.A(needToChangeWorkspace, w1Var) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        }
                    }
                    PackageEventOperator.registerAppBadgeEvent$default(workspaceViewModel2.f7591k, workspaceViewModel2.f7578e0, ViewModelKt.getViewModelScope(workspaceViewModel2), workspaceViewModel2.M, 0, 8, null);
                    CoroutineScope viewModelScope2 = ViewModelKt.getViewModelScope(workspaceViewModel2);
                    PackageEventOperator packageEventOperator2 = workspaceViewModel2.f7591k;
                    ObservableArrayList observableArrayList2 = workspaceViewModel2.f7578e0;
                    packageEventOperator2.registerAppTimerEvent(observableArrayList2, viewModelScope2);
                    packageEventOperator2.checkValidationForSecureFolder(observableArrayList2, new v0(workspaceViewModel2, 8));
                    workspaceViewModel2.f7581g0.setValue(Boxing.boxBoolean(false));
                    workspaceViewModel2.G0();
                    if (workspaceViewModel2.U1) {
                        workspaceViewModel2.D.updateGameItems();
                    }
                    if (workspaceViewModel2.Z1.f20173e) {
                        workspaceViewModel2.U.mo181invoke();
                    }
                    d2Var = workspaceViewModel2.f7570a2;
                    if (d2Var != null) {
                        d2Var.mo181invoke();
                        workspaceViewModel2.f7570a2 = null;
                    }
                }
            } else if (outcome instanceof Outcome.Failure) {
                mutableStateFlow.setValue(Boxing.boxBoolean(false));
                workspaceViewModel2.f7570a2 = null;
                LogTagBuildersKt.errorInfo(workspaceViewModel2, "loadItems[Failure] ".concat(k9.c.S0(((Outcome.Failure) outcome).getE())));
            } else if (outcome instanceof Outcome.Progress) {
                Outcome.Progress progress = (Outcome.Progress) outcome;
                LogTagBuildersKt.debug(workspaceViewModel2, "loadItems[Progress] items " + progress.getData());
                i0 i0Var2 = (i0) progress.getData();
                if (i0Var2 != null) {
                    if (i0Var2 instanceof lf.d0) {
                        ((lf.d0) i0Var2).f16911m.getFolderEvent().setRemoveFolder(new pf.h0(workspaceViewModel2, 8));
                    }
                    if (i0Var2.d() == -1 || i0Var2.e() == -1 || i0Var2.c() == -1 || workspaceViewModel2.q0(i0Var2)) {
                        Boxing.boxBoolean(arrayList2.add(i0Var2));
                    } else {
                        arrayList.add(i0Var2);
                        workspaceViewModel2.f7611q1 = workspaceViewModel2.Z1.f20174f;
                    }
                }
            } else if (outcome instanceof Outcome.PartialComplete) {
                TraceUtils.INSTANCE.setTag(android.support.v4.media.e.l("worksapce load page ", ((Outcome.PartialComplete) outcome).getRank()), new x1(outcome, workspaceViewModel2));
            }
        }
        return nVar;
        while (it.hasNext()) {
            i0 i0Var3 = (i0) it.next();
            if (workspaceViewModel2.U1) {
                workspaceViewModel2.u(i0Var3);
            } else {
                w1Var.f20306e = workspaceViewModel2;
                w1Var.f20307h = it;
                w1Var.f20310k = 1;
                if (i0Var3 instanceof b0) {
                    objWithContext = BuildersKt.withContext(workspaceViewModel2.f7597m, new w(workspaceViewModel2, i0Var3, null), w1Var);
                    if (objWithContext != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        objWithContext = nVar;
                    }
                } else {
                    objWithContext = nVar;
                }
                if (objWithContext == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        }
        if (workspaceViewModel2.I.isSupportChangeTDialer()) {
            currentDisplay$default = CoverSyncHelper.getCurrentDisplay$default(workspaceViewModel2.E, false, 1, null);
            changeDialer = workspaceViewModel2.I;
            if (changeDialer.needToChangeWorkspace(currentDisplay$default)) {
                needToChangeWorkspace = changeDialer.getNeedToChangeWorkspace(currentDisplay$default);
                w1Var.f20306e = workspaceViewModel2;
                w1Var.f20307h = null;
                w1Var.f20310k = 2;
                if (workspaceViewModel2.A(needToChangeWorkspace, w1Var) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        }
        PackageEventOperator.registerAppBadgeEvent$default(workspaceViewModel2.f7591k, workspaceViewModel2.f7578e0, ViewModelKt.getViewModelScope(workspaceViewModel2), workspaceViewModel2.M, 0, 8, null);
        CoroutineScope viewModelScope3 = ViewModelKt.getViewModelScope(workspaceViewModel2);
        PackageEventOperator packageEventOperator3 = workspaceViewModel2.f7591k;
        ObservableArrayList observableArrayList3 = workspaceViewModel2.f7578e0;
        packageEventOperator3.registerAppTimerEvent(observableArrayList3, viewModelScope3);
        packageEventOperator3.checkValidationForSecureFolder(observableArrayList3, new v0(workspaceViewModel2, 8));
        workspaceViewModel2.f7581g0.setValue(Boxing.boxBoolean(false));
        workspaceViewModel2.G0();
        if (workspaceViewModel2.U1) {
            workspaceViewModel2.D.updateGameItems();
        }
        if (workspaceViewModel2.Z1.f20173e) {
            workspaceViewModel2.U.mo181invoke();
        }
        d2Var = workspaceViewModel2.f7570a2;
        if (d2Var != null) {
            d2Var.mo181invoke();
            workspaceViewModel2.f7570a2 = null;
        }
        return nVar;
    }

    public static final void k(WorkspaceViewModel workspaceViewModel, int i6, mf.a aVar, int i10, HoneyState honeyState, boolean z2, boolean z3) {
        workspaceViewModel.getClass();
        LogTagBuildersKt.info(workspaceViewModel, "loadItems enter orientationChanged : " + z3);
        workspaceViewModel.Z1 = new m(i6, aVar, i10, honeyState, z2, z3);
        q qVar = (q) workspaceViewModel.f7588j;
        qVar.getClass();
        Flow flowM227catch = FlowKt.m227catch(FlowKt.flow(new jf.c(aVar, qVar, i6, i10, honeyState, null)), new d(null));
        gi.k.k(flowM227catch, "null cannot be cast to non-null type kotlinx.coroutines.flow.Flow<com.honeyspace.ui.common.Outcome<com.honeyspace.ui.honeypots.workspace.domain.model.WorkspaceItem>>");
        FlowKt.launchIn(FlowKt.onEach(flowM227catch, new pf.y1(workspaceViewModel, null)), ViewModelKt.getViewModelScope(workspaceViewModel));
    }

    public static final void l(WorkspaceViewModel workspaceViewModel) {
        Context context = workspaceViewModel.f7577e;
        Toast.makeText(context, context.getString(R.string.out_of_space), 0).show();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final void m(WorkspaceViewModel workspaceViewModel, ItemData itemData, i0 i0Var) {
        workspaceViewModel.getClass();
        boolean[][] cells = workspaceViewModel.X(workspaceViewModel.Z(itemData.getContainerId())).getCells();
        int[] iArr = {itemData.getPositionX(), itemData.getPositionY()};
        b bVar = workspaceViewModel.f7588j;
        l9.d dVar = new l9.d(bVar);
        int positionX = itemData.getPositionX();
        int positionY = itemData.getPositionY();
        int spanX = itemData.getSpanX();
        int spanY = itemData.getSpanY();
        MutableLiveData mutableLiveData = workspaceViewModel.D1;
        T value = mutableLiveData.getValue();
        gi.k.j(value);
        int i6 = ((Point) value).x;
        T value2 = mutableLiveData.getValue();
        gi.k.j(value2);
        if (dVar.c(iArr, positionX, positionY, spanX, spanY, i6, ((Point) value2).y, cells)) {
            LogTagBuildersKt.info(workspaceViewModel, "position found - x : " + iArr[0] + ", y : " + iArr[1]);
        } else {
            SparseIntArray sparseIntArray = new SparseIntArray();
            int iP = workspaceViewModel.P();
            l9.d dVar2 = new l9.d(bVar);
            ObservableArrayList observableArrayList = workspaceViewModel.f7578e0;
            BaseItem item = i0Var.getItem();
            T value3 = mutableLiveData.getValue();
            gi.k.j(value3);
            int i10 = ((Point) value3).x;
            T value4 = mutableLiveData.getValue();
            gi.k.j(value4);
            int[] iArrE = dVar2.e(observableArrayList, sparseIntArray, item, iP, i10, ((Point) value4).y, workspaceViewModel.U1 && workspaceViewModel.f7603o.isFirstLoading());
            int i11 = iArrE[0];
            i0Var.f(i11);
            itemData.setContainerId(i11);
            int i12 = iArrE[1];
            iArr[0] = i12;
            int i13 = iArrE[2];
            iArr[1] = i13;
            StringBuilder sbS = android.support.v4.media.e.s("position found - x : ", i12, ", y : ", i13, ", pageId : ");
            sbS.append(i11);
            LogTagBuildersKt.info(workspaceViewModel, sbS.toString());
            int size = sparseIntArray.size();
            int i14 = 0;
            while (i14 < size) {
                int iKeyAt = sparseIntArray.keyAt(i14);
                int iValueAt = sparseIntArray.valueAt(i14);
                workspaceViewModel.f7589j0.setValue(Integer.valueOf(iKeyAt));
                i0Var.f(iValueAt);
                itemData.setContainerId(iValueAt);
                Context context = workspaceViewModel.f7577e;
                CoroutineScope viewModelScope = ViewModelKt.getViewModelScope(workspaceViewModel);
                StringBuilder sbS2 = android.support.v4.media.e.s("add new page rank=", iKeyAt, ", id=", iValueAt, " by addPostPosition, item=");
                sbS2.append(i0Var);
                sbS2.append(", defaultPageRank=");
                sbS2.append(iP);
                LogTagBuildersKt.infoToFile$default(workspaceViewModel, context, viewModelScope, sbS2.toString(), null, 8, null);
                i14++;
                iArr = iArr;
                sparseIntArray = sparseIntArray;
            }
        }
        int[] iArr2 = iArr;
        i0Var.g(iArr2[0]);
        i0Var.h(iArr2[1]);
        workspaceViewModel.f7578e0.add(i0Var);
        itemData.setPositionX(iArr2[0]);
        itemData.setPositionY(iArr2[1]);
        workspaceViewModel.f7618t.updateItem(itemData);
    }

    public static final void n(WorkspaceViewModel workspaceViewModel, b0 b0Var, PostPositionFrontHomeData postPositionFrontHomeData) {
        workspaceViewModel.getClass();
        int id2 = b0Var.getId();
        HoneyDataSource honeyDataSource = workspaceViewModel.f7618t;
        ItemData honeyData = honeyDataSource.getHoneyData(id2);
        if (honeyData != null) {
            String type = HoneyType.WORKSPACE.getType();
            DisplayType displayType = DisplayType.COVER;
            ItemGroupData honeyGroupData = honeyDataSource.getHoneyGroupData(HoneyType.PAGE.getType(), ((ItemGroupData) nm.m.H0(honeyDataSource.getHoneyGroupData(type, displayType))).getId(), postPositionFrontHomeData.getPageIndex(), displayType);
            if (honeyGroupData != null) {
                honeyData.setContainerId(honeyGroupData.getId());
                honeyData.setContainerType(ContainerType.ITEM_GROUP);
                honeyDataSource.updateItem(honeyData);
            }
        }
    }

    public static final void o(WorkspaceViewModel workspaceViewModel, b0 b0Var, PostPositionHomeData postPositionHomeData) {
        workspaceViewModel.getClass();
        int id2 = b0Var.getId();
        HoneyDataSource honeyDataSource = workspaceViewModel.f7618t;
        ItemData honeyData = honeyDataSource.getHoneyData(id2);
        if (honeyData != null) {
            String type = HoneyType.WORKSPACE.getType();
            DisplayType displayType = DisplayType.MAIN;
            ItemGroupData honeyGroupData = honeyDataSource.getHoneyGroupData(HoneyType.PAGE.getType(), ((ItemGroupData) nm.m.H0(honeyDataSource.getHoneyGroupData(type, displayType))).getId(), postPositionHomeData.getPageIndex(), displayType);
            if (honeyGroupData != null) {
                honeyData.setContainerId(honeyGroupData.getId());
                honeyData.setContainerType(ContainerType.ITEM_GROUP);
                honeyDataSource.updateItem(honeyData);
            }
        }
    }

    public static void v(WorkspaceViewModel workspaceViewModel, int i6, List list, boolean z2, boolean z3) {
        workspaceViewModel.getClass();
        gi.k.m(list, "dragItemList");
        i0 i0VarH0 = workspaceViewModel.h0(i6);
        if (i0VarH0 != null) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                DragItem dragItem = (DragItem) it.next();
                LogTagBuildersKt.info(workspaceViewModel, "addToExistFolder source:" + dragItem.getItem() + "  target:" + i0VarH0);
                BaseItem item = dragItem.getItem();
                IconItem iconItem = item instanceof IconItem ? (IconItem) item : null;
                if (iconItem != null) {
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModel), null, null, new y(i0VarH0, iconItem, z2, z3, true, null), 3, null);
                    i0 i0VarH1 = workspaceViewModel.h0(iconItem.getId());
                    if (i0VarH1 != null) {
                        workspaceViewModel.f7578e0.remove(i0VarH1);
                    }
                }
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static i0 w(WorkspaceViewModel workspaceViewModel, List list, int i6, boolean z2, boolean z3, f fVar, String str, int i10) {
        kotlin.jvm.internal.v vVar;
        String str2;
        boolean z9;
        boolean z10 = (i10 & 4) != 0 ? false : z2;
        boolean z11 = true;
        boolean z12 = (i10 & 8) != 0 ? true : z3;
        boolean z13 = (i10 & 16) != 0;
        f fVar2 = (i10 & 32) != 0 ? null : fVar;
        String str3 = (i10 & 64) != 0 ? null : str;
        workspaceViewModel.getClass();
        gi.k.m(list, "baseItems");
        kotlin.jvm.internal.v vVar2 = new kotlin.jvm.internal.v();
        int i11 = 0;
        for (Object obj : list) {
            int i12 = i11 + 1;
            if (i11 < 0) {
                uh.a.k0();
                throw null;
            }
            BaseItem baseItem = (BaseItem) obj;
            StringBuilder sbS = android.support.v4.media.e.s("AddToHome : ", baseItem.getId(), ", defaultPageRank = ", i6, ", update = ");
            sbS.append(z10);
            LogTagBuildersKt.info(workspaceViewModel, sbS.toString());
            l9.d dVar = new l9.d(workspaceViewModel.f7588j);
            SparseIntArray sparseIntArray = new SparseIntArray();
            ObservableArrayList observableArrayList = workspaceViewModel.f7578e0;
            MutableLiveData mutableLiveData = workspaceViewModel.D1;
            T value = mutableLiveData.getValue();
            gi.k.j(value);
            int i13 = ((Point) value).x;
            T value2 = mutableLiveData.getValue();
            gi.k.j(value2);
            SparseIntArray sparseIntArray2 = sparseIntArray;
            boolean z14 = z10;
            BaseItem baseItem2 = baseItem;
            int[] iArrE = dVar.e(observableArrayList, sparseIntArray, baseItem, i6, i13, ((Point) value2).y, (workspaceViewModel.U1 && workspaceViewModel.f7603o.isFirstLoading()) ? z11 ? 1 : 0 : false);
            if (iArrE[z11 ? 1 : 0] == -1 || iArrE[2] == -1) {
                vVar = vVar2;
                str2 = str3;
                z9 = z14;
            } else {
                int size = sparseIntArray2.size();
                int i14 = 0;
                while (i14 < size) {
                    SparseIntArray sparseIntArray3 = sparseIntArray2;
                    int iKeyAt = sparseIntArray3.keyAt(i14);
                    int iValueAt = sparseIntArray3.valueAt(i14);
                    LogTagBuildersKt.info(workspaceViewModel, "AddToHome newpage rank=" + iKeyAt + ", id=" + iValueAt);
                    int i15 = i11;
                    workspaceViewModel.f7589j0.setValue(Integer.valueOf(iKeyAt));
                    vVar2.f16615e = z11;
                    Context context = workspaceViewModel.f7577e;
                    CoroutineScope viewModelScope = ViewModelKt.getViewModelScope(workspaceViewModel);
                    StringBuilder sbS2 = android.support.v4.media.e.s("add new page rank=", iKeyAt, ", id=", iValueAt, " by addToHome, baseItem=");
                    sbS2.append(baseItem2);
                    sbS2.append(", defaultPageRank=");
                    sbS2.append(i6);
                    LogTagBuildersKt.infoToFile$default(workspaceViewModel, context, viewModelScope, sbS2.toString(), null, 8, null);
                    i14++;
                    z11 = true;
                    i6 = i6;
                    sparseIntArray2 = sparseIntArray3;
                    str3 = str3;
                    baseItem2 = baseItem2;
                    vVar2 = vVar2;
                    i11 = i15;
                }
                int i16 = i11;
                kotlin.jvm.internal.v vVar3 = vVar2;
                str2 = str3;
                BaseItem baseItem3 = baseItem2;
                z9 = z14;
                i0 i0VarD = workspaceViewModel.D(baseItem3, iArrE[0], iArrE[1], iArrE[2], z9, z13);
                if (uh.a.F(list) != i16 || str2 == null) {
                    vVar = vVar3;
                } else {
                    vVar = vVar3;
                    workspaceViewModel.e0().c(str2, vVar.f16615e);
                }
                if (baseItem3 instanceof PairAppsItem) {
                    k kVarE0 = workspaceViewModel.e0();
                    Iterator<T> it = ((PairAppsItem) baseItem3).getChildren().iterator();
                    String str4 = "";
                    while (it.hasNext()) {
                        str4 = ((Object) str4) + ((PairAppsItem.PairAppChildren) it.next()).getComponentKey().getComponentName().getPackageName() + " ";
                    }
                    k.e(kVarE0, SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.ADD_PAIR_APPS, 0L, str4, null, 20);
                }
                if (z12) {
                    workspaceViewModel.R1.mo181invoke();
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModel), null, null, new z(fVar2, i0VarD, workspaceViewModel, iArrE, vVar, null), 3, null);
                }
                if (list.size() == 1) {
                    return i0VarD;
                }
                z11 = true;
            }
            vVar2 = vVar;
            str3 = str2;
            z10 = z9;
            i11 = i12;
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public final Object A(int i6, Continuation continuation) {
        pf.c0 c0Var;
        String component_name_oem;
        String component_name_tdialer;
        i0 i0Var;
        pf.c0 c0Var2;
        boolean z2;
        Object next;
        WorkspaceViewModel workspaceViewModel = this;
        if (continuation instanceof pf.c0) {
            c0Var = (pf.c0) continuation;
            int i10 = c0Var.f20033k;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c0Var.f20033k = i10 - Integer.MIN_VALUE;
            } else {
                c0Var = new pf.c0(workspaceViewModel, continuation);
            }
        } else {
            c0Var = new pf.c0(workspaceViewModel, continuation);
        }
        Object obj = c0Var.f20031i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = c0Var.f20033k;
        mm.n nVar = mm.n.f17980a;
        int i12 = 1;
        if (i11 == 0) {
            uh.a.l0(obj);
            if (i6 == 0) {
                ChangeDialer.Companion companion = ChangeDialer.Companion;
                component_name_oem = companion.getCOMPONENT_NAME_OEM();
                gi.k.l(component_name_oem, "ChangeDialer.COMPONENT_NAME_OEM");
                component_name_tdialer = companion.getCOMPONENT_NAME_TDIALER();
                gi.k.l(component_name_tdialer, "ChangeDialer.COMPONENT_NAME_TDIALER");
            } else {
                if (i6 != 1) {
                    LogTagBuildersKt.info(workspaceViewModel, "wrong value with T Dialer settings");
                    return nVar;
                }
                ChangeDialer.Companion companion2 = ChangeDialer.Companion;
                component_name_oem = companion2.getCOMPONENT_NAME_TDIALER();
                gi.k.l(component_name_oem, "ChangeDialer.COMPONENT_NAME_TDIALER");
                String component_name_oem2 = companion2.getCOMPONENT_NAME_OEM();
                gi.k.l(component_name_oem2, "ChangeDialer.COMPONENT_NAME_OEM");
                component_name_tdialer = component_name_oem2;
            }
            Iterator it = workspaceViewModel.f0.iterator();
            while (true) {
                boolean zHasNext = it.hasNext();
                ChangeDialer changeDialer = workspaceViewModel.I;
                CoverSyncHelper coverSyncHelper = workspaceViewModel.E;
                if (!zHasNext) {
                    changeDialer.clearNeedToChangeWorkspacePref(CoverSyncHelper.getCurrentDisplay$default(coverSyncHelper, false, i12, null));
                    return nVar;
                }
                i0Var = (i0) it.next();
                if (i0Var instanceof b0) {
                    b0 b0Var = (b0) i0Var;
                    if (gi.k.d(b0Var.f16896m.getComponent().getComponentName().flattenToShortString(), component_name_oem)) {
                        DisplayType currentDisplay$default = CoverSyncHelper.getCurrentDisplay$default(coverSyncHelper, false, i12, null);
                        StringBuilder sbM = i4.e.m("changeDialer, ", component_name_oem, " -> ", component_name_tdialer, " in ");
                        sbM.append(currentDisplay$default);
                        sbM.append(" workspace");
                        LogTagBuildersKt.info(workspaceViewModel, sbM.toString());
                        AppItem appItem = b0Var.f16896m;
                        appItem.setComponent(new ComponentKey(component_name_tdialer, appItem.getComponent().getUser()));
                        gi.k.l(i0Var, ParserConstants.TAG_ITEM);
                        ((q) workspaceViewModel.f7588j).D(i0Var);
                        c0Var.f20029e = workspaceViewModel;
                        c0Var.f20030h = i0Var;
                        c0Var.f20033k = i12;
                        if (workspaceViewModel.U0(((b0) i0Var).f16896m, c0Var) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                } else {
                    if (i0Var instanceof lf.d0) {
                        lf.d0 d0Var = (lf.d0) i0Var;
                        Set<IconItem> setKeySet = d0Var.f16911m.getChildren().keySet();
                        ArrayList arrayList = new ArrayList();
                        for (Object obj2 : setKeySet) {
                            pf.c0 c0Var3 = c0Var;
                            if (obj2 instanceof AppItem) {
                                arrayList.add(obj2);
                            }
                            c0Var = c0Var3;
                        }
                        c0Var2 = c0Var;
                        if (arrayList.isEmpty()) {
                            z2 = false;
                            break;
                        }
                        Iterator it2 = arrayList.iterator();
                        while (true) {
                            if (!it2.hasNext()) {
                                z2 = false;
                                break;
                            }
                            if (gi.k.d(((AppItem) it2.next()).getComponent().getComponentName().flattenToShortString(), component_name_tdialer)) {
                                z2 = true;
                                break;
                            }
                        }
                        if (z2) {
                            return nVar;
                        }
                        Set<IconItem> setKeySet2 = d0Var.f16911m.getChildren().keySet();
                        ArrayList arrayList2 = new ArrayList();
                        for (Object obj3 : setKeySet2) {
                            if (obj3 instanceof AppItem) {
                                arrayList2.add(obj3);
                            }
                        }
                        Iterator it3 = arrayList2.iterator();
                        do {
                            if (!it3.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it3.next();
                        } while (!gi.k.d(((AppItem) next).getComponent().getComponentName().flattenToShortString(), component_name_oem));
                        AppItem appItem2 = (AppItem) next;
                        if (appItem2 != null) {
                            LogTagBuildersKt.info(workspaceViewModel, "changeDialer, " + component_name_oem + " -> " + component_name_tdialer + " in workspace folder");
                            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new pf.d0(this, i6, i0Var, appItem2, component_name_tdialer, null), 3, null);
                            changeDialer.clearNeedToChangeWorkspacePref(CoverSyncHelper.getCurrentDisplay$default(coverSyncHelper, false, 1, null));
                            return nVar;
                        }
                        i12 = 1;
                    }
                    it = it;
                    c0Var = c0Var2;
                }
                c0Var2 = c0Var;
                it = it;
                c0Var = c0Var2;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i0 i0Var2 = c0Var.f20030h;
            WorkspaceViewModel workspaceViewModel2 = c0Var.f20029e;
            uh.a.l0(obj);
            i0Var = i0Var2;
            workspaceViewModel = workspaceViewModel2;
        }
        PackageEventOperator packageEventOperator = workspaceViewModel.f7591k;
        gi.k.l(i0Var, ParserConstants.TAG_ITEM);
        packageEventOperator.updateBadgeDirectly(i0Var);
        workspaceViewModel.I.clearNeedToChangeWorkspacePref(CoverSyncHelper.getCurrentDisplay$default(workspaceViewModel.E, false, i12, null));
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object B(int i6, Continuation continuation) {
        g0 g0Var;
        kotlin.jvm.internal.z zVar;
        if (continuation instanceof g0) {
            g0Var = (g0) continuation;
            int i10 = g0Var.f20082j;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                g0Var.f20082j = i10 - Integer.MIN_VALUE;
            } else {
                g0Var = new g0(this, continuation);
            }
        } else {
            g0Var = new g0(this, continuation);
        }
        Object obj = g0Var.f20080h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = g0Var.f20082j;
        if (i11 == 0) {
            uh.a.l0(obj);
            ItemData honeyData = this.f7618t.getHoneyData(i6);
            if (honeyData == null) {
                LogTagBuildersKt.warn(this, "item is not exist in DB. " + i6);
                return null;
            }
            kotlin.jvm.internal.z zVar2 = new kotlin.jvm.internal.z();
            Job jobLaunch$default = BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new j0(honeyData, zVar2, this, i6, null), 3, null);
            g0Var.f20079e = zVar2;
            g0Var.f20082j = 1;
            if (jobLaunch$default.join(g0Var) == coroutine_suspended) {
                return coroutine_suspended;
            }
            zVar = zVar2;
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            zVar = g0Var.f20079e;
            uh.a.l0(obj);
        }
        return zVar.f16619e;
    }

    public final void B0(String str, List list) {
        Object next;
        gi.k.m(list, "baseItems");
        LogTagBuildersKt.info(this, "removeFromHome it = " + list);
        Iterator it = list.iterator();
        while (it.hasNext()) {
            BaseItem baseItem = (BaseItem) it.next();
            ObservableArrayList observableArrayList = this.f7578e0;
            Iterator<T> it2 = observableArrayList.iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
            } while (!(((i0) next).getId() == baseItem.getId()));
            i0 i0Var = (i0) next;
            if (i0Var != null) {
                boolean z2 = i0Var instanceof lf.g0;
                if (z2) {
                    e eVar = this.u1;
                    if (eVar == null) {
                        gi.k.Z("stackedWidgetUpdateRunnable");
                        throw null;
                    }
                    eVar.invoke(Integer.valueOf(i0Var.getId()), o.f18313e);
                }
                L0(i0Var);
                observableArrayList.remove(i0Var);
                boolean z3 = i0Var instanceof lf.h0;
                b bVar = this.f7588j;
                if (z3) {
                    H((lf.h0) i0Var, "removeFromHome(" + str + ")");
                } else if (i0Var instanceof lf.d0) {
                    int id2 = i0Var.getId();
                    q qVar = (q) bVar;
                    qVar.getClass();
                    LinkedHashSet linkedHashSet = new LinkedHashSet();
                    ContainerType containerType = ContainerType.FOLDER;
                    HoneyDataSource honeyDataSource = qVar.f15621i;
                    for (ItemData itemData : honeyDataSource.getHoneyData(containerType, id2)) {
                        honeyDataSource.deleteItem(itemData, "delete folder's item");
                        ItemDataExtensionKt.getDeepShortcutProfileId(itemData, linkedHashSet);
                    }
                    Iterator it3 = linkedHashSet.iterator();
                    while (it3.hasNext()) {
                        qVar.G(((Number) it3.next()).intValue());
                    }
                    this.f7621u.writeRemoveFolderIdToPostPositionPref(((lf.d0) i0Var).f16911m, this.B.getCurrentDisplay().getValue());
                } else if (z2) {
                    ResizableFrameHolder.clearResizeFrameIfExists$default(this.C, null, 1, null);
                }
                ((q) bVar).i(i0Var, str == null ? "removeFromHome" : str);
            }
        }
    }

    public final void C(List list) {
        gi.k.m(list, FieldName.ITEMS);
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new l0(this, list, null), 3, null);
    }

    public final void C0(int i6, String str) {
        gi.k.m(str, "reason");
        b bVar = this.f7588j;
        int iT = ((q) bVar).t(i6, false);
        LogTagBuildersKt.info(this, "removePageWithItems, rank = " + iT + ", id = " + i6);
        if (i6 == -1) {
            return;
        }
        q qVar = (q) bVar;
        qVar.j(iT, str);
        ArrayList<i0> arrayList = new ArrayList();
        ObservableArrayList observableArrayList = this.f7578e0;
        for (Object obj : observableArrayList) {
            if (((i0) obj).c() == i6) {
                arrayList.add(obj);
            }
        }
        for (i0 i0Var : arrayList) {
            if (i0Var instanceof lf.g0) {
                e eVar = this.u1;
                if (eVar == null) {
                    gi.k.Z("stackedWidgetUpdateRunnable");
                    throw null;
                }
                eVar.invoke(Integer.valueOf(((lf.g0) i0Var).f16933m), o.f18313e);
            } else if (i0Var instanceof lf.h0) {
                H((lf.h0) i0Var, "processAndRemoveItems");
            }
            observableArrayList.remove(i0Var);
        }
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new g2(this, iT, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new e2(this, null), 3, null);
        this.f7589j0.setValue(Integer.valueOf(qVar.n().size() - 1));
        S0(N());
    }

    public final i0 D(BaseItem baseItem, int i6, int i10, int i11, boolean z2, boolean z3) {
        Object next;
        boolean z9;
        FolderItem folderItemCopy$default;
        MutableLiveData<Drawable> icon;
        Drawable.ConstantState constantState;
        Object next2;
        gi.k.m(baseItem, "baseItem");
        ObservableArrayList observableArrayList = this.f7578e0;
        Iterator it = observableArrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((i0) next).getId() == baseItem.getId()));
        i0 i0Var = (i0) next;
        if (i0Var != null) {
            if (!z2) {
                return i0Var;
            }
            ArrayList arrayList = this.f7593k1;
            Iterator it2 = arrayList.iterator();
            do {
                if (!it2.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it2.next();
            } while (!(((i0) next2).getId() == i0Var.getId()));
            i0 i0Var2 = (i0) next2;
            if (i0Var2 != null) {
                arrayList.remove(i0Var2);
                LogTagBuildersKt.info(this, "CreateNewItem, remove item in existDroppedItems. " + i0Var2);
            }
            observableArrayList.remove(i0Var);
        }
        boolean z10 = baseItem instanceof AppItem;
        b bVar = this.f7588j;
        if (z10) {
            z9 = !z2 || baseItem.getId() == -1;
            int iQ = z9 ? ((q) bVar).q() : baseItem.getId();
            if (z9) {
                Drawable value = ((AppItem) baseItem).getIcon().getValue();
                icon = new MutableLiveData<>((value == null || (constantState = value.getConstantState()) == null) ? null : constantState.newDrawable());
            } else {
                icon = ((AppItem) baseItem).getIcon();
            }
            MutableLiveData<Drawable> mutableLiveData = icon;
            AppItem appItem = (AppItem) baseItem;
            IconState value2 = appItem.getIconState().getValue();
            if (value2 == null) {
                value2 = IconState.NONE;
            }
            b0 b0Var = new b0(AppItem.copy$default(appItem, iQ, mutableLiveData, null, null, null, null, null, new MutableLiveData(appItem.getSupplier().getValue()), new MutableLiveData(value2), null, null, null, null, null, null, false, 0, 130684, null), i6, i10, i11);
            b0Var.f16963h = z3;
            observableArrayList.add(b0Var);
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), this.f7597m, null, new o0(z9, this, b0Var, null), 2, null);
            return b0Var;
        }
        if (baseItem instanceof WidgetItem) {
            WidgetItem widgetItem = (WidgetItem) baseItem;
            return G(i6, widgetItem.getAppWidgetId(), widgetItem.getComponent(), i10, i11, widgetItem.getSpanX(), widgetItem.getSpanY(), widgetItem.getUser(), baseItem.getId(), z2);
        }
        if (baseItem instanceof PendingItem) {
            PendingItem pendingItem = (PendingItem) baseItem;
            if (!pendingItem.isShortcut()) {
                int widgetId = pendingItem.getWidgetId();
                String strFlattenToShortString = pendingItem.getComponentName().flattenToShortString();
                gi.k.l(strFlattenToShortString, "baseItem.componentName.flattenToShortString()");
                return G(i6, widgetId, strFlattenToShortString, i10, i11, pendingItem.getSpanX(), pendingItem.getSpanY(), pendingItem.getUser(), -1, false);
            }
        } else if (!(baseItem instanceof StackedWidgetItem)) {
            if (baseItem instanceof ShortcutItem) {
                ShortcutItem shortcutItem = (ShortcutItem) baseItem;
                z9 = !z2 || shortcutItem.getId() == -1;
                int iQ2 = z9 ? ((q) bVar).q() : shortcutItem.getId();
                i0 c0Var = shortcutItem.isDeepShortcut() ? new c0(shortcutItem.copy((65534 & 1) != 0 ? shortcutItem.getId() : iQ2, (65534 & 2) != 0 ? shortcutItem.getIcon() : null, (65534 & 4) != 0 ? shortcutItem.getLabel() : null, (65534 & 8) != 0 ? shortcutItem.getContrastWord() : null, (65534 & 16) != 0 ? shortcutItem.getBadgeCount() : null, (65534 & 32) != 0 ? shortcutItem.getBadgeType() : null, (65534 & 64) != 0 ? shortcutItem.getStyle() : null, (65534 & 128) != 0 ? shortcutItem.getSupplier() : null, (65534 & 256) != 0 ? shortcutItem.getIconState() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? shortcutItem.getDrag() : null, (65534 & 1024) != 0 ? shortcutItem.getMultiSelectMode() : null, (65534 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? shortcutItem.getShowMinusButton() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? shortcutItem.getIconBySoftwareConfig() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? shortcutItem._intent : null, (65534 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? shortcutItem.user : null, (65534 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? shortcutItem.bundle : null), i6, i10, i11) : new f0(shortcutItem.copy((65534 & 1) != 0 ? shortcutItem.getId() : iQ2, (65534 & 2) != 0 ? shortcutItem.getIcon() : null, (65534 & 4) != 0 ? shortcutItem.getLabel() : null, (65534 & 8) != 0 ? shortcutItem.getContrastWord() : null, (65534 & 16) != 0 ? shortcutItem.getBadgeCount() : null, (65534 & 32) != 0 ? shortcutItem.getBadgeType() : null, (65534 & 64) != 0 ? shortcutItem.getStyle() : null, (65534 & 128) != 0 ? shortcutItem.getSupplier() : null, (65534 & 256) != 0 ? shortcutItem.getIconState() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? shortcutItem.getDrag() : null, (65534 & 1024) != 0 ? shortcutItem.getMultiSelectMode() : null, (65534 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? shortcutItem.getShowMinusButton() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? shortcutItem.getIconBySoftwareConfig() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? shortcutItem._intent : null, (65534 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? shortcutItem.user : null, (65534 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? shortcutItem.bundle : null), i6, i10, i11);
                if (c0Var.getItem() instanceof ShortcutItem) {
                    BaseItem item = c0Var.getItem();
                    gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.ShortcutItem");
                    ((ShortcutItem) item).updateIconState(this.w, this.f7585i, this.L);
                }
                c0Var.f16963h = true;
                observableArrayList.add(c0Var);
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), this.f7597m, null, new r0(this, c0Var, z9, null), 2, null);
                return c0Var;
            }
            if (baseItem instanceof FolderItem) {
                z9 = !z2 || baseItem.getId() == -1;
                int iQ3 = z9 ? ((q) bVar).q() : baseItem.getId();
                if (z9) {
                    IconItemDataCreator iconItemDataCreator = this.f7615s;
                    FolderItem folderItem = (FolderItem) baseItem;
                    Integer value3 = folderItem.getColor().getValue();
                    gi.k.j(value3);
                    folderItemCopy$default = iconItemDataCreator.createFolderItem(iQ3, (916 & 2) != 0 ? -1 : value3.intValue(), (916 & 4) != 0 ? null : null, (916 & 8) != 0 ? "" : (String) folderItem.getLabel().getValue(), (916 & 16) == 0 ? null : null, (916 & 32) != 0 ? 0 : folderItem.getOptions(), (916 & 64) != 0 ? new LinkedHashMap() : null, (916 & 128) != 0 ? UserHandleWrapper.INSTANCE.getMyUserId() : 0, (916 & 256) != 0 ? IconItemDataCreator.AnonymousClass1.INSTANCE : null, (916 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? IconItemDataCreator.C02722.INSTANCE : new pf.h0(this, 3));
                } else {
                    folderItemCopy$default = FolderItem.copy$default((FolderItem) baseItem, iQ3, null, 0, null, null, null, null, null, null, null, null, null, null, null, null, 0, null, null, null, 524286, null);
                    folderItemCopy$default.getFolderEvent().setRemoveFolder(new pf.h0(this, 4));
                }
                lf.d0 d0Var = new lf.d0(folderItemCopy$default, i6, i10, i11);
                d0Var.f16963h = true;
                observableArrayList.add(d0Var);
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new p0(z9, baseItem, folderItemCopy$default, this, d0Var, null), 3, null);
                return d0Var;
            }
            if (baseItem instanceof PairAppsItem) {
                PairAppsItem pairAppsItem = (PairAppsItem) baseItem;
                z9 = !z2 || pairAppsItem.getId() == -1;
                e0 e0Var = new e0(pairAppsItem.copy((16382 & 1) != 0 ? pairAppsItem.getId() : z9 ? ((q) bVar).q() : pairAppsItem.getId(), (16382 & 2) != 0 ? pairAppsItem.getIcon() : null, (16382 & 4) != 0 ? pairAppsItem.getLabel() : null, (16382 & 8) != 0 ? pairAppsItem.getContrastWord() : null, (16382 & 16) != 0 ? pairAppsItem.getBadgeCount() : null, (16382 & 32) != 0 ? pairAppsItem.getBadgeType() : null, (16382 & 64) != 0 ? pairAppsItem.getStyle() : null, (16382 & 128) != 0 ? pairAppsItem.getSupplier() : null, (16382 & 256) != 0 ? pairAppsItem.getIconState() : null, (16382 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? pairAppsItem.getDrag() : null, (16382 & 1024) != 0 ? pairAppsItem.getMultiSelectMode() : null, (16382 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? pairAppsItem.getShowMinusButton() : null, (16382 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? pairAppsItem.getIconBySoftwareConfig() : null, (16382 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? pairAppsItem.data : null), i6, i10, i11);
                observableArrayList.add(e0Var);
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), this.f7597m, null, new q0(z9, this, e0Var, null), 2, null);
                return e0Var;
            }
        }
        return null;
    }

    public final void D0(ArrayMap arrayMap, int i6, int i10) {
        boolean z2;
        Object obj;
        Object next;
        i0 i0VarI;
        LogTagBuildersKt.info(this, "swpSolution map = " + arrayMap);
        ArrayList<i0> arrayList = new ArrayList();
        ObservableArrayList observableArrayList = this.X0;
        arrayList.addAll(observableArrayList);
        observableArrayList.clear();
        ArrayList arrayList2 = new ArrayList();
        ArrayList<i0> arrayList3 = new ArrayList();
        Iterator<T> it = this.f7578e0.iterator();
        while (true) {
            z2 = true;
            if (!it.hasNext()) {
                break;
            }
            Object next2 = it.next();
            if (((i0) next2).c() == Y(i6)) {
                arrayList3.add(next2);
            }
        }
        for (i0 i0Var : arrayList3) {
            CellAndSpan cellAndSpan = (CellAndSpan) arrayMap.get(new Point(i0Var.d(), i0Var.e()));
            if (cellAndSpan != null && (i10 == -1 || i0Var.getId() != i10)) {
                if (cellAndSpan.getCellX() != i0Var.d() || cellAndSpan.getCellY() != i0Var.e()) {
                    if (i0Var instanceof b0) {
                        i0VarI = b0.i((b0) i0Var);
                    } else if (i0Var instanceof lf.d0) {
                        i0VarI = lf.d0.i((lf.d0) i0Var);
                    } else if (i0Var instanceof f0) {
                        i0VarI = f0.i((f0) i0Var);
                    } else if (i0Var instanceof c0) {
                        i0VarI = c0.i((c0) i0Var);
                    } else if (i0Var instanceof e0) {
                        i0VarI = e0.i((e0) i0Var);
                    } else if (i0Var instanceof lf.h0) {
                        i0VarI = lf.h0.i((lf.h0) i0Var, cellAndSpan.getSpanX(), cellAndSpan.getSpanY(), 999);
                    } else {
                        if (!(i0Var instanceof lf.g0)) {
                            throw new androidx.fragment.app.y();
                        }
                        i0VarI = lf.g0.i((lf.g0) i0Var, cellAndSpan.getSpanX(), cellAndSpan.getSpanY(), 1017);
                    }
                    i0VarI.g(cellAndSpan.getCellX());
                    i0VarI.h(cellAndSpan.getCellY());
                    i0VarI.f16964i = z2;
                    arrayList2.add(i0VarI);
                    int id2 = i0VarI.getId();
                    int iD = i0Var.d();
                    int iE = i0Var.e();
                    int cellX = cellAndSpan.getCellX();
                    int cellY = cellAndSpan.getCellY();
                    StringBuilder sbS = android.support.v4.media.e.s("reorder, id =", id2, "=", iD, ",");
                    i4.e.u(sbS, iE, "->", cellX, ",");
                    sbS.append(cellY);
                    LogTagBuildersKt.info(this, sbS.toString());
                    z2 = true;
                }
            }
        }
        ArrayList arrayList4 = new ArrayList();
        for (i0 i0Var2 : arrayList) {
            Iterator it2 = arrayList2.iterator();
            do {
                obj = null;
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
            } while (!(((i0) next).getId() == i0Var2.getId()));
            if (((i0) next) == null) {
                for (Object obj2 : this.f0) {
                    if (i0Var2.getId() == ((i0) obj2).getId()) {
                        obj = obj2;
                        break;
                    }
                }
                i0 i0Var3 = (i0) obj;
                if (i0Var3 != null) {
                    i0Var2.g(i0Var3.d());
                    i0Var2.h(i0Var3.e());
                    i0Var2.setSpanX(i0Var3.getSpanX());
                    i0Var2.setSpanY(i0Var3.getSpanY());
                    i0Var2.f16964i = false;
                }
                arrayList4.add(i0Var2);
            }
        }
        LogTagBuildersKt.info(this, "size of items to rollback after reorder : " + arrayList4.size());
        arrayList2.addAll(arrayList4);
        observableArrayList.addAll(arrayList2);
        observableArrayList.removeAll(nm.m.a1(arrayList4));
    }

    public final void E0() {
        this.f7613r0.setValue(Float.valueOf(1.0f));
        Float fValueOf = Float.valueOf(0.0f);
        this.f7629x0.setValue(fValueOf);
        this.D0.setValue(fValueOf);
        this.J0.setValue(8);
        this.H0.setValue(fValueOf);
        this.f7601n0.setValue(fValueOf);
        this.Q0.setValue(new mm.f(Boolean.FALSE, fValueOf));
        this.f7624v0.setValue(nm.u.s0(this.f7573c0, HomeScreen.Normal.INSTANCE));
    }

    public final void F(i0 i0Var) {
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new s0(this, i0Var, null), 3, null);
    }

    public final void F0() {
        Object next;
        i0 i0Var;
        ArrayList<i0> arrayList = this.f7593k1;
        for (i0 i0Var2 : arrayList) {
            Iterator<T> it = this.f7578e0.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                } else {
                    next = it.next();
                    i0Var = (i0) next;
                }
            } while (!(i0Var.getId() == i0Var2.getId() && !(i0Var.d() == i0Var2.d() && i0Var.e() == i0Var2.e() && i0Var.c() == i0Var2.c())));
            i0 i0Var3 = (i0) next;
            if (i0Var3 != null) {
                int id2 = i0Var2.getId();
                int iD = i0Var3.d();
                int iE = i0Var3.e();
                int iD2 = i0Var2.d();
                int iE2 = i0Var2.e();
                StringBuilder sbS = android.support.v4.media.e.s("revertDropItems  ", id2, " = (", iD, ", ");
                i4.e.u(sbS, iE, ") -> (", iD2, ", ");
                sbS.append(iE2);
                sbS.append(")");
                LogTagBuildersKt.info(this, sbS.toString());
                i0Var3.g(i0Var2.d());
                i0Var3.h(i0Var2.e());
                i0Var3.f(i0Var2.c());
            }
        }
        arrayList.clear();
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0012  */
    public final lf.h0 G(int i6, int i10, String str, int i11, int i12, int i13, int i14, UserHandle userHandle, int i15, boolean z2) {
        int iQ;
        boolean z3;
        if (z2) {
            iQ = i15;
            if (iQ != -1) {
                z3 = false;
            }
            if (z3) {
                iQ = ((q) this.f7588j).q();
            }
            lf.h0 h0Var = new lf.h0(iQ, i10, str, i13, i14, i6, i11, i12, userHandle);
            this.f7578e0.add(h0Var);
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), this.f7597m, null, new t0(z3, this, h0Var, null), 2, null);
            return h0Var;
        }
        iQ = i15;
        z3 = true;
        if (z3) {
            iQ = ((q) this.f7588j).q();
        }
        lf.h0 h0Var2 = new lf.h0(iQ, i10, str, i13, i14, i6, i11, i12, userHandle);
        this.f7578e0.add(h0Var2);
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), this.f7597m, null, new t0(z3, this, h0Var2, null), 2, null);
        return h0Var2;
    }

    public final void G0() {
        this.f7591k.runPendingPackageOperation(this.M, ViewModelKt.getViewModelScope(this), new h2(this));
    }

    public final void H(lf.h0 h0Var, String str) {
        this.N.deleteAppWidgetId(h0Var.f16951n, "deleteAppWidget-" + str);
        ResizableFrameHolder.clearResizeFrameIfExists$default(this.C, null, 1, null);
    }

    public final void H0() {
        if (this.f7582g1.get() > 0) {
            this.f7590j1 = new of.b(this, 3);
        } else {
            y0();
        }
        HomeUpDataSource homeUp = this.f7609q.getHomeUp();
        if (homeUp.getEnabled().getValue().getEnabled()) {
            homeUp.updateGridData(new HomeUpDataSource.WorkspaceGrid(new Point(R(), S()), homeUp.getWorkspaceGrid().getValue().getDisableWidgetResize()));
        }
    }

    public final void I(int i6, int i10, int i11, View view, BaseItem baseItem, boolean z2, DragType dragType) {
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new u0(this, i6, i10, i11, baseItem, view, z2, dragType, null), 3, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void I0(Point point) {
        Bundle bundle;
        MutableStateFlow state = HoneySharedDataKt.getState(this.f7600n, SharedDataConstants.WORKSPACE_SHARED_STATE);
        if (state == null || (bundle = (Bundle) state.getValue()) == null) {
            return;
        }
        MutableLiveData mutableLiveData = this.C1;
        bundle.putParcelable(SharedDataConstants.WORKSPACE_CURRENT_GRID_KEY, point == null ? (Point) mutableLiveData.getValue() : point);
        if (point == null) {
            point = (Point) mutableLiveData.getValue();
        }
        LogTagBuildersKt.info(this, "save Workspace Grid State " + point);
    }

    public final boolean J(int i6, Point point, DragInfo dragInfo, mm.f fVar, Point point2, boolean z2) {
        gi.k.m(point, "droppedCell");
        gi.k.m(point2, "naiveDroppedCell");
        kotlin.jvm.internal.v vVar = new kotlin.jvm.internal.v();
        vVar.f16615e = z2;
        this.I1 = ((Number) fVar.f17966e).floatValue();
        this.J1 = ((Number) fVar.f17967h).floatValue();
        BaseItem item = dragInfo.getDragItems().get(0).getItem();
        Point point3 = new Point(1, 1);
        if (item instanceof SpannableItem) {
            SpannableItem spannableItem = (SpannableItem) item;
            point3.x = spannableItem.getSpanX();
            point3.y = spannableItem.getSpanY();
        } else if (item instanceof PendingItem) {
            PendingItem pendingItem = (PendingItem) item;
            if (!pendingItem.isShortcut()) {
                point3.x = pendingItem.getSpanX();
                point3.y = pendingItem.getSpanY();
            }
        }
        this.Z0.clear();
        this.P = false;
        W0();
        int iY = Y(i6);
        List<DragItem> dragItems = dragInfo.getDragItems();
        ArrayList<DragItem> arrayList = new ArrayList(cn.n.u0(dragItems, 10));
        Iterator<T> it = dragItems.iterator();
        while (it.hasNext()) {
            arrayList.add((DragItem) it.next());
        }
        kotlin.jvm.internal.v vVar2 = new kotlin.jvm.internal.v();
        int iP = P();
        for (DragItem dragItem : arrayList) {
            L(this.f7578e0, new q1(13, dragItem), new x0(this, iY, point, point3, point2, vVar2, dragItem, iP), new y0(dragInfo, dragItem, this, iY, point, point3, point2, vVar2, iP, vVar));
            point3 = point3;
            vVar2 = vVar2;
        }
        kotlin.jvm.internal.v vVar3 = vVar2;
        LogTagBuildersKt.info(this, "endReorder " + vVar3.f16615e);
        if (vVar3.f16615e) {
            this.f7593k1.clear();
            e0().b(dragInfo, vVar.f16615e);
        } else {
            F0();
        }
        this.f7596l1 = -1;
        this.f7599m1 = null;
        return vVar3.f16615e;
    }

    public final void J0(IconStyle iconStyle) {
        MutableStateFlow state = HoneySharedDataKt.getState(this.f7600n, SharedDataConstants.WORKSPACE_ICON_STYLE);
        if (state == null || iconStyle == null) {
            return;
        }
        state.setValue(iconStyle);
    }

    public final boolean K(int i6) {
        ObservableArrayList observableArrayList = this.f0;
        if ((observableArrayList instanceof Collection) && observableArrayList.isEmpty()) {
            return false;
        }
        Iterator<T> it = observableArrayList.iterator();
        while (it.hasNext()) {
            if (((i0) it.next()).c() == i6) {
                return true;
            }
        }
        return false;
    }

    public final void K0(Point point) {
        Bundle bundle;
        StateFlow stateFlow;
        StateFlow stateFlow2;
        if (point.x == 0 || point.y == 0) {
            LogTagBuildersKt.info(this, "View size is invalid");
            return;
        }
        s sVar = this.X;
        int iD = 0;
        int iC = (sVar == null || (stateFlow2 = sVar.f17051o) == null) ? 0 : ((lf.b) stateFlow2.getValue()).c() + ((lf.b) stateFlow2.getValue()).f();
        s sVar2 = this.X;
        if (sVar2 != null && (stateFlow = sVar2.f17051o) != null) {
            iD = ((lf.b) stateFlow.getValue()).d() + ((lf.b) stateFlow.getValue()).e();
        }
        Point point2 = new Point(point.x - iD, point.y - iC);
        MutableStateFlow state = HoneySharedDataKt.getState(this.f7600n, SharedDataConstants.WORKSPACE_SHARED_STATE);
        if (state == null || (bundle = (Bundle) state.getValue()) == null) {
            return;
        }
        bundle.putParcelable(SharedDataConstants.WORKSPACE_SIZE_KEY, point2);
        LogTagBuildersKt.info(this, "Save workspace width and height " + point2);
    }

    public final void L0(i0 i0Var) {
        ObservableArrayList observableArrayList = this.f7578e0;
        int iIndexOf = observableArrayList.indexOf(i0Var);
        if (iIndexOf < 0) {
            return;
        }
        i0Var.f16967l = true;
        observableArrayList.set(iIndexOf, i0Var);
    }

    public final MutableStateFlow M() {
        return this.f7616s0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void M0() {
        ObservableArrayList observableArrayList = this.f0;
        T value = this.D1.getValue();
        gi.k.j(value);
        Point point = (Point) value;
        um.a aVar = this.f7633y1;
        if (aVar != null) {
            this.E1 = new a(observableArrayList, point, this.f7588j, aVar);
        } else {
            gi.k.Z("widgetInfoRetriever");
            throw null;
        }
    }

    public final HoneyState N() {
        return this.L1 ? this.M1 : this.N1;
    }

    public final void N0(int i6) {
        if (gi.k.d(N(), HomeScreen.Normal.INSTANCE)) {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new k2(this, i6, null), 3, null);
        }
    }

    public final ClipDataHelper O() {
        ClipDataHelper clipDataHelper = this.clipDataHelper;
        if (clipDataHelper != null) {
            return clipDataHelper;
        }
        gi.k.Z("clipDataHelper");
        throw null;
    }

    public final void O0() {
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new l2(this, null), 3, null);
    }

    public final int P() {
        StateFlow<Integer> defaultCoverHomePage;
        DisplayType currentDisplay = this.E.getCurrentDisplay(this.X1);
        DisplayType displayType = DisplayType.COVER;
        PreferenceDataSource preferenceDataSource = this.f7609q;
        if (currentDisplay == displayType && (defaultCoverHomePage = preferenceDataSource.getDefaultCoverHomePage()) != null) {
            return defaultCoverHomePage.getValue().intValue();
        }
        return preferenceDataSource.getDefaultHomePage().getValue().intValue();
    }

    public final void P0(PendingItem pendingItem) {
        Intent intent = new Intent("android.intent.action.CREATE_SHORTCUT");
        intent.setComponent(pendingItem.getComponentName());
        pendingItem.setIntent(intent);
        c cVar = this.f7617s1;
        if (cVar == null) {
            gi.k.Z("shortcutConfigurationRunnable");
            throw null;
        }
        cVar.invoke(intent);
        this.f7605o1 = pendingItem;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final boolean Q(int[] iArr, int i6, int i10, int i11, int i12, int i13, Point point, boolean z2) {
        boolean z3;
        gi.k.m(point, "naiveDroppedCell");
        l9.d dVar = new l9.d(this.f7588j);
        int i14 = i10;
        if (i14 == -1) {
            i14 = point.x;
        }
        int i15 = i14;
        int i16 = i11 == -1 ? point.y : i11;
        T value = this.D1.getValue();
        gi.k.j(value);
        int i17 = ((Point) value).x;
        T value2 = this.D1.getValue();
        gi.k.j(value2);
        int i18 = ((Point) value2).y;
        boolean[][] cells = l9.d.f(this.f7578e0, i6, i17, i18).getCells();
        if (!z2) {
            return dVar.c(iArr, i15, i16, i12, i13, i17, i18, cells);
        }
        synchronized (dVar) {
            gi.k.m(cells, "occupied");
            boolean z9 = true;
            if (i15 < 0 || i15 >= i17 || i16 < 0 || i16 >= i18) {
                return false;
            }
            if ((cells.length == i17 && cells[0].length == i18) ? false : true) {
                return false;
            }
            int i19 = i17 * i18;
            int i20 = (i16 * i17) + i15;
            boolean z10 = i12 > 1 || i13 > 1;
            int i21 = i20;
            while (i21 < i19) {
                int i22 = i21;
                int i23 = i19;
                z3 = z9;
                if (l9.d.a(i21 % i17, i21 / i17, i12, i13, i17, i18, cells, z10, iArr)) {
                    return z3;
                }
                i21 = i22 + 1;
                i19 = i23;
                z9 = z3;
            }
            z3 = z9;
            for (int i24 = i20 - 1; -1 < i24; i24--) {
                if (l9.d.a(i24 % i17, i24 / i17, i12, i13, i17, i18, cells, z10, iArr)) {
                    return z3;
                }
            }
            return false;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void Q0() {
        if (this.E1 == null) {
            LogTagBuildersKt.warn(this, "cancelGrid. data is not initialized.");
            return;
        }
        Point point = new Point(b0(), c0());
        MutableLiveData mutableLiveData = this.C1;
        if (!gi.k.d(mutableLiveData.getValue(), point)) {
            Point point2 = (Point) mutableLiveData.getValue();
            Integer numValueOf = point2 != null ? Integer.valueOf(point2.x) : null;
            Point point3 = (Point) mutableLiveData.getValue();
            Integer numValueOf2 = point3 != null ? Integer.valueOf(point3.y) : null;
            LogTagBuildersKt.info(this, "sync to grid, from : " + numValueOf + "," + numValueOf2 + "  to preference grid : " + point.x + "," + point.y);
            this.f7578e0.clear();
            mutableLiveData.setValue(point);
        }
        of.b bVar = this.f7590j1;
        if (bVar != null) {
            bVar.mo181invoke();
        }
        this.f7590j1 = null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final int R() {
        Point point = (Point) this.D1.getValue();
        return point != null ? point.x : b0();
    }

    public final void R0(int i6, Point point, Point point2, int i10) {
        Object next;
        gi.k.m(point, "targetCell");
        gi.k.m(point2, "widgetSpan");
        Iterator<T> it = this.f7578e0.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((i0) next).getId() == i10));
        i0 i0Var = (i0) next;
        if (i0Var != null) {
            ObservableArrayList observableArrayList = this.f7572b1;
            observableArrayList.clear();
            int i11 = point.x;
            if (i11 != -1 && point.y != -1) {
                i0Var.g(i11);
                i0Var.h(point.y);
                if (i0Var instanceof SpannableItem) {
                    i0Var.setSpanX(point2.x);
                    i0Var.setSpanY(point2.y);
                }
                i0Var.f(Y(i6));
                int iD = i0Var.d();
                int iE = i0Var.e();
                int spanX = i0Var.getSpanX();
                int spanY = i0Var.getSpanY();
                StringBuilder sbS = android.support.v4.media.e.s("update item resized ", iD, ", ", iE, " ");
                sbS.append(spanX);
                sbS.append(" ");
                sbS.append(spanY);
                LogTagBuildersKt.info(this, sbS.toString());
            }
            observableArrayList.add(i0Var);
            ((q) this.f7588j).D(i0Var);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final int S() {
        Point point = (Point) this.D1.getValue();
        return point != null ? point.y : c0();
    }

    public final void S0(HoneyState honeyState) {
        int i6 = 4;
        if (gi.k.d(honeyState, HomeScreen.Edit.INSTANCE) && SparseArrayExtension.INSTANCE.getValueArray(((q) this.f7588j).n()).size() > 1) {
            i6 = 0;
        }
        Integer numValueOf = Integer.valueOf(i6);
        MutableStateFlow mutableStateFlow = this.L0;
        mutableStateFlow.setValue(numValueOf);
        LogTagBuildersKt.info(this, "state? " + honeyState + ", updateDeletePageVisibility, " + mutableStateFlow.getValue());
    }

    public final ObservableArrayList T() {
        return this.f0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void T0(boolean z2, float f10, boolean z3) {
        MutableLiveData mutableLiveData = this.F0;
        if ((gi.k.c((Float) mutableLiveData.getValue(), 1.0f) && z2) || (gi.k.c((Float) mutableLiveData.getValue(), 0.0f) && !z2)) {
            if (!(gi.k.d(N(), HomeScreen.OpenFolder.INSTANCE) && f10 < 1.0f)) {
                return;
            }
            LogTagBuildersKt.info(this, "updateHomeAlpha reverse: " + mutableLiveData.getValue() + " " + f10);
        }
        float interpolation = z2 ? InterpolatorUtil.Companion.getACCEL_2_INTERPOLATOR().getInterpolation(f10) : InterpolatorUtil.Companion.getDEACCEL_2_INTERPOLATOR().getInterpolation(f10);
        mutableLiveData.setValue(z2 ? Float.valueOf(interpolation) : Float.valueOf(1.0f - interpolation));
        if (z2 || !z3) {
            return;
        }
        this.Q0.setValue(new mm.f(Boolean.FALSE, Float.valueOf(1.0f - interpolation)));
    }

    public final ArrayList U(int i6) {
        ObservableArrayList observableArrayList = this.f0;
        ArrayList arrayList = new ArrayList();
        for (Object obj : observableArrayList) {
            if (((i0) obj).c() == Y(i6)) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object U0(AppItem appItem, Continuation continuation) {
        m2 m2Var;
        if (continuation instanceof m2) {
            m2Var = (m2) continuation;
            int i6 = m2Var.f20191k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                m2Var.f20191k = i6 - Integer.MIN_VALUE;
            } else {
                m2Var = new m2(this, continuation);
            }
        } else {
            m2Var = new m2(this, continuation);
        }
        Object appIconAndLabel = m2Var.f20189i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = m2Var.f20191k;
        if (i10 == 0) {
            uh.a.l0(appIconAndLabel);
            IconSource iconSource = this.f7585i.getIconSource();
            ComponentKey component = appItem.getComponent();
            m2Var.f20187e = this;
            m2Var.f20188h = appItem;
            m2Var.f20191k = 1;
            appIconAndLabel = iconSource.getAppIconAndLabel(component, m2Var);
            if (appIconAndLabel == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            appItem = m2Var.f20188h;
            this = m2Var.f20187e;
            uh.a.l0(appIconAndLabel);
        }
        IconAndLabel iconAndLabel = (IconAndLabel) appIconAndLabel;
        if (iconAndLabel != null) {
            appItem.updateIconAndLabel(this.f7577e, iconAndLabel);
        }
        return mm.n.f17980a;
    }

    public final boolean V(x xVar, Rect rect, ArrayList arrayList, int i6) {
        gi.k.m(xVar, "reorderInfo");
        gi.k.m(arrayList, "intersectingItems");
        arrayList.clear();
        Point point = xVar.f17072c;
        int i10 = point.x;
        int i11 = point.y;
        rect.set(i10, i11, xVar.f17073d + i10, xVar.f17074e + i11);
        if (i6 == -1) {
            i6 = this.f7596l1;
        }
        ArrayList<i0> arrayList2 = new ArrayList();
        Iterator<T> it = this.f7578e0.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((i0) next).c() == xVar.f17077h) {
                arrayList2.add(next);
            }
        }
        for (i0 i0Var : arrayList2) {
            Rect rect2 = new Rect(i0Var.d(), i0Var.e(), i0Var.getSpanX() + i0Var.d(), i0Var.getSpanY() + i0Var.e());
            if (i6 != i0Var.getId() && i0Var.d() != -1 && i0Var.e() != -1 && Rect.intersects(rect, rect2)) {
                arrayList.add(i0Var);
                rect.union(rect2);
            }
        }
        return !arrayList.isEmpty();
    }

    public final void V0(float f10, boolean z2) {
        float interpolatedValue = this.W1.getInterpolatedValue(f10);
        if (!z2) {
            interpolatedValue = 1 - interpolatedValue;
        }
        float f11 = 1;
        this.f7613r0.setValue(Float.valueOf(((this.Y - f11) * interpolatedValue) + f11));
        Map map = this.f7635z0;
        HomeScreen.Edit edit = HomeScreen.Edit.INSTANCE;
        this.f7629x0.setValue(Float.valueOf(((Number) nm.u.s0(map, edit)).floatValue() * interpolatedValue));
        this.D0.setValue(Float.valueOf((r0() ? (-1) * this.f7568a0 : this.f7568a0) * interpolatedValue));
        this.f7601n0.setValue(Float.valueOf(this.f7607p0 * interpolatedValue));
        this.H0.setValue(Float.valueOf(interpolatedValue));
        this.Q0.setValue(new mm.f(Boolean.TRUE, Float.valueOf(interpolatedValue)));
        this.f7624v0.setValue(Integer.valueOf(g0(this.f7573c0, edit, interpolatedValue)));
    }

    public final StateFlow W() {
        return (StateFlow) this.W.getValue();
    }

    public final void W0() {
        Object next;
        i0 i0Var;
        Iterator<T> it = this.f7578e0.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            ObservableArrayList observableArrayList = this.X0;
            if (!zHasNext) {
                observableArrayList.clear();
                return;
            }
            i0 i0Var2 = (i0) it.next();
            Iterator<T> it2 = observableArrayList.iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                } else {
                    next = it2.next();
                    i0Var = (i0) next;
                }
            } while (!(i0Var.getId() == i0Var2.getId() && !(i0Var.d() == i0Var2.d() && i0Var.e() == i0Var2.e() && i0Var.c() == i0Var2.c())));
            i0 i0Var3 = (i0) next;
            if (i0Var3 != null) {
                i0Var2.g(i0Var3.d());
                i0Var2.h(i0Var3.e());
                if (i0Var2 instanceof SpannableItem) {
                    i0Var2.setSpanX(i0Var3.getSpanX());
                    i0Var2.setSpanY(i0Var3.getSpanY());
                }
                i0Var2.f(i0Var3.c());
                ((q) this.f7588j).D(i0Var2);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final GridOccupancy X(int i6) {
        gi.k.m(this.f7588j, "repository");
        int iY = Y(i6);
        MutableLiveData mutableLiveData = this.D1;
        T value = mutableLiveData.getValue();
        gi.k.j(value);
        int i10 = ((Point) value).x;
        T value2 = mutableLiveData.getValue();
        gi.k.j(value2);
        return l9.d.f(this.f7578e0, iY, i10, ((Point) value2).y);
    }

    public final void X0(float f10, boolean z2) {
        float f11 = this.Z;
        float f12 = (1.0f - f11) * f10;
        if (!z2) {
            f10 = 1 - f10;
        }
        this.f7613r0.setValue(Float.valueOf(z2 ? 1.0f - f12 : f11 + f12));
        Map map = this.f7635z0;
        HomeScreen.Grid grid = HomeScreen.Grid.INSTANCE;
        this.f7629x0.setValue(Float.valueOf(((Number) nm.u.s0(map, grid)).floatValue() * f10));
        this.D0.setValue(Float.valueOf((r0() ? (-1) * this.f7571b0 : this.f7571b0) * f10));
        this.f7601n0.setValue(Float.valueOf(this.f7610q0 * f10));
        this.Q0.setValue(new mm.f(Boolean.FALSE, Float.valueOf(f10)));
        this.f7624v0.setValue(Integer.valueOf(g0(this.f7573c0, grid, f10)));
        this.N0.setValue(Integer.valueOf(g0(this.P0, grid, f10)));
    }

    public final int Y(int i6) {
        return ((q) this.f7588j).s(i6, this.X1);
    }

    public final void Y0(float f10, boolean z2) {
        if (!z2) {
            f10 = 1 - f10;
        }
        this.f7619t0.setValue(Float.valueOf(1.0f - (0.06999999f * f10)));
        Map map = this.C0;
        HomeScreen.Select select = HomeScreen.Select.INSTANCE;
        this.A0.setValue(Float.valueOf(((Number) nm.u.s0(map, select)).floatValue() * f10));
        this.f7624v0.setValue(Integer.valueOf(g0(this.f7573c0, select, f10)));
    }

    public final int Z(int i6) {
        return ((q) this.f7588j).t(i6, this.X1);
    }

    public final PageReorder a0() {
        PageReorder pageReorder = this.H1;
        if (pageReorder != null) {
            return pageReorder;
        }
        gi.k.Z("pageReorder");
        throw null;
    }

    public final int b0() {
        StateFlow<Integer> workspaceCellXForCover;
        DisplayType currentDisplay = this.E.getCurrentDisplay(this.X1);
        DisplayType displayType = DisplayType.COVER;
        PreferenceDataSource preferenceDataSource = this.f7609q;
        if (currentDisplay == displayType && (workspaceCellXForCover = preferenceDataSource.getWorkspaceCellXForCover()) != null) {
            return workspaceCellXForCover.getValue().intValue();
        }
        return preferenceDataSource.getWorkspaceCellX().getValue().intValue();
    }

    public final int c0() {
        StateFlow<Integer> workspaceCellYForCover;
        DisplayType currentDisplay = this.E.getCurrentDisplay(this.X1);
        DisplayType displayType = DisplayType.COVER;
        PreferenceDataSource preferenceDataSource = this.f7609q;
        if (currentDisplay == displayType && (workspaceCellYForCover = preferenceDataSource.getWorkspaceCellYForCover()) != null) {
            return workspaceCellYForCover.getValue().intValue();
        }
        return preferenceDataSource.getWorkspaceCellY().getValue().intValue();
    }

    public final void d0(ArrayMap arrayMap, ArrayMap arrayMap2, int i6) {
        CellAndSpan cellAndSpan;
        gi.k.m(arrayMap, "map");
        ObservableArrayList observableArrayList = this.f0;
        ArrayList<i0> arrayList = new ArrayList();
        for (Object obj : observableArrayList) {
            if (((i0) obj).c() == Y(i6)) {
                arrayList.add(obj);
            }
        }
        for (i0 i0Var : arrayList) {
            if (i0Var.getId() != this.f7596l1 && (cellAndSpan = (CellAndSpan) arrayMap.get(i0Var)) != null) {
                arrayMap2.put(new Point(i0Var.d(), i0Var.e()), cellAndSpan);
            }
        }
    }

    public final k e0() {
        k kVar = this.saLoggingHelper;
        if (kVar != null) {
            return kVar;
        }
        gi.k.Z("saLoggingHelper");
        throw null;
    }

    public final ArrayList f0(ArrayList arrayList) {
        ArrayList arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            DragItem dragItem = (DragItem) it.next();
            if (this.f7618t.getHoneyData(dragItem.getItem().getId()) != null) {
                arrayList2.add(dragItem);
            }
        }
        return arrayList2;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.M;
    }

    public final i0 h0(int i6) {
        Object next;
        Iterator<T> it = this.f7578e0.iterator();
        while (it.hasNext()) {
            next = it.next();
            if (((i0) next).getItem().getId() == i6) {
                return (i0) next;
            }
        }
        next = null;
        return (i0) next;
    }

    public final i0 i0(int i6, int i10) {
        Object next;
        Iterator it = U(i10).iterator();
        while (it.hasNext()) {
            next = it.next();
            if (((i0) next).getItem().getId() == i6) {
                return (i0) next;
            }
        }
        next = null;
        return (i0) next;
    }

    public final Point j0() {
        r rVar;
        Point pointR;
        StateFlow stateFlow;
        StateFlow stateFlow2;
        s sVar = this.X;
        if (sVar == null || (rVar = sVar.f17049m) == null || (pointR = rVar.R()) == null) {
            return null;
        }
        if (pointR.x != 0) {
            int i6 = pointR.y;
        }
        s sVar2 = this.X;
        int iD = 0;
        int iC = (sVar2 == null || (stateFlow2 = sVar2.f17051o) == null) ? 0 : ((lf.b) stateFlow2.getValue()).c() + ((lf.b) stateFlow2.getValue()).f();
        s sVar3 = this.X;
        if (sVar3 != null && (stateFlow = sVar3.f17051o) != null) {
            iD = ((lf.b) stateFlow.getValue()).d() + ((lf.b) stateFlow.getValue()).e();
        }
        return new Point(pointR.x - iD, pointR.y - iC);
    }

    public final void k0(HiddenType hiddenType, List list) {
        gi.k.m(hiddenType, "hiddenType");
        gi.k.m(list, "hideList");
        ArrayList arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            b bVar = this.f7588j;
            if (!zHasNext) {
                if (!this.U1 && hiddenType == HiddenType.GAME && Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                    CoverSyncHelper coverSyncHelper = this.E;
                    if (!coverSyncHelper.isCoverMainSyncEnabled()) {
                        DisplayType currentDisplay$default = CoverSyncHelper.getCurrentDisplay$default(coverSyncHelper, false, 1, null);
                        DisplayType displayType = DisplayType.COVER;
                        if (currentDisplay$default == displayType) {
                            displayType = DisplayType.MAIN;
                        }
                        String type = HoneyType.WORKSPACE.getType();
                        HoneyDataSource honeyDataSource = this.f7618t;
                        ItemGroupData itemGroupData = (ItemGroupData) nm.m.I0(honeyDataSource.getHoneyGroupData(type, displayType));
                        if (itemGroupData != null) {
                            List<ItemGroupData> honeyGroupData = honeyDataSource.getHoneyGroupData(itemGroupData.getId(), displayType);
                            ArrayList arrayList2 = new ArrayList(cn.n.u0(honeyGroupData, 10));
                            Iterator<T> it2 = honeyGroupData.iterator();
                            while (it2.hasNext()) {
                                arrayList2.add(Integer.valueOf(((ItemGroupData) it2.next()).getId()));
                            }
                            Iterator it3 = list.iterator();
                            while (it3.hasNext()) {
                                String strFlattenToShortString = ((ComponentKey) it3.next()).getComponentName().flattenToShortString();
                                gi.k.l(strFlattenToShortString, "hiddenItem.componentName.flattenToShortString()");
                                q qVar = (q) bVar;
                                qVar.getClass();
                                qVar.f15635x.handleHiddenByContainer(strFlattenToShortString, arrayList2, hiddenType, !qVar.G);
                            }
                        }
                    }
                }
                this.T1.i(arrayList);
                return;
            }
            ComponentKey componentKey = (ComponentKey) it.next();
            ArrayList<i0> arrayList3 = new ArrayList();
            ObservableArrayList observableArrayList = this.f7578e0;
            for (Object obj : observableArrayList) {
                BaseItem item = ((i0) obj).getItem();
                if (item instanceof AppItem ? gi.k.d(((AppItem) item).getComponent(), componentKey) : false) {
                    arrayList3.add(obj);
                }
            }
            for (i0 i0Var : arrayList3) {
                observableArrayList.remove(i0Var);
                if (!(i0Var instanceof b0)) {
                    return;
                }
                arrayList.add(i0Var);
                gi.k.l(i0Var, "it");
                q qVar2 = (q) bVar;
                qVar2.getClass();
                qVar2.f15635x.handleHidden(q.p(i0Var), hiddenType, !qVar2.G);
            }
        }
    }

    public final int l0(int i6, boolean z2) {
        b bVar = this.f7588j;
        int iS = ((q) bVar).s(i6, false);
        if (iS == -1) {
            iS = ((q) bVar).w(i6, "empty page").getId();
        }
        if (z2) {
            S0(N());
        }
        LogTagBuildersKt.info(this, android.support.v4.media.e.n("insertEmptyPage, rank = ", i6, ", id = ", iS, "}"));
        return iS;
    }

    public final boolean m0(PendingItem pendingItem, int i6) {
        if (pendingItem.getWidgetFromAddItemActivity()) {
            return false;
        }
        e eVar = this.f7614r1;
        if (eVar != null) {
            return ((Boolean) eVar.invoke(Integer.valueOf(i6), Boolean.TRUE)).booleanValue();
        }
        gi.k.Z("widgetConfigurationRunnable");
        throw null;
    }

    public final boolean n0(String str, UserHandle userHandle) {
        ObservableArrayList observableArrayList = this.f0;
        ArrayList arrayList = new ArrayList();
        for (Object obj : observableArrayList) {
            if (obj instanceof b0) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            if (((b0) it.next()).f16896m.getComponent().equalsTo(str, userHandle)) {
                return true;
            }
        }
        Iterator it2 = ContainerDataRetriever.getAppItems$default(this.f7606p, HoneyType.HOTSEAT.getType(), null, false, 6, null).iterator();
        while (it2.hasNext()) {
            if (((ComponentKey) it2.next()).equalsTo(str, userHandle)) {
                return true;
            }
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : observableArrayList) {
            if (obj2 instanceof lf.d0) {
                arrayList2.add(obj2);
            }
        }
        Iterator it3 = arrayList2.iterator();
        while (it3.hasNext()) {
            for (IconItem iconItem : ((lf.d0) it3.next()).f16911m.getChildren().keySet()) {
                if ((iconItem instanceof AppItem) && ((AppItem) iconItem).getComponent().equalsTo(str, userHandle)) {
                    return true;
                }
            }
        }
        return false;
    }

    public final MutableLiveData o0() {
        return this.f7575d0;
    }

    @Override // androidx.lifecycle.ViewModel
    public final void onCleared() {
        super.onCleared();
        for (i0 i0Var : this.f7586i0) {
            if (i0Var instanceof lf.d0) {
                ((lf.d0) i0Var).f16911m.getFolderEvent().setRemoveFolder(g1.r.f11529o);
            }
        }
    }

    public final void p(String str) {
        if (ModelFeature.Companion.isFoldModel()) {
            ObservableArrayList observableArrayList = this.f0;
            ArrayList arrayList = new ArrayList();
            for (Object obj : observableArrayList) {
                if (obj instanceof lf.d0) {
                    arrayList.add(obj);
                }
            }
            if (!arrayList.isEmpty()) {
                return;
            }
            this.T.invoke(str);
        }
    }

    public final boolean p0() {
        MutableStateFlow state = HoneySharedDataKt.getState(this.f7600n, "IsNewDex");
        return state != null && ((Boolean) state.getValue()).booleanValue();
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0071  */
    /* JADX WARN: Code duplicated, block: B:25:0x0095 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:26:0x0096  */
    /* JADX WARN: Code duplicated, block: B:29:0x00cc A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:28:0x00ca -> B:30:0x00cd). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object q(com.honeyspace.sdk.source.entity.AddFolderItemEventData r20, kotlin.coroutines.Continuation r21) {
        /*
            Method dump skipped, instruction units count: 246
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel.q(com.honeyspace.sdk.source.entity.AddFolderItemEventData, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x005d, code lost:
    
        if ((r10.getSpanY() + r10.e()) > S()) goto L21;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final boolean q0(i0 i0Var) {
        HashMap map = this.V1;
        if (map.get(Integer.valueOf(i0Var.c())) == null) {
            map.put(Integer.valueOf(i0Var.c()), new GridOccupancy(R(), S()));
        }
        GridOccupancy gridOccupancy = (GridOccupancy) map.get(Integer.valueOf(i0Var.c()));
        if (gridOccupancy == null) {
            return false;
        }
        if ((i0Var instanceof lf.h0) || (i0Var instanceof lf.g0)) {
            if (i0Var.getSpanX() + i0Var.d() <= R()) {
            }
            gridOccupancy.markCells(i0Var.d(), i0Var.e(), i0Var.getSpanX(), i0Var.getSpanY(), true);
            return false;
        }
        if (!gridOccupancy.isOccupied(i0Var.d(), i0Var.e(), i0Var.getSpanX(), i0Var.getSpanY())) {
            gridOccupancy.markCells(i0Var.d(), i0Var.e(), i0Var.getSpanX(), i0Var.getSpanY(), true);
            return false;
        }
        LogTagBuildersKt.infoToFile$default(this, this.f7577e, ViewModelKt.getViewModelScope(this), "duplicate position item - " + i0Var, null, 8, null);
        i0Var.f(-1);
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:119:0x0245 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:79:0x0203  */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Code duplicated, block: B:81:0x021c  */
    /* JADX WARN: Code duplicated, block: B:84:0x0234  */
    /* JADX WARN: Code duplicated, block: B:90:0x024e  */
    /* JADX WARN: Code duplicated, block: B:93:0x027d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:94:0x027e  */
    /* JADX WARN: Code duplicated, block: B:97:0x02be A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:98:0x02bf  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:50:0x0130 -> B:100:0x02cc). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:59:0x0188 -> B:100:0x02cc). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:76:0x01f9 -> B:77:0x01fd). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:98:0x02bf -> B:99:0x02c7). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object r(com.honeyspace.sdk.source.entity.AddFolderItemEventData r26, kotlin.coroutines.Continuation r27) {
        /*
            Method dump skipped, instruction units count: 830
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel.r(com.honeyspace.sdk.source.entity.AddFolderItemEventData, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public final boolean r0() {
        return android.support.v4.media.e.i(this.f7577e) == 1;
    }

    public final void s(int i6, int i10) {
        ItemData honeyData = this.f7618t.getHoneyData(i6);
        if (honeyData != null) {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new pf.r(this, i6, honeyData, i10, null), 3, null);
        }
    }

    public final boolean s0(Context context) {
        String type = context.getContentResolver().getType(Uri.parse("content://com.sec.android.easyMover.BnRProvider/Restoring"));
        LogTagBuildersKt.info(this, "Check SmartSwitch restore provider whether it's in progress : " + type);
        return gi.k.d(type, "TRUE");
    }

    /* JADX WARN: Code duplicated, block: B:39:0x013e  */
    /* JADX WARN: Code duplicated, block: B:58:0x0194  */
    /* JADX WARN: Code duplicated, block: B:60:0x01df  */
    public final void t(PendingItem pendingItem, int i6, Intent intent) {
        ShortcutItem shortcutItem;
        boolean z2;
        ShortcutItem shortcutItem2;
        ShortcutItem shortcutItem3;
        boolean z3;
        ShortcutInfo shortcutInfo;
        gi.k.k(pendingItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem");
        if (!pendingItem.isShortcut()) {
            if (!((pendingItem.getCellX() == -1 || pendingItem.getCellY() == -1 || pendingItem.getPageId() == -1) ? false : true)) {
                ArrayList arrayList = new ArrayList();
                arrayList.add(pendingItem);
                f fVar = this.f7627w1;
                if (fVar != null) {
                    w(this, arrayList, i6, false, false, fVar, null, 92);
                    return;
                } else {
                    gi.k.Z("widgetResizableFrameLambda");
                    throw null;
                }
            }
            i0 i0VarE = E(this, pendingItem, pendingItem.getPageId(), pendingItem.getCellX(), pendingItem.getCellY(), false, 48);
            lf.h0 h0Var = i0VarE instanceof lf.h0 ? (lf.h0) i0VarE : null;
            if (h0Var != null) {
                f fVar2 = this.f7627w1;
                if (fVar2 != null) {
                    fVar2.invoke(Integer.valueOf(h0Var.c()), Integer.valueOf(h0Var.getAppWidgetId()), 500L);
                    return;
                } else {
                    gi.k.Z("widgetResizableFrameLambda");
                    throw null;
                }
            }
            return;
        }
        Parcelable parcelableExtra = intent.getParcelableExtra("android.content.pm.extra.PIN_ITEM_REQUEST");
        LauncherApps.PinItemRequest pinItemRequest = parcelableExtra instanceof LauncherApps.PinItemRequest ? (LauncherApps.PinItemRequest) parcelableExtra : null;
        b bVar = this.f7588j;
        Context context = this.f7577e;
        if (pinItemRequest == null || (shortcutInfo = pinItemRequest.getShortcutInfo()) == null) {
            shortcutItem = null;
        } else {
            CharSequence shortLabel = shortcutInfo.getShortLabel();
            Intent intent2 = ShortcutKey.Companion.getIntent(shortcutInfo);
            UserHandle userHandle = shortcutInfo.getUserHandle();
            Resources resources = context.getResources();
            PackageManager packageManager = context.getPackageManager();
            LauncherApps launcherApps = (LauncherApps) context.getSystemService(LauncherApps.class);
            IconBaseInfo iconBaseInfo = IconBaseInfo.INSTANCE;
            Drawable drawableSemGetDrawableForIconTray = packageManager.semGetDrawableForIconTray(launcherApps.getShortcutIconDrawable(shortcutInfo, iconBaseInfo.getIconDensity()), 16);
            gi.k.l(drawableSemGetDrawableForIconTray, "context.packageManager.s…QUIRCLE\n                )");
            BitmapDrawable bitmapDrawable = new BitmapDrawable(resources, k9.a.v0(drawableSemGetDrawableForIconTray, iconBaseInfo.getRequiredIconSize(), iconBaseInfo.getRequiredIconSize(), 4));
            this.w.addShortcutInfo(shortcutInfo);
            pinItemRequest.accept();
            String uri = intent2.toUri(0);
            gi.k.l(uri, "intent.toUri(0)");
            gi.k.l(userHandle, "userHandle");
            shortcutItem = new ShortcutItem(((q) bVar).q(), new MutableLiveData(bitmapDrawable), new MutableLiveData(shortLabel), null, null, null, null, null, null, null, null, null, null, uri, userHandle, shortcutInfo.getExtras(), 8184, null);
        }
        if (shortcutItem == null) {
            Intent intent3 = (Intent) intent.getParcelableExtra("android.intent.extra.shortcut.INTENT", Intent.class);
            String stringExtra = intent.getStringExtra("android.intent.extra.shortcut.NAME");
            if (intent3 == null || stringExtra == null) {
                z2 = false;
                shortcutItem3 = null;
            } else {
                ResolveInfo resolveInfoResolveActivity = context.getPackageManager().resolveActivity(intent3, 0);
                if (resolveInfoResolveActivity == null) {
                    z3 = false;
                } else {
                    ActivityInfo activityInfo = resolveInfoResolveActivity.activityInfo;
                    String str = activityInfo.permission;
                    String str2 = activityInfo.packageName;
                    if (gi.k.d("android.intent.action.CHOOSER", intent3.getAction())) {
                        LogTagBuildersKt.errorInfo(this, "Can't add legacy shortcut: chooser shortcut is not valid");
                    } else if (!resolveInfoResolveActivity.activityInfo.exported) {
                        LogTagBuildersKt.errorInfo(this, "Can't add legacy shortcut: exported is false");
                    } else if (TextUtils.isEmpty(str2)) {
                        LogTagBuildersKt.errorInfo(this, "Can't add legacy shortcut: packageName is empty");
                    } else if (TextUtils.isEmpty(str)) {
                        z3 = true;
                    } else if (context.getPackageManager().checkPermission(str, str2) != 0) {
                        LogTagBuildersKt.errorInfo(this, "Can't add legacy shortcut: permission is not granted");
                    } else if (TextUtils.isEmpty(AppOpsManager.permissionToOp(str))) {
                        z3 = true;
                    } else {
                        try {
                            z3 = context.getPackageManager().getApplicationInfo(resolveInfoResolveActivity.activityInfo.packageName, 0).targetSdkVersion >= 23;
                            if (!z3) {
                                LogTagBuildersKt.errorInfo(this, "Can't add legacy shortcut: targetSdkVersion is low");
                            }
                        } catch (PackageManager.NameNotFoundException unused) {
                            LogTagBuildersKt.errorInfo(this, "Can't add legacy shortcut: name not found");
                            z3 = false;
                        }
                    }
                    z3 = false;
                }
                if (z3) {
                    Bitmap bitmapV0 = (Bitmap) intent.getParcelableExtra("android.intent.extra.shortcut.ICON", Bitmap.class);
                    if (bitmapV0 == null) {
                        LauncherActivityInfo activityInfo2 = pendingItem.getActivityInfo();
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
                    BitmapDrawable bitmapDrawable2 = new BitmapDrawable(context.getResources(), bitmapV0);
                    z2 = false;
                    String uri2 = intent3.toUri(0);
                    gi.k.l(uri2, "intent.toUri(0)");
                    shortcutItem3 = new ShortcutItem(((q) bVar).q(), new MutableLiveData(bitmapDrawable2), new MutableLiveData(stringExtra), null, null, null, null, null, null, null, null, null, null, uri2, pendingItem.getUser(), null, 40952, null);
                } else {
                    z2 = false;
                    shortcutItem3 = null;
                }
            }
            shortcutItem2 = shortcutItem3;
        } else {
            z2 = false;
            shortcutItem2 = shortcutItem;
        }
        if (shortcutItem2 != null) {
            if (pendingItem.getFolderTargetView() == null) {
                if ((pendingItem.getCellX() == -1 || pendingItem.getCellY() == -1 || pendingItem.getPageId() == -1) ? z2 : true) {
                    E(this, shortcutItem2, pendingItem.getPageId(), pendingItem.getCellX(), pendingItem.getCellY(), false, 48);
                    return;
                }
                ArrayList arrayList2 = new ArrayList();
                arrayList2.add(shortcutItem2);
                w(this, arrayList2, i6, false, false, null, null, 124);
                return;
            }
            e eVar = this.f7620t1;
            if (eVar == null) {
                gi.k.Z("shortcutFolderDropRunnable");
                throw null;
            }
            View folderTargetView = pendingItem.getFolderTargetView();
            gi.k.k(folderTargetView, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
            ArrayList arrayList3 = new ArrayList();
            View folderTargetView2 = pendingItem.getFolderTargetView();
            gi.k.j(folderTargetView2);
            arrayList3.add(new DragItem(folderTargetView2, shortcutItem2, null, null, 0, 28, null));
            eVar.invoke((IconView) folderTargetView, arrayList3);
        }
    }

    public final boolean t0(Rect rect, int i6, int i10) {
        ArrayList<i0> arrayList = new ArrayList();
        Iterator<T> it = this.f7578e0.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((i0) next).c() == Y(i6)) {
                arrayList.add(next);
            }
        }
        for (i0 i0Var : arrayList) {
            Rect rect2 = new Rect(i0Var.d(), i0Var.e(), i0Var.getSpanX() + i0Var.d(), i0Var.getSpanY() + i0Var.e());
            if ((i10 == -1 ? this.f7596l1 : i10) != i0Var.getId() && i0Var.d() != -1 && i0Var.e() != -1 && Rect.intersects(rect, rect2)) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void u(i0 i0Var) {
        Object next;
        ObservableArrayList observableArrayList = this.f7578e0;
        Iterator<T> it = observableArrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((i0) next).getId() == i0Var.getId()));
        if (((i0) next) != null) {
            return;
        }
        if (i0Var.c() == -1 || i0Var.d() == -1 || i0Var.e() == -1) {
            SparseIntArray sparseIntArray = new SparseIntArray();
            int iP = P();
            b bVar = this.f7588j;
            l9.d dVar = new l9.d(bVar);
            ObservableArrayList observableArrayList2 = this.f7578e0;
            BaseItem item = i0Var.getItem();
            MutableLiveData mutableLiveData = this.D1;
            T value = mutableLiveData.getValue();
            gi.k.j(value);
            int i6 = ((Point) value).x;
            T value2 = mutableLiveData.getValue();
            gi.k.j(value2);
            int[] iArrE = dVar.e(observableArrayList2, sparseIntArray, item, iP, i6, ((Point) value2).y, this.U1 && this.f7603o.isFirstLoading());
            if (iArrE[1] == -1 || iArrE[2] == -1) {
                if (i0Var instanceof lf.h0) {
                    H((lf.h0) i0Var, "addRemainItem invalid position");
                }
                ((q) bVar).i(i0Var, "package removed");
                return;
            }
            int size = sparseIntArray.size();
            int i10 = 0;
            while (i10 < size) {
                int iKeyAt = sparseIntArray.keyAt(i10);
                int iValueAt = sparseIntArray.valueAt(i10);
                this.f7589j0.setValue(Integer.valueOf(iKeyAt));
                Context context = this.f7577e;
                CoroutineScope viewModelScope = ViewModelKt.getViewModelScope(this);
                StringBuilder sbS = android.support.v4.media.e.s("add new page rank=", iKeyAt, ", id=", iValueAt, " by addRemainPage, item=");
                sbS.append(i0Var);
                sbS.append(", defaultPageRank=");
                sbS.append(iP);
                LogTagBuildersKt.infoToFile$default(this, context, viewModelScope, sbS.toString(), null, 8, null);
                i10++;
                bVar = bVar;
                iP = iP;
                sparseIntArray = sparseIntArray;
            }
            int i11 = iArrE[0];
            int i12 = iArrE[1];
            int i13 = iArrE[2];
            i0Var.f(i11);
            i0Var.g(i12);
            i0Var.h(i13);
            ((q) bVar).D(i0Var);
        }
        observableArrayList.add(i0Var);
    }

    public final void u0() {
        if (this.X == null) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new b2(this, null), 3, null);
    }

    public final void v0(ActivityResultInfo activityResultInfo, int i6) {
        i0 i0Var;
        if (activityResultInfo == null) {
            this.f7605o1 = null;
            return;
        }
        LogTagBuildersKt.info(this, "Activity result received  requestCode : " + activityResultInfo.getRequestCode() + ", resultCode : " + activityResultInfo.getResultCode());
        int requestCode = activityResultInfo.getRequestCode();
        int resultCode = activityResultInfo.getResultCode();
        if (requestCode == 1) {
            int resultCode2 = activityResultInfo.getResultCode();
            if (resultCode2 != -1) {
                if (resultCode2 != 0) {
                    return;
                }
                this.f7605o1 = null;
                return;
            }
            PendingItem pendingItem = this.f7605o1;
            if (pendingItem != null) {
                PendingItem pendingItemCopy = PendingItem.Companion.copy(pendingItem);
                Intent data = activityResultInfo.getData();
                gi.k.j(data);
                t(pendingItemCopy, i6, data);
            }
            this.f7605o1 = null;
            return;
        }
        HoneyAppWidgetHost honeyAppWidgetHost = this.N;
        if (requestCode == 5) {
            if (resultCode == -1) {
                PendingItem pendingItem2 = this.f7605o1;
                if (pendingItem2 != null) {
                    t(PendingItem.Companion.copy(pendingItem2), i6, new Intent());
                }
                this.f7605o1 = null;
                return;
            }
            if (resultCode != 0) {
                return;
            }
            PendingItem pendingItem3 = this.f7605o1;
            if (pendingItem3 != null) {
                honeyAppWidgetHost.deleteAppWidgetId(pendingItem3.getWidgetId(), "CREATE_APPWIDGET_CANCELED");
            }
            this.f7605o1 = null;
            return;
        }
        if (requestCode != 15) {
            return;
        }
        if (resultCode != -1) {
            if (resultCode != 0) {
                return;
            }
            PendingItem pendingItem4 = this.f7605o1;
            if (pendingItem4 != null) {
                honeyAppWidgetHost.deleteAppWidgetId(pendingItem4.getWidgetId(), "CREATE_STACKED_WIDGET_CANCELED");
            }
            this.f7605o1 = null;
            this.f7608p1 = null;
            return;
        }
        PendingItem pendingItem5 = this.f7605o1;
        if (pendingItem5 != null && (i0Var = this.f7608p1) != null) {
            if (!(i0Var instanceof lf.g0)) {
                F(i0Var);
            }
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new pf.x(pendingItem5, this, i0Var, null), 3, null);
        }
        this.f7605o1 = null;
        this.f7608p1 = null;
    }

    public final Job w0() {
        return BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new c2(this, null), 3, null);
    }

    public final void x(i0 i0Var, ArrayList arrayList) {
        if (i0Var instanceof lf.h0) {
            arrayList.add(dn.n.D0(((lf.h0) i0Var).f16952o, new String[]{"/"}).get(0));
            return;
        }
        if (i0Var instanceof lf.g0) {
            c cVar = this.f7625v1;
            if (cVar == null) {
                gi.k.Z("stackedWidgetChildRetriever");
                throw null;
            }
            ArrayList arrayList2 = (ArrayList) cVar.invoke(Integer.valueOf(((lf.g0) i0Var).f16933m));
            if (arrayList2 != null) {
                Iterator it = arrayList2.iterator();
                while (it.hasNext()) {
                    arrayList.add(dn.n.D0((String) it.next(), new String[]{"/"}).get(0));
                }
            }
        }
    }

    public final void x0(int i6) {
        this.f7586i0.clear();
        this.W0.clear();
        this.V1.clear();
        LogTagBuildersKt.info(this, "loadItems[Start] count=  " + i6);
        this.f7595l0.setValue(Integer.valueOf(i6));
        if (this.X1) {
            return;
        }
        this.f7591k.clearJobs();
    }

    public final int y(ComponentName componentName, UserHandle userHandle) {
        boolean z2;
        gi.k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        gi.k.m(userHandle, "user");
        HoneyAppWidgetHost honeyAppWidgetHost = this.N;
        int iAllocateAppWidgetId = honeyAppWidgetHost.allocateAppWidgetId();
        if (AppWidgetManager.getInstance(this.f7577e).bindAppWidgetIdIfAllowed(iAllocateAppWidgetId, userHandle, componentName, new Bundle())) {
            z2 = true;
        } else {
            honeyAppWidgetHost.deleteAppWidgetId(iAllocateAppWidgetId, "bindAppWidget");
            z2 = false;
        }
        if (z2) {
            return iAllocateAppWidgetId;
        }
        LogTagBuildersKt.info(this, "Unable to bind app widget id : " + iAllocateAppWidgetId + ", component : " + componentName);
        return -1;
    }

    public final void y0() {
        LogTagBuildersKt.info(this, "save changes to Repository");
        for (i0 i0Var : this.f0) {
            gi.k.j(i0Var);
            ((q) this.f7588j).D(i0Var);
        }
    }

    public final void z(String str) {
        int i6;
        PendingItem pendingItem = this.f7605o1;
        if (pendingItem != null) {
            LogTagBuildersKt.info(this, "cancel config activity due to ".concat(str));
            if (pendingItem.isShortcut()) {
                i6 = 1;
            } else {
                i6 = this.f7608p1 != null ? 15 : 5;
            }
            v0(new ActivityResultInfo(i6, 0, null), P());
        }
    }

    public final void z0() {
        i0 i0VarH0 = h0(this.f7596l1);
        ObservableArrayList observableArrayList = this.f7578e0;
        if (i0VarH0 != null) {
            observableArrayList.remove(i0VarH0);
        }
        this.f7599m1 = null;
        ArrayList arrayList = this.f7593k1;
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            i0 i0VarH1 = h0(((i0) it.next()).getItem().getId());
            if (i0VarH1 != null) {
                observableArrayList.remove(i0VarH1);
            }
        }
        arrayList.clear();
    }
}
