package com.honeyspace.ui.honeypots.applist.viewmodel;

import an.b;
import android.content.Context;
import android.graphics.Insets;
import android.graphics.Point;
import android.os.Process;
import android.os.Trace;
import android.os.UserHandle;
import android.provider.Settings;
import androidx.databinding.ObservableArrayList;
import androidx.lifecycle.LiveData;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import cn.n;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.postposition.ApplistPostPositionOperator;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.common.utils.PersonUtils;
import com.honeyspace.common.utils.SemWrapper;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GamePackageSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.AddFolderItemEventData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.sdk.source.entity.PackageKey;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.f;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.common.model.StatusLoggingHelper;
import com.honeyspace.ui.common.util.InterpolatorUtil;
import com.honeyspace.ui.common.util.TitleComparator;
import com.samsung.android.gtscell.data.FieldName;
import d1.a;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import ha.e;
import ha.l;
import ha.q;
import ha.r;
import ha.z;
import j8.m0;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import javax.inject.Inject;
import k0.i;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.jvm.internal.x;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import kotlinx.coroutines.flow.StateFlowKt;
import ma.a0;
import ma.a1;
import ma.b0;
import ma.b1;
import ma.c;
import ma.c0;
import ma.d;
import ma.d0;
import ma.d1;
import ma.e0;
import ma.f0;
import ma.f1;
import ma.g0;
import ma.h;
import ma.h0;
import ma.i0;
import ma.j;
import ma.j0;
import ma.p0;
import ma.q0;
import ma.s0;
import ma.u0;
import ma.x0;
import ma.y;
import ma.y0;
import ma.z0;
import nm.m;
import nm.o;
import r9.p;

/* JADX INFO: loaded from: classes2.dex */
public final class ApplistViewModel extends ViewModel implements LogTag {
    public q A;
    public int A0;
    public final MutableLiveData A1;
    public final String B;
    public boolean B0;
    public final MutableLiveData B1;
    public final ObservableArrayList C;
    public boolean C0;
    public int C1;
    public final ObservableArrayList D;
    public j D0;
    public final MutableLiveData D1;
    public final ArrayList E;
    public final MutableSharedFlow E0;
    public final MutableLiveData E1;
    public final MutableStateFlow F;
    public final MutableSharedFlow F0;
    public int F1;
    public final MutableStateFlow G;
    public final MutableSharedFlow G0;
    public final MutableLiveData G1;
    public final ArrayList H;
    public final MutableStateFlow H0;
    public final MutableLiveData H1;
    public List I;
    public final MutableStateFlow I0;
    public int I1;
    public final ArrayList J;
    public final MutableStateFlow J0;
    public final MutableLiveData J1;
    public final ArrayList K;
    public final MutableStateFlow K0;
    public final MutableLiveData K1;
    public int L;
    public boolean L0;
    public int L1;
    public int M;
    public final MutableStateFlow M0;
    public boolean M1;
    public float N;
    public final MutableStateFlow N0;
    public final mm.j N1;
    public final MutableLiveData O;
    public final MutableLiveData O0;
    public m0 O1;
    public final MutableLiveData P;
    public final MutableLiveData P0;
    public boolean P1;
    public float Q;
    public final MutableLiveData Q0;
    public final ArrayList Q1;
    public float R;
    public final MutableLiveData R0;
    public Job R1;
    public final MutableLiveData S;
    public boolean S0;
    public final ArrayList S1;
    public final MutableLiveData T;
    public boolean T0;
    public final a T1;
    public final MutableLiveData U;
    public boolean U0;
    public Job U1;
    public final MutableLiveData V;
    public String V0;
    public j V1;
    public final MutableStateFlow W;
    public final MutableStateFlow W0;
    public int W1;
    public final MutableStateFlow X;
    public final MutableStateFlow X0;
    public final MutableLiveData Y;
    public final MutableLiveData Y0;
    public final MutableLiveData Z;
    public final MutableLiveData Z0;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final MutableLiveData f6640a0;

    /* JADX INFO: renamed from: a1, reason: collision with root package name */
    public z f6641a1;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final MutableLiveData f6642b0;

    /* JADX INFO: renamed from: b1, reason: collision with root package name */
    public final MutableLiveData f6643b1;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public float f6644c0;

    /* JADX INFO: renamed from: c1, reason: collision with root package name */
    public final MutableLiveData f6645c1;

    @Inject
    public ClipDataHelper clipDataHelper;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final MutableLiveData f6646d0;

    /* JADX INFO: renamed from: d1, reason: collision with root package name */
    public final MutableLiveData f6647d1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f6648e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public final MutableLiveData f6649e0;

    /* JADX INFO: renamed from: e1, reason: collision with root package name */
    public final MutableLiveData f6650e1;
    public final MutableLiveData f0;

    /* JADX INFO: renamed from: f1, reason: collision with root package name */
    public int f6651f1;

    @Inject
    public FolderStyle folderStyle;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public LiveData f6652g0;

    /* JADX INFO: renamed from: g1, reason: collision with root package name */
    public boolean f6653g1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ia.a f6654h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public c f6655h0;
    public boolean h1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final PackageEventOperator f6656i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public final MutableLiveData f6657i0;

    /* JADX INFO: renamed from: i1, reason: collision with root package name */
    public final MutableStateFlow f6658i1;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final PreferenceDataSource f6659j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public int f6660j0;

    /* JADX INFO: renamed from: j1, reason: collision with root package name */
    public final MutableStateFlow f6661j1;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final IconItemDataCreator f6662k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public int f6663k0;

    /* JADX INFO: renamed from: k1, reason: collision with root package name */
    public boolean f6664k1;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HoneyDataSource f6665l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final ArrayList f6666l0;

    /* JADX INFO: renamed from: l1, reason: collision with root package name */
    public String f6667l1;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HoneySharedData f6668m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public boolean f6669m0;

    /* JADX INFO: renamed from: m1, reason: collision with root package name */
    public int f6670m1;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final HoneyScreenManager f6671n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public float f6672n0;

    /* JADX INFO: renamed from: n1, reason: collision with root package name */
    public d f6673n1;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ApplistPostPositionOperator f6674o;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public float f6675o0;

    /* JADX INFO: renamed from: o1, reason: collision with root package name */
    public final MutableStateFlow f6676o1;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final DeviceStatusSource f6677p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public int f6678p0;

    /* JADX INFO: renamed from: p1, reason: collision with root package name */
    public final MutableStateFlow f6679p1;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final HoneySpacePackageSource f6680q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public final ObservableArrayList f6681q0;

    /* JADX INFO: renamed from: q1, reason: collision with root package name */
    public boolean f6682q1;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final CoverSyncHelper f6683r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public final ObservableArrayList f6684r0;

    /* JADX INFO: renamed from: r1, reason: collision with root package name */
    public boolean f6685r1;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final HoneySpaceInfo f6686s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public final ArrayList f6687s0;

    /* JADX INFO: renamed from: s1, reason: collision with root package name */
    public boolean f6688s1;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final GlobalSettingsDataSource f6689t;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public final ArrayList f6690t0;

    /* JADX INFO: renamed from: t1, reason: collision with root package name */
    public final MutableLiveData f6691t1;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final GamePackageSource f6692u;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public boolean f6693u0;
    public final MutableLiveData u1;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final HoneySystemController f6694v;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public HoneyState f6695v0;

    /* JADX INFO: renamed from: v1, reason: collision with root package name */
    public final MutableLiveData f6696v1;
    public final HoneySystemSource w;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public HoneyState f6697w0;

    /* JADX INFO: renamed from: w1, reason: collision with root package name */
    public final MutableLiveData f6698w1;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public r f6699x;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public HoneyState f6700x0;

    /* JADX INFO: renamed from: x1, reason: collision with root package name */
    public final MutableLiveData f6701x1;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f6702y;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public final ArrayList f6703y0;

    /* JADX INFO: renamed from: y1, reason: collision with root package name */
    public final MutableLiveData f6704y1;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f6705z;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public int f6706z0;

    /* JADX INFO: renamed from: z1, reason: collision with root package name */
    public int f6707z1;

    @Inject
    public ApplistViewModel(@ApplicationContext Context context, ia.a aVar, PackageEventOperator<e> packageEventOperator, PreferenceDataSource preferenceDataSource, IconItemDataCreator iconItemDataCreator, HoneyDataSource honeyDataSource, HoneySharedData honeySharedData, HoneyScreenManager honeyScreenManager, ApplistPostPositionOperator applistPostPositionOperator, DeviceStatusSource deviceStatusSource, HoneySpacePackageSource honeySpacePackageSource, CoverSyncHelper coverSyncHelper, HoneySpaceInfo honeySpaceInfo, GlobalSettingsDataSource globalSettingsDataSource, StatusLoggingHelper statusLoggingHelper, GamePackageSource gamePackageSource, HoneySystemController honeySystemController, HoneySystemSource honeySystemSource) {
        k.m(context, "context");
        k.m(aVar, "applistRepository");
        k.m(packageEventOperator, "packageEventOperator");
        k.m(preferenceDataSource, "preferenceDataSource");
        k.m(iconItemDataCreator, "appItemDataCreator");
        k.m(honeyDataSource, "honeyDataSource");
        k.m(honeySharedData, "honeySharedData");
        k.m(honeyScreenManager, "honeyScreenManager");
        k.m(applistPostPositionOperator, "postPositionOperator");
        k.m(deviceStatusSource, "deviceStatusSource");
        k.m(honeySpacePackageSource, "honeySpacePackageSource");
        k.m(coverSyncHelper, "coverSyncHelper");
        k.m(honeySpaceInfo, "spaceInfo");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(statusLoggingHelper, "statusLoggingHelper");
        k.m(gamePackageSource, "gamePackageSource");
        k.m(honeySystemController, "systemController");
        k.m(honeySystemSource, "honeySystemSource");
        this.f6648e = context;
        this.f6654h = aVar;
        this.f6656i = packageEventOperator;
        this.f6659j = preferenceDataSource;
        this.f6662k = iconItemDataCreator;
        this.f6665l = honeyDataSource;
        this.f6668m = honeySharedData;
        this.f6671n = honeyScreenManager;
        this.f6674o = applistPostPositionOperator;
        this.f6677p = deviceStatusSource;
        this.f6680q = honeySpacePackageSource;
        this.f6683r = coverSyncHelper;
        this.f6686s = honeySpaceInfo;
        this.f6689t = globalSettingsDataSource;
        this.f6692u = gamePackageSource;
        this.f6694v = honeySystemController;
        this.w = honeySystemSource;
        this.f6699x = r.ALL_BY_PAGE;
        this.f6702y = -1;
        this.B = "ApplistViewModel";
        ObservableArrayList observableArrayList = new ObservableArrayList();
        this.C = observableArrayList;
        this.D = observableArrayList;
        this.E = new ArrayList();
        Boolean bool = Boolean.TRUE;
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(bool);
        this.F = MutableStateFlow;
        this.G = MutableStateFlow;
        this.H = new ArrayList();
        this.I = o.f18313e;
        this.J = new ArrayList();
        this.K = new ArrayList();
        Float fValueOf = Float.valueOf(1.0f);
        this.N = 1.0f;
        MutableLiveData mutableLiveData = new MutableLiveData(fValueOf);
        this.O = mutableLiveData;
        this.P = mutableLiveData;
        Float fValueOf2 = Float.valueOf(0.0f);
        MutableLiveData mutableLiveData2 = new MutableLiveData(fValueOf2);
        this.S = mutableLiveData2;
        this.T = mutableLiveData2;
        MutableLiveData mutableLiveData3 = new MutableLiveData(fValueOf2);
        this.U = mutableLiveData3;
        this.V = mutableLiveData3;
        MutableStateFlow MutableStateFlow2 = StateFlowKt.MutableStateFlow(1);
        this.W = MutableStateFlow2;
        this.X = MutableStateFlow2;
        MutableLiveData mutableLiveData4 = new MutableLiveData(4);
        this.Y = mutableLiveData4;
        this.Z = mutableLiveData4;
        MutableLiveData mutableLiveData5 = new MutableLiveData(fValueOf2);
        this.f6640a0 = mutableLiveData5;
        this.f6642b0 = mutableLiveData5;
        MutableLiveData mutableLiveData6 = new MutableLiveData(fValueOf);
        this.f6646d0 = mutableLiveData6;
        this.f6649e0 = mutableLiveData6;
        this.f0 = new MutableLiveData(new MultiSelectMode(false, false));
        this.f6655h0 = new qh.a();
        Boolean bool2 = Boolean.FALSE;
        this.f6657i0 = new MutableLiveData(bool2);
        this.f6660j0 = 4;
        this.f6663k0 = 5;
        this.f6666l0 = new ArrayList();
        this.f6669m0 = true;
        ObservableArrayList observableArrayList2 = new ObservableArrayList();
        this.f6681q0 = observableArrayList2;
        this.f6684r0 = observableArrayList2;
        this.f6687s0 = new ArrayList();
        this.f6690t0 = new ArrayList();
        AppScreen.Normal normal = AppScreen.Normal.INSTANCE;
        this.f6695v0 = normal;
        this.f6697w0 = normal;
        this.f6700x0 = normal;
        this.f6703y0 = new ArrayList();
        this.f6706z0 = this.f6660j0;
        this.A0 = this.f6663k0;
        this.E0 = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.F0 = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.G0 = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        MutableStateFlow MutableStateFlow3 = StateFlowKt.MutableStateFlow(bool2);
        this.H0 = MutableStateFlow3;
        this.I0 = MutableStateFlow3;
        MutableStateFlow MutableStateFlow4 = StateFlowKt.MutableStateFlow(bool2);
        this.J0 = MutableStateFlow4;
        this.K0 = MutableStateFlow4;
        MutableStateFlow MutableStateFlow5 = StateFlowKt.MutableStateFlow(bool2);
        this.M0 = MutableStateFlow5;
        this.N0 = MutableStateFlow5;
        MutableLiveData mutableLiveData7 = new MutableLiveData(bool);
        this.O0 = mutableLiveData7;
        this.P0 = mutableLiveData7;
        MutableLiveData mutableLiveData8 = new MutableLiveData(bool);
        this.Q0 = mutableLiveData8;
        this.R0 = mutableLiveData8;
        this.V0 = "";
        MutableStateFlow MutableStateFlow6 = StateFlowKt.MutableStateFlow(Boolean.valueOf(this.T0));
        this.W0 = MutableStateFlow6;
        this.X0 = MutableStateFlow6;
        MutableLiveData mutableLiveData9 = new MutableLiveData(bool);
        this.Y0 = mutableLiveData9;
        this.Z0 = mutableLiveData9;
        MutableLiveData mutableLiveData10 = new MutableLiveData(0);
        this.f6643b1 = mutableLiveData10;
        this.f6645c1 = mutableLiveData10;
        MutableLiveData mutableLiveData11 = new MutableLiveData(0);
        this.f6647d1 = mutableLiveData11;
        this.f6650e1 = mutableLiveData11;
        this.f6651f1 = -1;
        MutableStateFlow MutableStateFlow7 = StateFlowKt.MutableStateFlow(bool2);
        this.f6658i1 = MutableStateFlow7;
        this.f6661j1 = MutableStateFlow7;
        this.f6667l1 = PreferenceDataSource.SortType.CUSTOM_GRID.name();
        MutableStateFlow MutableStateFlow8 = StateFlowKt.MutableStateFlow(bool2);
        this.f6676o1 = MutableStateFlow8;
        this.f6679p1 = MutableStateFlow8;
        MutableLiveData mutableLiveData12 = new MutableLiveData(fValueOf2);
        this.f6691t1 = mutableLiveData12;
        this.u1 = mutableLiveData12;
        MutableLiveData mutableLiveData13 = new MutableLiveData(0);
        this.f6696v1 = mutableLiveData13;
        this.f6698w1 = mutableLiveData13;
        MutableLiveData mutableLiveData14 = new MutableLiveData(0);
        this.f6701x1 = mutableLiveData14;
        this.f6704y1 = mutableLiveData14;
        MutableLiveData mutableLiveData15 = new MutableLiveData(0);
        this.A1 = mutableLiveData15;
        this.B1 = mutableLiveData15;
        MutableLiveData mutableLiveData16 = new MutableLiveData(0);
        this.D1 = mutableLiveData16;
        this.E1 = mutableLiveData16;
        MutableLiveData mutableLiveData17 = new MutableLiveData(0);
        this.G1 = mutableLiveData17;
        this.H1 = mutableLiveData17;
        MutableLiveData mutableLiveData18 = new MutableLiveData(0);
        this.J1 = mutableLiveData18;
        this.K1 = mutableLiveData18;
        this.N1 = k.G(new d1(this, 0));
        this.O1 = new m0(context, observableArrayList, ViewModelKt.getViewModelScope(this), statusLoggingHelper, new f1(this), new d1(this, 1));
        this.Q1 = new ArrayList();
        this.S1 = new ArrayList();
        a aVar2 = new a(this, 4);
        this.T1 = aVar2;
        if (Rune.Companion.getAPPS_SUPPORT_DISCOVER_TAB()) {
            LogTagBuildersKt.info(this, "register DiscoverValueChangedReceiver");
            context.getContentResolver().registerContentObserver(Settings.System.getUriFor(CommonSettingsDataSource.Constants.INSTANCE.getKEY_DISCOVER_STATUS_SETTING().getName()), true, aVar2);
        }
    }

    public static String C(List list) {
        StringBuilder sb2 = new StringBuilder();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            sb2.append(((Object) ((e) it.next()).c().getLabel().getValue()) + " ");
        }
        String string = sb2.toString();
        k.l(string, "appLabels.toString()");
        return string;
    }

    public static List L(ArrayList arrayList) {
        ArrayList arrayList2 = new ArrayList(n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            e eVar = (e) it.next();
            arrayList2.add(new l(eVar.c().getId(), eVar.d(), eVar.e(), false));
        }
        return m.W0(arrayList2);
    }

    public static boolean W(UserHandle userHandle) {
        return k.d(Process.myUserHandle(), userHandle) || SemWrapper.INSTANCE.isDualAppId(UserHandleWrapper.INSTANCE.getIdentifier(userHandle));
    }

    /* JADX WARN: Code duplicated, block: B:18:0x005d  */
    public static boolean X(BaseItem baseItem) {
        boolean z2;
        if (baseItem instanceof AppItem) {
            return W(((AppItem) baseItem).getComponent().getUser());
        }
        if (baseItem instanceof FolderItem) {
            Map<IconItem, Integer> children = ((FolderItem) baseItem).getChildren();
            if (!children.isEmpty()) {
                for (Map.Entry<IconItem, Integer> entry : children.entrySet()) {
                    if (entry.getKey() instanceof AppItem) {
                        IconItem key = entry.getKey();
                        k.k(key, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                        if (W(((AppItem) key).getComponent().getUser())) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                    } else {
                        z2 = false;
                    }
                    if (z2) {
                    }
                }
            }
            return false;
        }
        return true;
    }

    public static final void a(ApplistViewModel applistViewModel, int i6) {
        HoneyDataSource honeyDataSource = applistViewModel.f6665l;
        ItemData honeyData = honeyDataSource.getHoneyData(i6);
        if (honeyData != null) {
            if (applistViewModel.T0 && !PersonUtils.INSTANCE.isWorkspaceUserId(UserHandleWrapper.INSTANCE.getUserHandle(honeyData.getProfileId()))) {
                applistViewModel.f6641a1 = new z(i6, 1, applistViewModel);
                return;
            }
            x xVar = new x();
            xVar.f16617e = -1;
            x xVar2 = new x();
            xVar2.f16617e = -1;
            if (applistViewModel.f6683r.useCoverData(applistViewModel.f6664k1)) {
                MultiDisplayPosition multiDisplayPosition = honeyData.getMultiDisplayPosition();
                if (multiDisplayPosition != null) {
                    ItemGroupData honeyGroupData = honeyDataSource.getHoneyGroupData(multiDisplayPosition.getContainerId());
                    xVar.f16617e = honeyGroupData != null ? honeyGroupData.getRank() : -1;
                    xVar2.f16617e = multiDisplayPosition.getRank();
                }
                int id2 = honeyData.getId();
                int i10 = xVar.f16617e;
                int i11 = xVar2.f16617e;
                StringBuilder sbS = android.support.v4.media.e.s("createFolder(useCoverData) ", id2, ", ", i10, ", ");
                sbS.append(i11);
                LogTagBuildersKt.info(applistViewModel, sbS.toString());
            } else {
                ItemGroupData honeyGroupData2 = honeyDataSource.getHoneyGroupData(honeyData.getContainerId());
                xVar.f16617e = honeyGroupData2 != null ? honeyGroupData2.getRank() : -1;
                xVar2.f16617e = honeyData.getRank();
                int id3 = honeyData.getId();
                int i12 = xVar.f16617e;
                int i13 = xVar2.f16617e;
                StringBuilder sbS2 = android.support.v4.media.e.s("createFolder ", id3, ", ", i12, ", ");
                sbS2.append(i13);
                LogTagBuildersKt.info(applistViewModel, sbS2.toString());
            }
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModel), null, null, new ma.n(applistViewModel, honeyData, i6, xVar, xVar2, null), 3, null);
        }
    }

    public static final String b(ApplistViewModel applistViewModel, e eVar) {
        applistViewModel.getClass();
        if (!(eVar.c() instanceof AppItem)) {
            return null;
        }
        IconItem iconItemC = eVar.c();
        k.k(iconItemC, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
        return ((AppItem) iconItemC).getComponent().getComponentName().flattenToShortString();
    }

    public static void d0(ApplistViewModel applistViewModel, List list, List list2, boolean z2, boolean z3, boolean z9, int i6) {
        if ((i6 & 16) != 0) {
            z9 = true;
        }
        applistViewModel.f6655h0.j(list, list2, z2, z3, false, z9, null, g1.r.f11524j);
    }

    public static final int e(ApplistViewModel applistViewModel, e eVar) {
        applistViewModel.getClass();
        if (!(eVar.c() instanceof AppItem)) {
            return 0;
        }
        IconItem iconItemC = eVar.c();
        k.k(iconItemC, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
        return ((AppItem) iconItemC).getComponent().getUserId();
    }

    public static final Object f(ApplistViewModel applistViewModel, PackageOperation packageOperation, Continuation continuation) {
        Object objHandlePackageAvailable$default;
        boolean z2 = applistViewModel.P1;
        mm.n nVar = mm.n.f17980a;
        if (z2) {
            LogTagBuildersKt.info(applistViewModel, "handlePackageEvent: animation is running! So, operation is postponed.");
            applistViewModel.Q1.add(packageOperation);
            return nVar;
        }
        boolean z3 = packageOperation instanceof PackageOperation.Removed;
        ArrayList arrayList = applistViewModel.E;
        ObservableArrayList observableArrayList = applistViewModel.D;
        if (z3) {
            ArrayList arrayListP0 = m.P0(arrayList, observableArrayList);
            j0 j0Var = new j0(applistViewModel);
            applistViewModel.f6656i.handlePackageRemoved(arrayListP0, (PackageOperation.Removed) packageOperation, j0Var);
            return nVar;
        }
        if (packageOperation instanceof PackageOperation.Added) {
            objHandlePackageAvailable$default = applistViewModel.f6656i.handlePackageAdded(m.P0(arrayList, observableArrayList), (PackageOperation.Added) packageOperation, new b0(applistViewModel), c0.f17572e, new d0(applistViewModel, null), continuation);
            if (objHandlePackageAvailable$default != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                objHandlePackageAvailable$default = nVar;
            }
            if (objHandlePackageAvailable$default != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                return nVar;
            }
        } else if (packageOperation instanceof PackageOperation.Changed) {
            objHandlePackageAvailable$default = applistViewModel.f6656i.handlePackageChanged(m.P0(arrayList, observableArrayList), (PackageOperation.Changed) packageOperation, false, new e0(applistViewModel, null), new f0(applistViewModel), g0.f17611e, new h0(applistViewModel), new i0(applistViewModel), continuation);
            if (objHandlePackageAvailable$default != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                objHandlePackageAvailable$default = nVar;
            }
            if (objHandlePackageAvailable$default != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                return nVar;
            }
        } else {
            if (!(packageOperation instanceof PackageOperation.Available)) {
                if (packageOperation instanceof PackageOperation.Unavailable) {
                    PackageEventOperator.handlePackageUnavailable$default(applistViewModel.f6656i, observableArrayList, (PackageOperation.Unavailable) packageOperation, null, 4, null);
                    return nVar;
                }
                if (!(packageOperation instanceof PackageOperation.Suspended)) {
                    return nVar;
                }
                PackageEventOperator.handlePackageSuspended$default(applistViewModel.f6656i, m.P0(arrayList, observableArrayList), (PackageOperation.Suspended) packageOperation, null, 4, null);
                return nVar;
            }
            objHandlePackageAvailable$default = PackageEventOperator.handlePackageAvailable$default(applistViewModel.f6656i, observableArrayList, (PackageOperation.Available) packageOperation, null, continuation, 4, null);
            if (objHandlePackageAvailable$default != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                return nVar;
            }
        }
        return objHandlePackageAvailable$default;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object g(ApplistViewModel applistViewModel, Outcome outcome, r rVar, Continuation continuation) {
        p0 p0Var;
        applistViewModel.getClass();
        if (continuation instanceof p0) {
            p0Var = (p0) continuation;
            int i6 = p0Var.f17658i;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                p0Var.f17658i = i6 - Integer.MIN_VALUE;
            } else {
                p0Var = new p0(applistViewModel, continuation);
            }
        } else {
            p0Var = new p0(applistViewModel, continuation);
        }
        Object obj = p0Var.f17656e;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = p0Var.f17658i;
        try {
            if (i10 == 0) {
                uh.a.l0(obj);
                boolean z2 = outcome instanceof Outcome.Start;
                ArrayList arrayList = applistViewModel.H;
                if (z2) {
                    Outcome.Start start = (Outcome.Start) outcome;
                    LogTagBuildersKt.info(applistViewModel, "loadItems[Start] " + start.getCount() + " " + start.getOption());
                    if (applistViewModel.f6699x != r.ALL_AT_HOME && start.getOption()) {
                        applistViewModel.B0();
                    }
                    if (applistViewModel.f6664k1) {
                        Context contextCreateWindowContext = applistViewModel.f6648e.createWindowContext(2038, null);
                        k.l(contextCreateWindowContext, "context.createWindowCont…PPLICATION_OVERLAY, null)");
                        applistViewModel.H0(contextCreateWindowContext);
                    }
                    applistViewModel.f6670m1 = start.getCount();
                    applistViewModel.L = 0;
                    applistViewModel.M = 0;
                    applistViewModel.E.clear();
                    arrayList.clear();
                    applistViewModel.C.clear();
                    applistViewModel.f6656i.clearJobs();
                } else if (outcome instanceof Outcome.Success) {
                    Trace.beginSection("Applist Page Load Success");
                    p0Var.f17658i = 1;
                    if (applistViewModel.e0(rVar, (Outcome.Success) outcome, p0Var) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else if (outcome instanceof Outcome.Failure) {
                    applistViewModel.f6670m1 = 0;
                    applistViewModel.F.setValue(Boolean.FALSE);
                    applistViewModel.V1 = null;
                    LogTagBuildersKt.errorInfo(applistViewModel, "load applist items failed ".concat(k9.c.S0(((Outcome.Failure) outcome).getE())));
                } else if (outcome instanceof Outcome.Progress) {
                    e eVar = (e) ((Outcome.Progress) outcome).getData();
                    if (eVar != null) {
                        LogTagBuildersKt.info(applistViewModel, "Loading Item : " + eVar);
                        if (eVar instanceof ha.d) {
                            FolderItem folderItem = ((ha.d) eVar).f12936e;
                            folderItem.getFolderEvent().setLabelChanged(new x0(applistViewModel));
                            folderItem.getFolderEvent().setRemoveFolder(new y0(applistViewModel));
                        }
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModel), null, null, new z0(applistViewModel, eVar, null), 3, null);
                        arrayList.add(eVar);
                    }
                } else if (outcome instanceof Outcome.PartialComplete) {
                    Outcome.PartialComplete partialComplete = (Outcome.PartialComplete) outcome;
                    applistViewModel.a0(partialComplete.getRank(), partialComplete.getFirstLoadingComplete());
                }
                return mm.n.f17980a;
            }
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            Trace.endSection();
            return mm.n.f17980a;
        } catch (Throwable th2) {
            Trace.endSection();
            throw th2;
        }
    }

    public static final void h(ApplistViewModel applistViewModel, int i6) {
        applistViewModel.getClass();
        LogTagBuildersKt.info(applistViewModel, "onFolderLabelChanged: " + i6);
        if (applistViewModel.B()) {
            applistViewModel.D0(true);
        }
    }

    public static final void i(ApplistViewModel applistViewModel) {
        int i6 = applistViewModel.f6660j0 * applistViewModel.f6663k0;
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Object obj : applistViewModel.C) {
            Integer numValueOf = Integer.valueOf(((e) obj).d());
            Object arrayList = linkedHashMap.get(numValueOf);
            if (arrayList == null) {
                arrayList = new ArrayList();
                linkedHashMap.put(numValueOf, arrayList);
            }
            ((List) arrayList).add(obj);
        }
        int i10 = 1;
        for (Map.Entry entry : linkedHashMap.entrySet()) {
            int iIntValue = ((Number) entry.getKey()).intValue();
            int i11 = i10;
            i10 = 0;
            for (e eVar : m.R0((List) entry.getValue(), new i(21))) {
                int i12 = i11 % i6;
                if (eVar.e() != i12) {
                    eVar.h(i12);
                    int i13 = ((iIntValue * i6) + i11) / i6;
                    if (eVar.d() != i13) {
                        i10++;
                    } else {
                        i13 = iIntValue;
                    }
                    eVar.g(i13);
                    ((fa.q) applistViewModel.f6654h).t(eVar);
                    LogTagBuildersKt.info(applistViewModel, "updateItemRankOnItemAdded item: " + eVar);
                }
                i11++;
            }
        }
    }

    public static void q(ApplistViewModel applistViewModel, int i6, boolean z2) {
        ObservableArrayList observableArrayList;
        Object next;
        e eVarD;
        ArrayList arrayList = applistViewModel.f6666l0;
        Iterator it = arrayList.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            observableArrayList = applistViewModel.f6681q0;
            if (!zHasNext) {
                break;
            }
            BaseItem baseItem = (BaseItem) it.next();
            Iterator<T> it2 = observableArrayList.iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
            } while (!(((e) next).c().getId() == baseItem.getId()));
            e eVar = (e) next;
            if (eVar != null && (eVarD = applistViewModel.D(i6)) != null) {
                LogTagBuildersKt.info(applistViewModel, "addToExistFolder source: " + eVar + "  target: " + eVarD);
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModel), null, null, new h(eVarD, eVar, z2, true, null), 3, null);
            }
        }
        SALogging.insertEventLog$default(applistViewModel.M(), applistViewModel.f6648e, k.d(applistViewModel.f6697w0, AppScreen.Select.INSTANCE) ? SALogging.Constants.Screen.APPS_SELECT_MODE : SALogging.Constants.Screen.APPS_SELECTED, SALogging.Constants.Event.ADD_TO_FOLDER_GESTURE, 0L, null, null, 56, null);
        arrayList.clear();
        observableArrayList.clear();
    }

    public static void r0(int i6, int i10, ApplistViewModel applistViewModel, boolean z2) {
        ObservableArrayList observableArrayList;
        if ((i10 & 1) != 0) {
            z2 = false;
        }
        if ((i10 & 2) != 0) {
            i6 = -1;
        }
        ArrayList arrayList = applistViewModel.f6666l0;
        Iterator it = arrayList.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            observableArrayList = applistViewModel.f6681q0;
            if (!zHasNext) {
                break;
            }
            BaseItem baseItem = (BaseItem) it.next();
            LogTagBuildersKt.info(applistViewModel, "removeFolderDropItem " + baseItem);
            e eVarD = applistViewModel.D(baseItem.getId());
            if (eVarD == null) {
                eVarD = new ha.c((AppItem) baseItem, -1, -1);
            } else {
                applistViewModel.k0(baseItem.getId(), false);
            }
            observableArrayList.add(eVarD);
        }
        if (applistViewModel.F()) {
            e eVarD2 = applistViewModel.D(i6);
            if (eVarD2 != null) {
                ArrayList arrayList2 = applistViewModel.f6690t0;
                ArrayList arrayList3 = new ArrayList();
                for (Object obj : arrayList2) {
                    if (((l) obj).f12951b == eVarD2.d()) {
                        arrayList3.add(obj);
                    }
                }
                if (arrayList3.size() == applistViewModel.f6660j0 * applistViewModel.f6663k0 && (!observableArrayList.isEmpty())) {
                    Iterator<T> it2 = observableArrayList.iterator();
                    if (!it2.hasNext()) {
                        throw new NoSuchElementException();
                    }
                    Integer numValueOf = Integer.valueOf(((e) it2.next()).e());
                    while (it2.hasNext()) {
                        Integer numValueOf2 = Integer.valueOf(((e) it2.next()).e());
                        if (numValueOf.compareTo(numValueOf2) < 0) {
                            numValueOf = numValueOf2;
                        }
                    }
                    int iIntValue = numValueOf.intValue();
                    Iterator<T> it3 = observableArrayList.iterator();
                    if (!it3.hasNext()) {
                        throw new NoSuchElementException();
                    }
                    int iD = ((e) it3.next()).d();
                    while (it3.hasNext()) {
                        int iD2 = ((e) it3.next()).d();
                        if (iD < iD2) {
                            iD = iD2;
                        }
                    }
                    t0(applistViewModel, iIntValue, iD, 0, 4);
                    applistViewModel.K0();
                }
            }
            applistViewModel.l0(true, true);
        }
        applistViewModel.f6687s0.clear();
        if (z2) {
            arrayList.clear();
        }
    }

    public static void s0(ApplistViewModel applistViewModel, List list, um.c cVar, int i6) {
        boolean z2 = (i6 & 2) != 0;
        boolean z3 = (i6 & 4) != 0;
        applistViewModel.getClass();
        Iterator it = list.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            ArrayList arrayList = applistViewModel.E;
            if (!zHasNext) {
                applistViewModel.o0(arrayList);
                applistViewModel.n0();
                applistViewModel.f6655h0.j(list, applistViewModel.N(), true, z2, z3, true, null, g1.r.f11526l);
                return;
            } else {
                e eVar = (e) it.next();
                applistViewModel.C.remove(eVar);
                arrayList.remove(eVar);
                cVar.invoke(eVar);
            }
        }
    }

    public static void t0(ApplistViewModel applistViewModel, int i6, int i10, int i11, int i12) {
        Integer numValueOf;
        ArrayList arrayList;
        int iIntValue;
        int iIntValue2;
        int i13 = i6;
        int i14 = (i12 & 4) != 0 ? 1 : i11;
        boolean z2 = (i12 & 8) != 0;
        if (applistViewModel.F()) {
            ArrayList arrayList2 = applistViewModel.f6687s0;
            arrayList2.clear();
            ArrayList arrayList3 = applistViewModel.f6690t0;
            ArrayList arrayList4 = new ArrayList();
            for (Object obj : arrayList3) {
                l lVar = (l) obj;
                int i15 = lVar.f12951b;
                if (i15 < i10 || (i15 == i10 && lVar.f12952c < i13)) {
                    arrayList4.add(obj);
                }
            }
            int i16 = 10;
            ArrayList arrayList5 = new ArrayList(n.u0(arrayList4, 10));
            Iterator it = arrayList4.iterator();
            while (it.hasNext()) {
                l lVarA = l.a((l) it.next());
                lVarA.f12953d = z2;
                arrayList5.add(lVarA);
            }
            arrayList2.addAll(arrayList5);
            Iterator it2 = arrayList3.iterator();
            if (it2.hasNext()) {
                numValueOf = Integer.valueOf(((l) it2.next()).f12951b);
                while (it2.hasNext()) {
                    Integer numValueOf2 = Integer.valueOf(((l) it2.next()).f12951b);
                    if (numValueOf.compareTo(numValueOf2) < 0) {
                        numValueOf = numValueOf2;
                    }
                }
            } else {
                numValueOf = null;
            }
            int iIntValue3 = numValueOf != null ? numValueOf.intValue() : 0;
            int i17 = applistViewModel.f6660j0 * applistViewModel.f6663k0;
            int i18 = i14 + i13;
            int i19 = (i18 / i17) + i10;
            b it3 = new an.c(i10, iIntValue3).iterator();
            while (it3.f538i) {
                int iA = it3.a();
                if (iA == i10) {
                    arrayList = new ArrayList();
                    for (Object obj2 : arrayList3) {
                        l lVar2 = (l) obj2;
                        if (lVar2.f12951b == iA && lVar2.f12952c >= i13) {
                            arrayList.add(obj2);
                        }
                    }
                } else {
                    arrayList = new ArrayList();
                    for (Object obj3 : arrayList3) {
                        if (((l) obj3).f12951b == iA) {
                            arrayList.add(obj3);
                        }
                    }
                }
                ArrayList arrayList6 = new ArrayList(n.u0(arrayList, i16));
                Iterator it4 = arrayList.iterator();
                while (it4.hasNext()) {
                    arrayList6.add(l.a((l) it4.next()));
                }
                if (iA != i10 || !arrayList6.isEmpty() || i18 <= i17) {
                    int i20 = i18 % i17;
                    int i21 = applistViewModel.f6660j0 * applistViewModel.f6663k0;
                    int i22 = 0;
                    for (Object obj4 : m.R0(arrayList6, k.p(fa.d.f10839k, fa.d.f10840l))) {
                        int i23 = i22 + 1;
                        if (i22 < 0) {
                            uh.a.k0();
                            throw null;
                        }
                        l lVarA2 = l.a((l) obj4);
                        int i24 = i22 + i20;
                        lVarA2.f12952c = i24 % i21;
                        lVarA2.f12951b = (i24 / i21) + i19;
                        arrayList2.add(lVarA2);
                        i22 = i23;
                    }
                    if (arrayList6.size() + i18 > i17) {
                        Iterator it5 = arrayList2.iterator();
                        if (!it5.hasNext()) {
                            throw new NoSuchElementException();
                        }
                        Integer numValueOf3 = Integer.valueOf(((l) it5.next()).f12951b);
                        while (it5.hasNext()) {
                            Integer numValueOf4 = Integer.valueOf(((l) it5.next()).f12951b);
                            if (numValueOf3.compareTo(numValueOf4) < 0) {
                                numValueOf3 = numValueOf4;
                            }
                        }
                        iIntValue = numValueOf3.intValue();
                        ArrayList arrayList7 = new ArrayList();
                        for (Object obj5 : arrayList2) {
                            if (((l) obj5).f12951b == iIntValue) {
                                arrayList7.add(obj5);
                            }
                        }
                        Iterator it6 = arrayList7.iterator();
                        if (!it6.hasNext()) {
                            throw new NoSuchElementException();
                        }
                        Integer numValueOf5 = Integer.valueOf(((l) it6.next()).f12952c);
                        while (it6.hasNext()) {
                            Integer numValueOf6 = Integer.valueOf(((l) it6.next()).f12952c);
                            if (numValueOf5.compareTo(numValueOf6) < 0) {
                                numValueOf5 = numValueOf6;
                            }
                        }
                        iIntValue2 = numValueOf5.intValue() + 1;
                    } else {
                        ArrayList arrayList8 = new ArrayList();
                        for (Object obj6 : arrayList2) {
                            if (((l) obj6).f12951b == iA) {
                                arrayList8.add(obj6);
                            }
                        }
                        if (arrayList8.isEmpty()) {
                            iIntValue = iA + 1;
                        } else {
                            Iterator it7 = arrayList2.iterator();
                            if (!it7.hasNext()) {
                                throw new NoSuchElementException();
                            }
                            Integer numValueOf7 = Integer.valueOf(((l) it7.next()).f12951b);
                            while (it7.hasNext()) {
                                Integer numValueOf8 = Integer.valueOf(((l) it7.next()).f12951b);
                                if (numValueOf7.compareTo(numValueOf8) < 0) {
                                    numValueOf7 = numValueOf8;
                                }
                            }
                            iIntValue = numValueOf7.intValue() + 1;
                        }
                        iIntValue2 = 0;
                    }
                    i19 = iIntValue;
                    i18 = iIntValue2;
                }
                i13 = i6;
                i16 = 10;
            }
            applistViewModel.f6655h0.m(arrayList2);
        }
    }

    public static ArrayList w(ApplistViewModel applistViewModel, List list, boolean z2, String str, int i6) {
        int i10 = 0;
        if ((i6 & 1) != 0) {
            z2 = false;
        }
        int i11 = 2;
        if ((i6 & 2) != 0) {
            str = "";
        }
        applistViewModel.getClass();
        ArrayList arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(((e) it.next()).a());
        }
        StringBuilder sb2 = new StringBuilder();
        int i12 = applistViewModel.f6660j0 * applistViewModel.f6663k0;
        int i13 = 1;
        boolean z3 = str.length() > 0;
        sb2.append(android.support.v4.media.e.n("[", applistViewModel.f6660j0, " x ", applistViewModel.f6663k0, "] \n [0 page] "));
        int i14 = 0;
        for (Object obj : m.R0(arrayList, z2 ? new a0(new y(new ma.z(new y(new ma.x(applistViewModel, i10), applistViewModel, i10), TitleComparator.INSTANCE, i10), applistViewModel, i13), i10) : new a0(new y(new y(new ma.z(new ma.x(applistViewModel, i13), TitleComparator.INSTANCE, i13), applistViewModel, i11), applistViewModel, 3), i13))) {
            int i15 = i10 + 1;
            if (i10 < 0) {
                uh.a.k0();
                throw null;
            }
            e eVar = (e) obj;
            eVar.g(i10 / i12);
            eVar.h(i10 % i12);
            if (z3) {
                eVar.c().getContrastWord().setValue(str);
            }
            if (eVar.d() != i14) {
                i14++;
                sb2.append(" [" + i14 + " page] ");
            }
            sb2.append(eVar.c().getId() + ",");
            i10 = i15;
        }
        LogTagBuildersKt.info(applistViewModel, "convertAlphabeticOrderedList: " + ((Object) sb2));
        return arrayList;
    }

    public final e A(int i6) {
        Object next;
        Iterator<T> it = this.C.iterator();
        while (it.hasNext()) {
            next = it.next();
            if (i6 == ((e) next).c().getId()) {
                return (e) next;
            }
        }
        next = null;
        return (e) next;
    }

    public final void A0(boolean z2) {
        this.f6685r1 = z2;
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new s0(this, z2, null), 3, null);
    }

    public final boolean B() {
        return k.d(this.f6667l1, PreferenceDataSource.SortType.ALPHABETIC_GRID.name()) || this.f6699x == r.ALL_AT_HOME || this.f6688s1;
    }

    public final void B0() {
        this.L0 = true;
        if (k.d(this.f6695v0, AppScreen.Grid.INSTANCE) || this.S0) {
            return;
        }
        Boolean bool = Boolean.TRUE;
        this.M0.setValue(bool);
        LiveData liveData = this.f6652g0;
        MutableLiveData mutableLiveData = this.f6643b1;
        if (liveData != null && k.d(this.Q0.getValue(), bool)) {
            mutableLiveData.setValue(Integer.valueOf(O(false)));
        }
        LogTagBuildersKt.info(this, "showWorkTab() _workTabButtonHeight: " + mutableLiveData.getValue());
    }

    public final void C0() {
        LogTagBuildersKt.info(this, "showWorkTabAndHideIndicator() currentState: " + this.f6695v0);
        if (k.d(this.f6695v0, AppScreen.Grid.INSTANCE)) {
            this.S0 = false;
            return;
        }
        L0(true);
        this.Q0.setValue(Boolean.FALSE);
        this.f6643b1.setValue(Integer.valueOf(O(true)));
        this.S0 = false;
    }

    public final e D(int i6) {
        Object next;
        Iterator<T> it = this.C.iterator();
        while (it.hasNext()) {
            next = it.next();
            if (((e) next).c().getId() == i6) {
                return (e) next;
            }
        }
        next = null;
        return (e) next;
    }

    public final void D0(boolean z2) {
        this.f6655h0.m(L(N()));
        if (z2) {
            this.f6655h0.e();
        }
        LogTagBuildersKt.info(this, "sorted ByAlphabeticOrder");
    }

    public final e E(int i6, int i10) {
        Object next;
        Iterator<T> it = this.C.iterator();
        while (it.hasNext()) {
            next = it.next();
            e eVar = (e) next;
            if (eVar.d() == i10 && eVar.e() == i6) {
                return (e) next;
            }
        }
        next = null;
        return (e) next;
    }

    public final void E0(List list, boolean z2) {
        boolean z3;
        LogTagBuildersKt.info(this, "startDrag draggedFromApplist: " + z2);
        ArrayList arrayList = this.f6690t0;
        int i6 = 1;
        if (!arrayList.isEmpty()) {
            return;
        }
        this.f6669m0 = z2;
        for (e eVar : this.C) {
            arrayList.add(new l(eVar.c().getId(), eVar.d(), eVar.e(), true));
        }
        ArrayList arrayList2 = this.f6666l0;
        arrayList2.clear();
        arrayList2.addAll(list);
        if (list.isEmpty()) {
            z3 = false;
            break;
        }
        Iterator it = list.iterator();
        while (true) {
            if (it.hasNext()) {
                if (((BaseItem) it.next()) instanceof FolderItem) {
                    z3 = true;
                    break;
                }
            } else {
                z3 = false;
                break;
            }
        }
        this.h1 = z3;
        if (F() && z2) {
            Iterator it2 = list.iterator();
            while (it2.hasNext()) {
                arrayList.removeIf(new com.honeyspace.ui.common.widget.d(3, new ma.k((BaseItem) it2.next(), i6)));
            }
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            for (Object obj : arrayList) {
                Integer numValueOf = Integer.valueOf(((l) obj).f12951b);
                Object arrayList3 = linkedHashMap.get(numValueOf);
                if (arrayList3 == null) {
                    arrayList3 = new ArrayList();
                    linkedHashMap.put(numValueOf, arrayList3);
                }
                ((List) arrayList3).add(obj);
            }
            Iterator it3 = linkedHashMap.entrySet().iterator();
            while (it3.hasNext()) {
                int i10 = 0;
                for (Object obj2 : m.R0((List) ((Map.Entry) it3.next()).getValue(), new i(20))) {
                    int i11 = i10 + 1;
                    if (i10 < 0) {
                        uh.a.k0();
                        throw null;
                    }
                    ((l) obj2).f12952c = i10;
                    i10 = i11;
                }
            }
        }
    }

    public final boolean F() {
        return k.d(this.f6667l1, PreferenceDataSource.SortType.CUSTOM_GRID.name());
    }

    public final void F0() {
        LogTagBuildersKt.info(this, "startGridState");
        ArrayList arrayList = this.f6703y0;
        if (arrayList.isEmpty()) {
            ObservableArrayList observableArrayList = this.C;
            ArrayList arrayList2 = new ArrayList(n.u0(observableArrayList, 10));
            Iterator<T> it = observableArrayList.iterator();
            while (it.hasNext()) {
                arrayList2.add(((e) it.next()).a());
            }
            arrayList.addAll(arrayList2);
            this.f6706z0 = this.f6660j0;
            this.A0 = this.f6663k0;
        }
        this.B0 = true;
    }

    public final MutableLiveData G() {
        return this.P;
    }

    public final void G0(ha.d dVar, e eVar, ArrayList arrayList, int i6) {
        eVar.h(0);
        eVar.g(0);
        FolderItem folderItem = dVar.f12936e;
        folderItem.getChildren().put(eVar.c(), Integer.valueOf(eVar.e()));
        ContainerType containerType = ContainerType.FOLDER;
        fa.q qVar = (fa.q) this.f6654h;
        qVar.u(eVar, i6, containerType);
        int i10 = this.f6660j0 * this.f6663k0;
        Iterator it = arrayList.iterator();
        int i11 = 1;
        while (it.hasNext()) {
            e eVar2 = (e) it.next();
            eVar2.h(i11);
            eVar2.g(eVar2.e() / i10);
            folderItem.getChildren().put(eVar2.c(), Integer.valueOf(eVar2.e()));
            qVar.u(eVar2, i6, ContainerType.FOLDER);
            LogTagBuildersKt.info(this, "updateCreatedFolderChildItem source: " + eVar2);
            i11++;
        }
    }

    public final int H(int i6) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        ObservableArrayList observableArrayList = this.C;
        for (Object obj : observableArrayList) {
            Integer numValueOf = Integer.valueOf(((e) obj).d());
            Object arrayList = linkedHashMap.get(numValueOf);
            if (arrayList == null) {
                arrayList = new ArrayList();
                linkedHashMap.put(numValueOf, arrayList);
            }
            ((List) arrayList).add(obj);
        }
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        for (Map.Entry entry : linkedHashMap.entrySet()) {
            if (((Number) entry.getKey()).intValue() >= i6) {
                linkedHashMap2.put(entry.getKey(), entry.getValue());
            }
        }
        for (Map.Entry entry2 : linkedHashMap2.entrySet()) {
            if (!Y(((Number) entry2.getKey()).intValue(), observableArrayList)) {
                return ((Number) entry2.getKey()).intValue();
            }
        }
        return -1;
    }

    public final void H0(Context context) {
        k.m(context, "c");
        MutableLiveData mutableLiveData = this.Q0;
        boolean zD = k.d(this.f6695v0, AppScreen.Grid.INSTANCE);
        MutableStateFlow mutableStateFlow = this.J0;
        mutableLiveData.setValue(Boolean.valueOf(zD || ModelFeature.Companion.isTabletModel() || !(K(context) == 2 || this.U0) || (!(((Boolean) this.M0.getValue()).booleanValue() || ((Boolean) mutableStateFlow.getValue()).booleanValue()) || this.S0)));
        boolean zD2 = k.d(mutableLiveData.getValue(), Boolean.FALSE);
        MutableLiveData mutableLiveData2 = this.f6643b1;
        if (zD2) {
            mutableLiveData2.setValue(Integer.valueOf(O(true)));
            if (this.f6664k1) {
                this.f6647d1.setValue(0);
                return;
            }
            return;
        }
        if (Rune.Companion.getAPPS_SUPPORT_DISCOVER_TAB() && ((Boolean) mutableStateFlow.getValue()).booleanValue()) {
            mutableLiveData2.setValue(Integer.valueOf(O(false)));
        }
    }

    public final ObservableArrayList I() {
        return this.D;
    }

    public final void I0(ArrayList arrayList, ArrayList arrayList2) {
        Integer numValueOf;
        Iterator it = arrayList.iterator();
        Integer num = null;
        if (it.hasNext()) {
            numValueOf = Integer.valueOf(((e) it.next()).d());
            while (it.hasNext()) {
                Integer numValueOf2 = Integer.valueOf(((e) it.next()).d());
                if (numValueOf.compareTo(numValueOf2) < 0) {
                    numValueOf = numValueOf2;
                }
            }
        } else {
            numValueOf = null;
        }
        this.L = (numValueOf != null ? numValueOf.intValue() : -1) + 1;
        Iterator it2 = arrayList2.iterator();
        if (it2.hasNext()) {
            Integer numValueOf3 = Integer.valueOf(((e) it2.next()).d());
            loop0: while (true) {
                num = numValueOf3;
                do {
                    if (!it2.hasNext()) {
                        break loop0;
                    } else {
                        numValueOf3 = Integer.valueOf(((e) it2.next()).d());
                    }
                } while (num.compareTo(numValueOf3) >= 0);
            }
        }
        this.M = (num != null ? num.intValue() : -1) + 1;
    }

    public final LiveData J() {
        LiveData liveData = this.f6652g0;
        if (liveData != null) {
            return liveData;
        }
        k.Z("layoutInfo");
        throw null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void J0(float f10) {
        ha.n nVar;
        ha.n nVar2;
        ha.n nVar3;
        MutableLiveData mutableLiveData = this.f6691t1;
        if (!k.c((Float) mutableLiveData.getValue(), 0.0f)) {
            mutableLiveData.setValue(Float.valueOf(ExtensionFloat.INSTANCE.comp(f10)));
        }
        MutableLiveData mutableLiveData2 = this.f6646d0;
        if (k.c((Float) mutableLiveData2.getValue(), 1.0f)) {
            mutableLiveData2.setValue(Float.valueOf(1.0f));
        } else {
            mutableLiveData2.setValue(Float.valueOf(InterpolatorUtil.Companion.getACCEL_2_INTERPOLATOR().getInterpolation(f10)));
        }
        q qVar = (q) J().getValue();
        if (qVar != null && (nVar3 = qVar.f12997p) != null) {
            MutableLiveData mutableLiveData3 = this.f6640a0;
            if (k.c((Float) mutableLiveData3.getValue(), nVar3.a())) {
                mutableLiveData3.setValue(Float.valueOf(nVar3.a()));
            } else {
                mutableLiveData3.setValue(Float.valueOf(((nVar3.a() - this.f6644c0) * f10) + this.f6644c0));
            }
            MutableLiveData mutableLiveData4 = this.J1;
            int i6 = this.L1;
            mutableLiveData4.setValue(Integer.valueOf((int) (i6 - ((i6 - nVar3.C()) * f10))));
        }
        MutableLiveData mutableLiveData5 = this.O;
        if (k.c((Float) mutableLiveData5.getValue(), 1.0f)) {
            mutableLiveData5.setValue(Float.valueOf(1.0f));
        } else {
            float f11 = this.N;
            mutableLiveData5.setValue(Float.valueOf(((1.0f - f11) * f10) + f11));
        }
        MutableLiveData mutableLiveData6 = this.U;
        if (k.c((Float) mutableLiveData6.getValue(), 0.0f)) {
            mutableLiveData6.setValue(Float.valueOf(0.0f));
        } else {
            mutableLiveData6.setValue(Float.valueOf((1 - f10) * this.R));
        }
        q qVar2 = (q) J().getValue();
        if (qVar2 != null && (nVar2 = qVar2.f12997p) != null) {
            MutableLiveData mutableLiveData7 = this.f6701x1;
            Integer num = (Integer) mutableLiveData7.getValue();
            int iD = nVar2.d();
            if (num != null && num.intValue() == iD) {
                mutableLiveData7.setValue(Integer.valueOf(nVar2.d()));
            } else {
                mutableLiveData7.setValue(Integer.valueOf((int) (((nVar2.d() - this.f6707z1) * f10) + this.f6707z1)));
            }
            MutableLiveData mutableLiveData8 = this.A1;
            Integer num2 = (Integer) mutableLiveData8.getValue();
            int iB = nVar2.b();
            if (num2 != null && num2.intValue() == iB) {
                mutableLiveData8.setValue(Integer.valueOf(nVar2.b()));
            } else {
                mutableLiveData8.setValue(Integer.valueOf((int) (((nVar2.b() - this.C1) * f10) + this.C1)));
            }
        }
        q qVar3 = (q) J().getValue();
        if (qVar3 == null || (nVar = qVar3.f12997p) == null) {
            return;
        }
        MutableLiveData mutableLiveData9 = this.D1;
        Integer num3 = (Integer) mutableLiveData9.getValue();
        if (num3 != null && num3.intValue() == 0) {
            mutableLiveData9.setValue(0);
        } else {
            int i10 = this.F1;
            mutableLiveData9.setValue(Integer.valueOf((int) (((0 - i10) * f10) + i10)));
        }
        MutableLiveData mutableLiveData10 = this.G1;
        Integer num4 = (Integer) mutableLiveData10.getValue();
        int iH = nVar.h();
        if (num4 != null && num4.intValue() == iH) {
            mutableLiveData10.setValue(Integer.valueOf(nVar.h()));
        } else {
            mutableLiveData10.setValue(Integer.valueOf((int) (((nVar.h() - this.I1) * f10) + this.I1)));
        }
    }

    public final int K(Context context) {
        k.m(context, "c");
        if (!this.f6664k1) {
            return context.getResources().getConfiguration().orientation;
        }
        Context contextCreateWindowContext = this.f6648e.createWindowContext(2038, null);
        k.l(contextCreateWindowContext, "context.createWindowCont…PPLICATION_OVERLAY, null)");
        return contextCreateWindowContext.getResources().getConfiguration().orientation;
    }

    public final void K0() {
        Object next;
        l lVar;
        for (e eVar : this.C) {
            Iterator it = this.f6687s0.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                } else {
                    next = it.next();
                    lVar = (l) next;
                }
            } while (!(lVar.f12950a == eVar.c().getId() && !(lVar.f12952c == eVar.e() && lVar.f12951b == eVar.d())));
            l lVar2 = (l) next;
            if (lVar2 != null) {
                eVar.h(lVar2.f12952c);
                eVar.g(lVar2.f12951b);
                ((fa.q) this.f6654h).t(eVar);
            }
        }
    }

    public final void L0(boolean z2) {
        this.O0.setValue(Boolean.valueOf(z2));
    }

    public final SALogging M() {
        return (SALogging) this.N1.getValue();
    }

    public final ArrayList N() {
        boolean zB = B();
        ObservableArrayList observableArrayList = this.C;
        return zB ? w(this, observableArrayList, false, null, 3) : observableArrayList;
    }

    public final int O(boolean z2) {
        q qVar;
        ha.n nVar;
        if (z2 || (qVar = (q) J().getValue()) == null || (nVar = qVar.f12997p) == null) {
            return 0;
        }
        return nVar.K();
    }

    public final void P(ComponentKey componentKey) {
        if (this.f6692u.getGameAppList().contains(new PackageKey(componentKey.getPackageName(), componentKey.getUser()))) {
            Integer num = (Integer) this.f6689t.get(GlobalSettingKeys.INSTANCE.getGAME_HIDDEN_ENABLED()).getValue();
            if (num != null && num.intValue() == 1) {
                Q(HiddenType.GAME, uh.a.O(componentKey));
            }
        }
    }

    public final void Q(HiddenType hiddenType, List list) {
        ComponentKey componentKey;
        k.m(hiddenType, "hiddenType");
        k.m(list, "hideList");
        LogTagBuildersKt.info(this, "hideApps hideList size : " + list.size());
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(this.C);
        arrayList.addAll(this.E);
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (((e) obj) instanceof ha.c) {
                arrayList2.add(obj);
            }
        }
        ArrayList arrayList3 = new ArrayList();
        Iterator it = arrayList2.iterator();
        while (true) {
            boolean z2 = true;
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            e eVar = (e) next;
            if (list.isEmpty()) {
                z2 = false;
                break;
            }
            Iterator it2 = list.iterator();
            do {
                if (!it2.hasNext()) {
                    z2 = false;
                    break;
                } else {
                    componentKey = (ComponentKey) it2.next();
                    k.k(eVar, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.applist.domain.model.ApplistItem.App");
                }
            } while (!((ha.c) eVar).f12930e.getComponent().equals(componentKey));
            if (z2) {
                arrayList3.add(next);
            }
        }
        if (!arrayList3.isEmpty()) {
            LogTagBuildersKt.info(this, "hideApps : ".concat(C(arrayList3)));
            s0(this, arrayList3, new a2.c(16, this, hiddenType), 4);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void R() {
        LogTagBuildersKt.info(this, "hideMonetizeTab() currentState: " + this.f6695v0 + ", workTabHiddenBySwipe: " + this.S0);
        if (k.d(this.f6695v0, AppScreen.Grid.INSTANCE) || this.S0 || ((Boolean) this.N0.getValue()).booleanValue()) {
            return;
        }
        this.f6643b1.setValue(Integer.valueOf(O(true)));
    }

    public final void S() {
        SALogging.insertEventLog$default(M(), this.f6648e, k.d(this.f6697w0, AppScreen.Select.INSTANCE) ? SALogging.Constants.Screen.APPS_SELECT_MODE : SALogging.Constants.Screen.APPS_SELECTED, SALogging.Constants.Event.CREATE_FOLDER_COMBINED_TWO_ITEMS, 0L, null, null, 56, null);
    }

    public final ha.d T(int i6, int i10, int i11, BaseItem baseItem) {
        ha.d dVar = new ha.d(this.f6662k.createFolderItem(i11, (916 & 2) != 0 ? -1 : 0, (916 & 4) != 0 ? null : null, (916 & 8) != 0 ? "" : null, (916 & 16) == 0 ? null : null, (916 & 32) != 0 ? 0 : 0, (916 & 64) != 0 ? new LinkedHashMap() : null, (916 & 128) != 0 ? UserHandleWrapper.INSTANCE.getMyUserId() : ((baseItem instanceof AppItem) && this.T0 && !X(baseItem)) ? ((AppItem) baseItem).getComponent().getUserId() : UserHandleWrapper.INSTANCE.getMyUserId(), (916 & 256) != 0 ? IconItemDataCreator.AnonymousClass1.INSTANCE : new ma.l(this, 3), (916 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? IconItemDataCreator.C02722.INSTANCE : new ma.m(this, 1)), i6, i10);
        LogTagBuildersKt.info(this, "insertFolderItem " + dVar);
        ((fa.q) this.f6654h).m(dVar, this.f6705z);
        return dVar;
    }

    public final boolean U() {
        Integer num = (Integer) this.f6689t.get(CommonSettingsDataSource.Constants.INSTANCE.getKEY_DISCOVER_STATUS_SETTING()).getValue();
        return num == null || num.intValue() != 0;
    }

    public final boolean V() {
        MutableStateFlow state = HoneySharedDataKt.getState(this.f6668m, "IsNewDex");
        return state != null && ((Boolean) state.getValue()).booleanValue();
    }

    public final boolean Y(int i6, ArrayList arrayList) {
        ArrayList arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((e) next).d() == i6) {
                arrayList2.add(next);
            }
        }
        return arrayList2.size() == this.f6660j0 * this.f6663k0;
    }

    public final void Z(int i6, r rVar, boolean z2, boolean z3) {
        try {
            Trace.beginSection("applist loadItems");
            synchronized (this.S1) {
                this.S1.clear();
            }
            ia.a aVar = this.f6654h;
            int i10 = this.f6702y;
            if (i10 < 0) {
                i10 = 0;
            }
            int i11 = i10;
            boolean z9 = this.f6664k1;
            fa.q qVar = (fa.q) aVar;
            qVar.getClass();
            k.m(rVar, "loadType");
            Flow flowM227catch = FlowKt.m227catch(FlowKt.flow(new fa.a(z9, qVar, i6, rVar, i11, z3, false, z2, null)), new fa.b(null));
            k.k(flowM227catch, "null cannot be cast to non-null type kotlinx.coroutines.flow.Flow<com.honeyspace.ui.common.Outcome<com.honeyspace.ui.honeypots.applist.domain.model.ApplistItem>>");
            FlowKt.launchIn(FlowKt.onEach(flowM227catch, new q0(this, rVar, null)), ViewModelKt.getViewModelScope(this));
            Trace.endSection();
        } catch (Throwable th2) {
            Trace.endSection();
            throw th2;
        }
    }

    public final void a0(int i6, boolean z2) {
        MutableStateFlow mutableStateFlow = this.f6658i1;
        MutableStateFlow mutableStateFlow2 = this.f6676o1;
        try {
            Trace.beginSection("Applist Page Loading " + i6);
            n(i6, this.f6699x != r.ALL_AT_HOME);
            boolean z3 = this.T0;
            ArrayList arrayList = this.E;
            ObservableArrayList observableArrayList = this.C;
            if (z3) {
                I0(arrayList, observableArrayList);
            } else {
                I0(observableArrayList, arrayList);
            }
            if (!((Boolean) mutableStateFlow2.getValue()).booleanValue()) {
                mutableStateFlow2.setValue(Boolean.TRUE);
            }
            if (this.f6664k1 && !((Boolean) mutableStateFlow.getValue()).booleanValue() && z2) {
                mutableStateFlow.setValue(Boolean.TRUE);
            }
        } finally {
            Trace.endSection();
        }
    }

    public final void b0(int i6, int i10, boolean z2) {
        Object obj;
        Object next;
        ObservableArrayList observableArrayList = this.C;
        Iterator<T> it = observableArrayList.iterator();
        do {
            obj = null;
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((e) next).c().getId() == i6));
        e eVar = (e) next;
        if (eVar == null) {
            return;
        }
        for (Object obj2 : observableArrayList) {
            if (((e) obj2).c().getId() == i10) {
                obj = obj2;
                break;
            }
        }
        e eVar2 = (e) obj;
        if (eVar2 == null) {
            return;
        }
        E0(uh.a.O(eVar.c()), true);
        int iD = eVar2.d();
        int iE = eVar2.e();
        if (!z2) {
            iE++;
        }
        y(0.0f, iD, iE, 0.0f);
        z();
    }

    public final boolean c0(int i6, p pVar) {
        Object next;
        Iterator it = N().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((e) next).c().getId() == i6));
        e eVar = (e) next;
        LogTagBuildersKt.info(this, "notifyFolderItemsChanged id: " + i6 + " target: " + eVar);
        if (eVar == null) {
            return false;
        }
        this.f6655h0.o(eVar, pVar);
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:104:0x01c0  */
    /* JADX WARN: Code duplicated, block: B:108:0x01e9  */
    /* JADX WARN: Code duplicated, block: B:110:0x0201 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:111:0x0202  */
    /* JADX WARN: Code duplicated, block: B:116:0x0216  */
    /* JADX WARN: Code duplicated, block: B:120:0x0229  */
    /* JADX WARN: Code duplicated, block: B:123:0x023c  */
    /* JADX WARN: Code duplicated, block: B:126:0x024f  */
    /* JADX WARN: Code duplicated, block: B:129:0x0257  */
    /* JADX WARN: Code duplicated, block: B:132:0x0266  */
    /* JADX WARN: Code duplicated, block: B:136:0x0212 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:52:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:107:0x01e7 -> B:113:0x0206). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:111:0x0202 -> B:112:0x0204). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:129:0x0257
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object e0(ha.r r11, com.honeyspace.ui.common.Outcome.Success r12, kotlin.coroutines.Continuation r13) {
        /*
            Method dump skipped, instruction units count: 626
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel.e0(ha.r, com.honeyspace.ui.common.Outcome$Success, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public final void f0() {
        ArrayList arrayList = this.J;
        arrayList.clear();
        arrayList.addAll(this.C);
        ArrayList arrayList2 = this.K;
        arrayList2.clear();
        arrayList2.addAll(this.E);
        this.f6653g1 = true;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public final Object g0(ha.c cVar, FolderItem folderItem, Continuation continuation) {
        u0 u0Var;
        ApplistViewModel applistViewModel;
        if (continuation instanceof u0) {
            u0Var = (u0) continuation;
            int i6 = u0Var.f17695j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                u0Var.f17695j = i6 - Integer.MIN_VALUE;
            } else {
                u0Var = new u0(this, continuation);
            }
        } else {
            u0Var = new u0(this, continuation);
        }
        u0 u0Var2 = u0Var;
        Object obj = u0Var2.f17693h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = u0Var2.f17695j;
        if (i10 == 0) {
            uh.a.l0(obj);
            this.C.remove(cVar);
            d0(this, uh.a.c(cVar), new ArrayList(), true, false, false, 112);
            l0(false, true);
            LogTagBuildersKt.info(this, "processAddFolderItemInFolder " + cVar.f12930e);
            MutableSharedFlow<FolderItem.AddItemToLastRank> addItemToLastRank = folderItem.getFolderEvent().getAddItemToLastRank();
            FolderItem.AddItemToLastRank addItemToLastRank2 = new FolderItem.AddItemToLastRank(cVar.f12930e, true, false, false, true, 12, null);
            u0Var2.f17692e = this;
            u0Var2.f17695j = 1;
            if (addItemToLastRank.emit(addItemToLastRank2, u0Var2) == coroutine_suspended) {
                return coroutine_suspended;
            }
            applistViewModel = this;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            applistViewModel = u0Var2.f17692e;
            uh.a.l0(obj);
        }
        applistViewModel.p0(false);
        return mm.n.f17980a;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.B;
    }

    /* JADX WARN: Code duplicated, block: B:35:0x00fe  */
    /* JADX WARN: Code duplicated, block: B:37:0x0114  */
    /* JADX WARN: Code duplicated, block: B:40:0x012c  */
    /* JADX WARN: Code duplicated, block: B:47:0x0176 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:48:0x0177  */
    /* JADX WARN: Code duplicated, block: B:51:0x01ba A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:52:0x01bb  */
    /* JADX WARN: Code duplicated, block: B:56:0x013b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:52:0x01bb -> B:53:0x01c4). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object h0(ha.d r22, com.honeyspace.sdk.source.entity.ComponentKey r23, com.honeyspace.sdk.source.entity.AddFolderItemEventData r24, kotlin.coroutines.Continuation r25) {
        /*
            Method dump skipped, instruction units count: 466
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel.h0(ha.d, com.honeyspace.sdk.source.entity.ComponentKey, com.honeyspace.sdk.source.entity.AddFolderItemEventData, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void i0(int i6) {
        if (i6 == 1) {
            if (!((Boolean) this.G.getValue()).booleanValue()) {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new a1(this, null), 3, null);
            } else {
                LogTagBuildersKt.info(this, "pending refresh - loading");
                this.V1 = new j(1, this);
            }
        }
    }

    public final void j(ArrayList arrayList, ArrayList arrayList2, int i6) {
        int i10;
        if (arrayList2.isEmpty()) {
            LogTagBuildersKt.info(this, "addAt() itemsToAdd is empty, pageRank: " + i6);
            return;
        }
        int i11 = this.f6660j0 * this.f6663k0;
        ArrayList arrayList3 = new ArrayList();
        Iterator it = arrayList2.iterator();
        while (true) {
            boolean z2 = true;
            i10 = 0;
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            e eVar = (e) next;
            if (!(arrayList instanceof Collection) || !arrayList.isEmpty()) {
                Iterator it2 = arrayList.iterator();
                while (it2.hasNext()) {
                    if (((e) it2.next()).c().getId() == eVar.c().getId()) {
                        z2 = false;
                        break;
                    }
                }
            }
            if (!z2) {
                LogTagBuildersKt.errorInfo(this, "already exists " + eVar.c().getId());
            }
            if (z2) {
                arrayList3.add(next);
            }
        }
        for (Object obj : m.R0(arrayList3, k.p(fa.d.f10837i, fa.d.f10838j))) {
            int i12 = i10 + 1;
            if (i10 < 0) {
                uh.a.k0();
                throw null;
            }
            e eVar2 = (e) obj;
            int i13 = (i10 / i11) + i6;
            int i14 = i10 % i11;
            if (eVar2.d() != i13 || eVar2.e() != i14) {
                eVar2.g(i13);
                eVar2.h(i14);
                if (!this.f6664k1) {
                    ((fa.q) this.f6654h).t(eVar2);
                }
            }
            arrayList.add(eVar2);
            i10 = i12;
        }
    }

    public final void j0() {
        PackageEventOperator packageEventOperator = this.f6656i;
        packageEventOperator.clearJobs();
        ArrayList arrayList = this.E;
        if (!arrayList.isEmpty()) {
            packageEventOperator.registerAppBadgeEvent(arrayList, ViewModelKt.getViewModelScope(this), this.B, 1);
        }
        PackageEventOperator.registerAppBadgeEvent$default(this.f6656i, this.C, ViewModelKt.getViewModelScope(this), this.B, 0, 8, null);
        packageEventOperator.registerAppTimerEvent(this.C, ViewModelKt.getViewModelScope(this));
    }

    public final void k(int i6, int i10) {
        int i11 = this.f6660j0 * this.f6663k0;
        int i12 = 0;
        for (Object obj : this.f6666l0) {
            int i13 = i12 + 1;
            if (i12 < 0) {
                uh.a.k0();
                throw null;
            }
            BaseItem baseItem = (BaseItem) obj;
            int i14 = i12 + i10;
            k.k(baseItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            ha.c cVar = new ha.c((AppItem) baseItem, (i14 / i11) + i6, i14 % i11);
            cVar.f12933j = true;
            this.C.add(cVar);
            ((fa.q) this.f6654h).t(cVar);
            i12 = i13;
        }
    }

    public final void k0(int i6, boolean z2) {
        e eVarD = D(i6);
        if (eVarD != null) {
            this.C.remove(eVarD);
            d0(this, uh.a.c(eVarD), new ArrayList(), z2, true, false, 112);
        }
    }

    /* JADX WARN: Code duplicated, block: B:46:0x0103  */
    /* JADX WARN: Code duplicated, block: B:49:0x0109  */
    /* JADX WARN: Code duplicated, block: B:66:0x0149  */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    public final Object l(AddFolderItemEventData addFolderItemEventData, Continuation continuation) {
        ma.e eVar;
        Iterator it;
        e eVar2;
        AddFolderItemEventData addFolderItemEventData2;
        Object objH0;
        boolean zEquals;
        boolean z2;
        ApplistViewModel applistViewModel = this;
        if (continuation instanceof ma.e) {
            eVar = (ma.e) continuation;
            int i6 = eVar.f17589m;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                eVar.f17589m = i6 - Integer.MIN_VALUE;
            } else {
                eVar = new ma.e(applistViewModel, continuation);
            }
        } else {
            eVar = new ma.e(applistViewModel, continuation);
        }
        Object obj = eVar.f17587k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = eVar.f17589m;
        mm.n nVar = mm.n.f17980a;
        if (i10 == 0) {
            uh.a.l0(obj);
            e eVarD = applistViewModel.D(addFolderItemEventData.getFolderId());
            if (eVarD == null) {
                return nVar;
            }
            if (!F()) {
                applistViewModel.f6655h0.m(L(applistViewModel.C));
            }
            it = addFolderItemEventData.getItems().iterator();
            eVar2 = eVarD;
            addFolderItemEventData2 = addFolderItemEventData;
        } else {
            if (i10 != 1) {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                return nVar;
            }
            Iterator it2 = eVar.f17586j;
            e eVar3 = eVar.f17585i;
            AddFolderItemEventData addFolderItemEventData3 = eVar.f17584h;
            ApplistViewModel applistViewModel2 = eVar.f17583e;
            uh.a.l0(obj);
            addFolderItemEventData2 = addFolderItemEventData3;
            eVar2 = eVar3;
            it = it2;
            applistViewModel = applistViewModel2;
        }
        while (true) {
            Object obj2 = null;
            if (!it.hasNext()) {
                if (!applistViewModel.F()) {
                    applistViewModel.D0(true);
                }
                IconItem iconItemC = eVar2.c();
                k.k(iconItemC, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                MutableSharedFlow<mm.n> notifyItemChanged = ((FolderItem) iconItemC).getFolderEvent().getNotifyItemChanged();
                eVar.f17583e = null;
                eVar.f17584h = null;
                eVar.f17585i = null;
                eVar.f17586j = null;
                eVar.f17589m = 2;
                return notifyItemChanged.emit(nVar, eVar) == coroutine_suspended ? coroutine_suspended : nVar;
            }
            ComponentKey componentKey = (ComponentKey) it.next();
            for (Object obj3 : applistViewModel.C) {
                e eVar4 = (e) obj3;
                k.l(eVar4, ParserConstants.TAG_ITEM);
                if (!(eVar4 instanceof ha.c)) {
                    if (!(eVar4 instanceof ha.d)) {
                        throw new androidx.fragment.app.y();
                    }
                    int id2 = addFolderItemEventData2.getFolderItem().getId();
                    FolderItem folderItem = ((ha.d) eVar4).f12936e;
                    if (id2 == folderItem.getId()) {
                        zEquals = false;
                        break;
                        break;
                    }
                    Map<IconItem, Integer> children = folderItem.getChildren();
                    if (children.isEmpty()) {
                        zEquals = false;
                        break;
                    }
                    Iterator<Map.Entry<IconItem, Integer>> it3 = children.entrySet().iterator();
                    while (true) {
                        if (!it3.hasNext()) {
                            zEquals = false;
                            break;
                            break;
                        }
                        Map.Entry<IconItem, Integer> next = it3.next();
                        if (next.getKey() instanceof AppItem) {
                            IconItem key = next.getKey();
                            k.k(key, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                            if (((AppItem) key).getComponent().equals(componentKey)) {
                                z2 = true;
                            } else {
                                z2 = false;
                            }
                        } else {
                            z2 = false;
                        }
                        if (z2) {
                            zEquals = true;
                            break;
                        }
                    }
                } else {
                    zEquals = ((ha.c) eVar4).f12930e.getComponent().equals(componentKey);
                }
                if (zEquals) {
                    obj2 = obj3;
                    break;
                }
            }
            e eVar5 = (e) obj2;
            if (eVar5 != null) {
                eVar.f17583e = applistViewModel;
                eVar.f17584h = addFolderItemEventData2;
                eVar.f17585i = eVar2;
                eVar.f17586j = it;
                eVar.f17589m = 1;
                if (eVar5 instanceof ha.c) {
                    objH0 = applistViewModel.g0((ha.c) eVar5, addFolderItemEventData2.getFolderItem(), eVar);
                    if (objH0 != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        objH0 = nVar;
                    }
                } else {
                    if (!(eVar5 instanceof ha.d)) {
                        throw new androidx.fragment.app.y();
                    }
                    objH0 = applistViewModel.h0((ha.d) eVar5, componentKey, addFolderItemEventData2, eVar);
                    if (objH0 != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        objH0 = nVar;
                    }
                }
                if (objH0 == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        }
    }

    public final void l0(boolean z2, boolean z3) {
        ArrayList arrayList = new ArrayList();
        K0();
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Object obj : this.C) {
            Integer numValueOf = Integer.valueOf(((e) obj).d());
            Object arrayList2 = linkedHashMap.get(numValueOf);
            if (arrayList2 == null) {
                arrayList2 = new ArrayList();
                linkedHashMap.put(numValueOf, arrayList2);
            }
            ((List) arrayList2).add(obj);
        }
        Iterator it = linkedHashMap.entrySet().iterator();
        while (it.hasNext()) {
            int i6 = 0;
            for (e eVar : m.R0((List) ((Map.Entry) it.next()).getValue(), new i(18))) {
                if (eVar.e() != i6) {
                    eVar.h(i6);
                    arrayList.add(eVar.a());
                    ((fa.q) this.f6654h).t(eVar);
                }
                i6++;
            }
        }
        this.f6687s0.clear();
        if (z3) {
            this.f6655h0.j(new ArrayList(), arrayList, true, z2, false, true, null, g1.r.f11525k);
        }
    }

    public final void m(ArrayList arrayList, e eVar) {
        Object next;
        Iterator it = arrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((e) next).c().getId() == eVar.c().getId()));
        if (((e) next) != null) {
            return;
        }
        if (eVar.d() == -1 || eVar.e() == -1 || eVar.e() == Integer.MAX_VALUE || Y(eVar.d(), arrayList)) {
            boolean zIsEmpty = arrayList.isEmpty();
            ia.a aVar = this.f6654h;
            if (zIsEmpty) {
                eVar.g(0);
                eVar.h(0);
                if (!this.f6664k1) {
                    ((fa.q) aVar).t(eVar);
                }
            } else {
                Iterator it2 = arrayList.iterator();
                if (!it2.hasNext()) {
                    throw new NoSuchElementException();
                }
                int iD = ((e) it2.next()).d();
                while (it2.hasNext()) {
                    int iD2 = ((e) it2.next()).d();
                    if (iD < iD2) {
                        iD = iD2;
                    }
                }
                if (Y(iD, arrayList)) {
                    eVar.g(iD + 1);
                    eVar.h(0);
                    if (!this.f6664k1) {
                        ((fa.q) aVar).t(eVar);
                    }
                } else {
                    eVar.g(iD);
                    ArrayList arrayList2 = new ArrayList();
                    for (Object obj : arrayList) {
                        if (((e) obj).d() == iD) {
                            arrayList2.add(obj);
                        }
                    }
                    Iterator it3 = arrayList2.iterator();
                    if (!it3.hasNext()) {
                        throw new NoSuchElementException();
                    }
                    int iE = ((e) it3.next()).e();
                    while (it3.hasNext()) {
                        int iE2 = ((e) it3.next()).e();
                        if (iE < iE2) {
                            iE = iE2;
                        }
                    }
                    eVar.h(iE + 1);
                    if (!this.f6664k1) {
                        ((fa.q) aVar).t(eVar);
                    }
                }
            }
        }
        arrayList.add(eVar);
    }

    /* JADX WARN: Code duplicated, block: B:30:0x006d  */
    /* JADX WARN: Code duplicated, block: B:45:0x00a8  */
    public final void n(int i6, boolean z2) {
        boolean z3;
        boolean z9;
        int i10 = this.f6702y;
        int i11 = i10 == -1 ? this.T0 ? this.L : this.M : i6;
        int i12 = i10 == -1 ? this.T0 ? this.M : this.L : i6;
        StringBuilder sbS = android.support.v4.media.e.s("page complete rank:", i6, " add at pageToAddOtherUserItems:", i11, ", pageToAddItems:");
        sbS.append(i12);
        LogTagBuildersKt.info(this, sbS.toString());
        ArrayList arrayList = this.H;
        ObservableArrayList observableArrayList = this.C;
        if (!z2) {
            ArrayList arrayList2 = new ArrayList();
            for (Object obj : arrayList) {
                if (((e) obj).d() == i6) {
                    arrayList2.add(obj);
                }
            }
            j(observableArrayList, arrayList2, i12);
            return;
        }
        ArrayList arrayList3 = this.E;
        ArrayList arrayList4 = new ArrayList();
        for (Object obj2 : arrayList) {
            e eVar = (e) obj2;
            if (eVar.d() == i6) {
                boolean z10 = this.T0;
                boolean zX = X(eVar.c());
                if (!z10) {
                    zX = !zX;
                }
                if (zX) {
                    z9 = true;
                } else {
                    z9 = false;
                }
            } else {
                z9 = false;
            }
            if (z9) {
                arrayList4.add(obj2);
            }
        }
        j(arrayList3, arrayList4, i11);
        ArrayList arrayList5 = new ArrayList();
        for (Object obj3 : arrayList) {
            e eVar2 = (e) obj3;
            if (eVar2.d() == i6) {
                boolean z11 = this.T0;
                boolean zX2 = X(eVar2.c());
                if (z11) {
                    zX2 = !zX2;
                }
                if (zX2) {
                    z3 = true;
                } else {
                    z3 = false;
                }
            } else {
                z3 = false;
            }
            if (z3) {
                arrayList5.add(obj3);
            }
        }
        j(observableArrayList, arrayList5, i12);
    }

    public final void n0() {
        ObservableArrayList observableArrayList = this.C;
        if (observableArrayList.isEmpty()) {
            return;
        }
        o0(observableArrayList);
        ((fa.q) this.f6654h).f();
    }

    public final void o(e eVar, boolean z2) {
        m(((!X(eVar.c()) || this.T0) && (X(eVar.c()) || !this.T0)) ? this.E : this.C, eVar);
        if (z2 && B()) {
            D0(true);
        }
    }

    public final void o0(ArrayList arrayList) {
        int i6;
        boolean z2;
        if (arrayList.isEmpty()) {
            return;
        }
        Iterator it = arrayList.iterator();
        if (!it.hasNext()) {
            throw new NoSuchElementException();
        }
        int iD = ((e) it.next()).d();
        while (it.hasNext()) {
            int iD2 = ((e) it.next()).d();
            if (iD < iD2) {
                iD = iD2;
            }
        }
        ArrayList arrayList2 = new ArrayList();
        b it2 = new an.c(0, iD).iterator();
        int i10 = 0;
        while (true) {
            i6 = 1;
            if (!it2.f538i) {
                break;
            }
            int iA = it2.a();
            if (arrayList.isEmpty()) {
                z2 = true;
                break;
            }
            Iterator it3 = arrayList.iterator();
            while (true) {
                if (it3.hasNext()) {
                    if (((e) it3.next()).d() == iA) {
                        z2 = false;
                        break;
                    }
                } else {
                    z2 = true;
                    break;
                }
            }
            if (!z2) {
                if (iA != i10) {
                    ArrayList<e> arrayList3 = new ArrayList();
                    for (Object obj : arrayList) {
                        if (((e) obj).d() == iA) {
                            arrayList3.add(obj);
                        }
                    }
                    for (e eVar : arrayList3) {
                        eVar.g(i10);
                        arrayList2.add(eVar);
                    }
                }
                i10++;
            }
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Object obj2 : arrayList) {
            Integer numValueOf = Integer.valueOf(((e) obj2).d());
            Object arrayList4 = linkedHashMap.get(numValueOf);
            if (arrayList4 == null) {
                arrayList4 = new ArrayList();
                linkedHashMap.put(numValueOf, arrayList4);
            }
            ((List) arrayList4).add(obj2);
        }
        linkedHashMap.forEach(new f(new n8.b(i6, arrayList2), 2));
        Iterator it4 = arrayList2.iterator();
        while (it4.hasNext()) {
            ((fa.q) this.f6654h).t((e) it4.next());
        }
    }

    @Override // androidx.lifecycle.ViewModel
    public final void onCleared() {
        m0 m0Var = this.O1;
        if (m0Var != null) {
            LogTagBuildersKt.info(m0Var, "onCleared");
        }
        this.O1 = null;
    }

    public final Object p(String str, ha.c cVar, Continuation continuation) {
        HoneySpaceInfo honeySpaceInfo = this.f6686s;
        boolean zIsHomeOnlySpace = honeySpaceInfo.isHomeOnlySpace();
        mm.n nVar = mm.n.f17980a;
        if (!zIsHomeOnlySpace && !honeySpaceInfo.isEasySpace()) {
            Object objAddItem = this.f6674o.addItem(str, cVar.f12930e, new s9.d0(this, str, 1, cVar), continuation);
            if (objAddItem == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                return objAddItem;
            }
        }
        return nVar;
    }

    public final void p0(boolean z2) {
        boolean z3;
        if (z2) {
            o0(this.E);
        }
        boolean zB = B();
        ObservableArrayList observableArrayList = this.C;
        boolean z9 = false;
        if (!zB && (!observableArrayList.isEmpty())) {
            Iterator<T> it = observableArrayList.iterator();
            if (!it.hasNext()) {
                throw new NoSuchElementException();
            }
            int iD = ((e) it.next()).d();
            while (it.hasNext()) {
                int iD2 = ((e) it.next()).d();
                if (iD < iD2) {
                    iD = iD2;
                }
            }
            Iterable iterableX0 = k9.c.X0(0, iD);
            if (!(iterableX0 instanceof Collection) || !((Collection) iterableX0).isEmpty()) {
                b it2 = iterableX0.iterator();
                while (it2.f538i) {
                    int iA = it2.a();
                    if (!observableArrayList.isEmpty()) {
                        Iterator<T> it3 = observableArrayList.iterator();
                        while (true) {
                            if (!it3.hasNext()) {
                                z3 = true;
                                break;
                                break;
                            } else {
                                if (((e) it3.next()).d() == iA) {
                                    z3 = false;
                                    break;
                                }
                            }
                        }
                    } else {
                        z3 = true;
                        break;
                    }
                    if (z3) {
                        z9 = true;
                        break;
                    }
                }
            }
        }
        n0();
        if (z9) {
            this.f6655h0.m(L(observableArrayList));
        }
        this.f6655h0.e();
    }

    public final void q0(int i6, IconItem iconItem) {
        mm.n nVar;
        Object next;
        Object next2;
        ObservableArrayList observableArrayList = this.C;
        Iterator<T> it = observableArrayList.iterator();
        do {
            nVar = null;
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((e) next).c().getId() == i6));
        e eVar = (e) next;
        if (eVar == null) {
            LogTagBuildersKt.warn(this, "removeFolder target folder is not exist - " + i6);
            return;
        }
        int iD = eVar.d();
        int iE = eVar.e();
        if (B()) {
            Iterator it2 = N().iterator();
            do {
                if (!it2.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it2.next();
            } while (!(((e) next2).c().getId() == i6));
            e eVar2 = (e) next2;
            if (eVar2 != null) {
                iD = eVar2.d();
                iE = eVar2.e();
            }
        }
        k0(i6, true);
        if (iconItem != null) {
            if (!(iconItem instanceof AppItem)) {
                LogTagBuildersKt.warn(this, "removeFolder why this is not app? " + iconItem);
                return;
            }
            AppItem appItem = (AppItem) iconItem;
            ha.c cVar = new ha.c(appItem, iD, iE);
            if (this.f6680q.getHiddenItems().contains(cVar.f12930e.getComponent())) {
                l0(true, !B());
            } else {
                observableArrayList.add(cVar);
                cVar.f12931h = eVar.d();
                cVar.f12932i = eVar.e();
                ((fa.q) this.f6654h).t(cVar);
                LogTagBuildersKt.info(this, "removeFolder updated into apps - " + iconItem.getId() + ", " + appItem.getComponent());
            }
            nVar = mm.n.f17980a;
        }
        if (nVar == null) {
            l0(true, !B());
        }
        IconItem iconItemC = eVar.c();
        k.k(iconItemC, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
        this.f6674o.writeRemoveFolderIdToPostPositionPref((FolderItem) iconItemC);
        if (B()) {
            D0(true);
        }
        LogTagBuildersKt.info(this, "request remove folder - " + i6 + " remainItem: " + iconItem);
    }

    public final void r(int i6, int i10) {
        Object next;
        Object next2;
        ObservableArrayList observableArrayList = this.C;
        Iterator<T> it = observableArrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((e) next).c().getId() == i6));
        e eVar = (e) next;
        if (eVar instanceof ha.c) {
            Iterator<T> it2 = observableArrayList.iterator();
            do {
                if (!it2.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it2.next();
            } while (!(((e) next2).c().getId() == i10));
            e eVar2 = (e) next2;
            if (eVar2 instanceof ha.d) {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new ma.i(this, eVar, eVar2, null), 3, null);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void s() {
        boolean z2 = this.C0;
        MutableStateFlow mutableStateFlow = this.G;
        if (z2 || ((Boolean) mutableStateFlow.getValue()).booleanValue()) {
            LogTagBuildersKt.info(this, "cancelChangingGrid " + this.C0 + " " + mutableStateFlow.getValue());
            this.D0 = new j(0, this);
            return;
        }
        int i6 = this.f6660j0;
        int i10 = this.f6706z0;
        ArrayList arrayList = this.f6703y0;
        if (i6 == i10 && this.f6663k0 == this.A0) {
            LogTagBuildersKt.info(this, "cancelChangingGrid, no difference");
            if (arrayList.size() == 0) {
                i0(1);
            } else {
                arrayList.clear();
            }
            this.B0 = false;
            return;
        }
        this.f6660j0 = i10;
        int i11 = this.A0;
        this.f6663k0 = i11;
        q qVar = this.A;
        if (qVar != null) {
            qVar.f12993l.set(i10, i11);
            qVar.d();
            qVar.f12999r.applyHomeUpSetting(this.f6659j.getHomeUp().getIconView().getValue(), false);
        }
        ObservableArrayList observableArrayList = this.C;
        LogTagBuildersKt.info(this, "cancelChangingGrid, clear items " + observableArrayList.size() + " " + arrayList.size());
        observableArrayList.clear();
        if (arrayList.size() == 0) {
            i0(1);
        } else {
            observableArrayList.addAll(arrayList);
            arrayList.clear();
        }
        if (B()) {
            D0(true);
        }
        this.B0 = false;
    }

    public final void t() {
        Object next;
        ArrayList arrayList = new ArrayList();
        ArrayList<l> arrayList2 = this.f6687s0;
        for (l lVar : arrayList2) {
            Iterator<T> it = this.C.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((e) next).c().getId() == lVar.f12950a));
            e eVar = (e) next;
            if (eVar != null) {
                arrayList.add(new l(eVar.c().getId(), eVar.d(), eVar.e(), false));
            }
        }
        arrayList2.clear();
        this.f6655h0.m(arrayList);
    }

    public final void u() {
        ArrayList arrayList = new ArrayList();
        ObservableArrayList observableArrayList = this.C;
        arrayList.addAll(observableArrayList);
        observableArrayList.clear();
        LogTagBuildersKt.info(this, "changeWorkTabMode, clear items");
        ArrayList arrayList2 = this.E;
        observableArrayList.addAll(arrayList2);
        if (B()) {
            D0(true);
        }
        arrayList2.clear();
        arrayList2.addAll(arrayList);
        boolean z2 = !this.T0;
        this.T0 = z2;
        this.W0.setValue(Boolean.valueOf(z2));
        if (this.T0) {
            return;
        }
        z zVar = this.f6641a1;
        if (zVar != null) {
            zVar.mo181invoke();
        }
        this.f6641a1 = null;
    }

    public final void u0() {
        if (this.L0) {
            L0(true);
        }
        A0(false);
        this.f6688s1 = false;
        ObservableArrayList observableArrayList = this.C;
        observableArrayList.clear();
        LogTagBuildersKt.info(this, "resetSearchResult, clear items");
        if (!this.f6653g1) {
            LogTagBuildersKt.info(this, "resetSearchResult reload _items");
            this.f6682q1 = false;
            int i6 = this.f6705z;
            r rVar = this.f6699x;
            if (rVar == r.ONLY_DEFAULT) {
                rVar = r.ALL_BY_PAGE;
            }
            Z(i6, rVar, false, false);
            return;
        }
        LogTagBuildersKt.info(this, "resetSearchResult load overlayAppsItems");
        boolean z2 = this.T0;
        ArrayList<e> arrayList = this.J;
        if (z2) {
            for (e eVar : this.K) {
                eVar.c().getContrastWord().setValue("");
                observableArrayList.add(eVar);
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                ((e) it.next()).c().getContrastWord().setValue("");
            }
        } else {
            for (e eVar2 : arrayList) {
                eVar2.c().getContrastWord().setValue("");
                observableArrayList.add(eVar2);
            }
            Iterator it2 = this.E.iterator();
            while (it2.hasNext()) {
                ((e) it2.next()).c().getContrastWord().setValue("");
            }
        }
        if (B()) {
            D0(true);
        }
        this.F.setValue(Boolean.FALSE);
    }

    public final void v() {
        int i6 = this.f6660j0 * this.f6663k0;
        ArrayList arrayList = this.f6687s0;
        arrayList.clear();
        int i10 = 0;
        for (Object obj : m.R0(this.C, k.p(fa.d.f10841m, fa.d.f10842n))) {
            int i11 = i10 + 1;
            if (i10 < 0) {
                uh.a.k0();
                throw null;
            }
            e eVar = (e) obj;
            int i12 = i10 % i6;
            int i13 = i10 / i6;
            if (eVar.e() != i12 || eVar.d() != i13) {
                arrayList.add(new l(eVar.c().getId(), i13, i12, false));
            }
            i10 = i11;
        }
        this.f6655h0.m(arrayList);
        this.f6655h0.p();
    }

    public final void v0() {
        this.f6656i.runPendingPackageOperation(this.B, ViewModelKt.getViewModelScope(this), new b1(this));
    }

    public final void w0() {
        if (this.C0) {
            this.D0 = new j(2, this);
            return;
        }
        LogTagBuildersKt.info(this, "saveChangedGrid");
        this.f6703y0.clear();
        Iterator<T> it = this.C.iterator();
        while (it.hasNext()) {
            ((fa.q) this.f6654h).t((e) it.next());
        }
        this.B0 = false;
        HomeUpDataSource homeUp = this.f6659j.getHomeUp();
        if (homeUp.getEnabled().getValue().getEnabled()) {
            homeUp.updateGridData(new HomeUpDataSource.ApplistGrid(new Point(this.f6660j0, this.f6663k0)));
        }
    }

    public final void x(List list) {
        k.m(list, FieldName.ITEMS);
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new ma.o(this, list, null), 3, null);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x003c  */
    public final void x0(q qVar) {
        Insets insets;
        Integer numValueOf;
        ha.n nVar;
        this.A = qVar;
        this.f6652g0 = new MutableLiveData(qVar);
        MutableLiveData mutableLiveData = this.f6647d1;
        if (V()) {
            ha.n nVar2 = qVar.f12997p;
            if (nVar2 != null) {
                numValueOf = Integer.valueOf(nVar2.G());
            } else {
                numValueOf = null;
            }
        } else if (this.f6664k1) {
            numValueOf = 0;
        } else {
            WindowBounds windowBoundsC = qVar.c();
            if (windowBoundsC == null || (insets = windowBoundsC.getInsets()) == null) {
                numValueOf = null;
            } else {
                numValueOf = Integer.valueOf(insets.bottom);
            }
        }
        mutableLiveData.setValue(numValueOf);
        boolean zBooleanValue = ((Boolean) this.M0.getValue()).booleanValue();
        MutableLiveData mutableLiveData2 = this.f6643b1;
        if (zBooleanValue) {
            mutableLiveData2.setValue(Integer.valueOf(O(false)));
        }
        if (((Boolean) this.J0.getValue()).booleanValue()) {
            mutableLiveData2.setValue(Integer.valueOf(O(false)));
        }
        q qVar2 = (q) J().getValue();
        if (qVar2 == null || (nVar = qVar2.f12997p) == null) {
            return;
        }
        boolean zD = k.d(this.f6695v0, AppScreen.Grid.INSTANCE);
        MutableLiveData mutableLiveData3 = this.J1;
        MutableLiveData mutableLiveData4 = this.f6640a0;
        MutableLiveData mutableLiveData5 = this.G1;
        MutableLiveData mutableLiveData6 = this.D1;
        MutableLiveData mutableLiveData7 = this.A1;
        MutableLiveData mutableLiveData8 = this.f6701x1;
        MutableLiveData mutableLiveData9 = this.f6696v1;
        if (zD) {
            mutableLiveData9.setValue(Integer.valueOf(nVar.c()));
            mutableLiveData8.setValue(Integer.valueOf(nVar.o()));
            mutableLiveData7.setValue(Integer.valueOf(nVar.o()));
            mutableLiveData6.setValue(0);
            mutableLiveData5.setValue(Integer.valueOf(nVar.p()));
            mutableLiveData4.setValue(Float.valueOf(nVar.t()));
            mutableLiveData3.setValue(Integer.valueOf(((Number) nVar.f12974s.getValue()).intValue()));
            return;
        }
        mutableLiveData9.setValue(Integer.valueOf(nVar.c()));
        mutableLiveData8.setValue(Integer.valueOf(nVar.d()));
        mutableLiveData7.setValue(Integer.valueOf(nVar.b()));
        mutableLiveData6.setValue(0);
        mutableLiveData5.setValue(Integer.valueOf(nVar.h()));
        mutableLiveData4.setValue(Float.valueOf(nVar.a()));
        mutableLiveData3.setValue(Integer.valueOf(nVar.C()));
    }

    public final void y(float f10, int i6, int i10, float f11) {
        boolean z2;
        Object next;
        Object next2;
        this.f6672n0 = f10;
        this.f6675o0 = f11;
        boolean zF = F();
        ArrayList<BaseItem> arrayList = this.f6666l0;
        ObservableArrayList observableArrayList = this.C;
        if (!zF) {
            if (!this.f6669m0) {
                Iterator<T> it = observableArrayList.iterator();
                if (!it.hasNext()) {
                    throw new NoSuchElementException();
                }
                int iD = ((e) it.next()).d();
                while (it.hasNext()) {
                    int iD2 = ((e) it.next()).d();
                    if (iD < iD2) {
                        iD = iD2;
                    }
                }
                if (Y(iD, observableArrayList)) {
                    iD++;
                }
                ArrayList arrayList2 = new ArrayList();
                for (Object obj : observableArrayList) {
                    if (((e) obj).d() == iD) {
                        arrayList2.add(obj);
                    }
                }
                k(iD, arrayList2.size());
            }
            arrayList.clear();
            return;
        }
        t0(this, i10, i6, arrayList.size(), 8);
        HoneyState honeyState = this.f6697w0;
        if (!k.d(honeyState, AppScreen.OpenFolder.INSTANCE)) {
            if (k.d(honeyState, AppScreen.Select.INSTANCE)) {
                SALogging.insertEventLog$default(M(), this.f6648e, SALogging.Constants.Screen.APPS_SELECT_MODE, SALogging.Constants.Event.MULTISELECT_MOVE_ITEM, 0L, null, null, 56, null);
            } else {
                ArrayList arrayList3 = new ArrayList();
                for (BaseItem baseItem : arrayList) {
                    Iterator<T> it2 = observableArrayList.iterator();
                    do {
                        if (!it2.hasNext()) {
                            next2 = null;
                            break;
                        }
                        next2 = it2.next();
                    } while (!(((e) next2).c().getId() == baseItem.getId()));
                    e eVar = (e) next2;
                    if (eVar != null) {
                        arrayList3.add(eVar);
                    }
                }
                boolean z3 = false;
                int i11 = 0;
                int iD3 = 0;
                for (Object obj2 : arrayList3) {
                    int i12 = i11 + 1;
                    if (i11 < 0) {
                        uh.a.k0();
                        throw null;
                    }
                    e eVar2 = (e) obj2;
                    boolean zIsFolderItem = eVar2.isFolderItem();
                    iD3 = eVar2.d();
                    z3 = zIsFolderItem;
                    i11 = i12;
                }
                SALogging.insertEventLog$default(M(), this.f6648e, SALogging.Constants.Screen.APPS_SELECTED, z3 ? SALogging.Constants.Event.MOVE_FOLDER : SALogging.Constants.Event.MOVE_APP, 0L, i6 == iD3 ? "2" : "1", null, 40, null);
            }
        }
        boolean z9 = this.f6669m0;
        ArrayList arrayList4 = this.f6687s0;
        if (z9) {
            int i13 = this.f6660j0 * this.f6663k0;
            ArrayList arrayList5 = new ArrayList(n.u0(arrayList, 10));
            for (BaseItem baseItem2 : arrayList) {
                Iterator<T> it3 = observableArrayList.iterator();
                do {
                    if (!it3.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it3.next();
                } while (!(((e) next).c().getId() == baseItem2.getId()));
                arrayList5.add((e) next);
            }
            int i14 = 0;
            for (Object obj3 : m.G0(arrayList5)) {
                int i15 = i14 + 1;
                if (i14 < 0) {
                    uh.a.k0();
                    throw null;
                }
                e eVar3 = (e) obj3;
                int i16 = i14 + i10;
                eVar3.h(i16 % i13);
                eVar3.g((i16 / i13) + i6);
                arrayList4.add(new l(eVar3.c().getId(), eVar3.d(), eVar3.e(), true));
                this.f6681q0.add(eVar3);
                ((fa.q) this.f6654h).t(eVar3);
                i14 = i15;
            }
            if (!arrayList4.isEmpty()) {
                Iterator it4 = arrayList4.iterator();
                if (!it4.hasNext()) {
                    throw new NoSuchElementException();
                }
                int i17 = ((l) it4.next()).f12951b;
                while (it4.hasNext()) {
                    int i18 = ((l) it4.next()).f12951b;
                    if (i17 < i18) {
                        i17 = i18;
                    }
                }
                b it5 = new an.c(0, i17).iterator();
                int i19 = 0;
                while (it5.f538i) {
                    int iA = it5.a();
                    if (arrayList4.isEmpty()) {
                        z2 = true;
                        break;
                    }
                    Iterator it6 = arrayList4.iterator();
                    while (true) {
                        if (it6.hasNext()) {
                            if (((l) it6.next()).f12951b == iA) {
                                z2 = false;
                                break;
                            }
                        } else {
                            z2 = true;
                            break;
                        }
                    }
                    if (!z2) {
                        if (iA != i19) {
                            ArrayList arrayList6 = new ArrayList();
                            for (Object obj4 : arrayList4) {
                                if (((l) obj4).f12951b == iA) {
                                    arrayList6.add(obj4);
                                }
                            }
                            Iterator it7 = arrayList6.iterator();
                            while (it7.hasNext()) {
                                ((l) it7.next()).f12951b = i19;
                            }
                        }
                        i19++;
                    }
                }
            }
        } else {
            k(i6, i10);
        }
        K0();
        arrayList4.clear();
        arrayList.clear();
    }

    public final void y0() {
        LogTagBuildersKt.info(this, "showIndicatorAndHideWorkTab()");
        this.Q0.setValue(Boolean.TRUE);
        L0(false);
        this.f6643b1.setValue(Integer.valueOf(O(true)));
        this.S0 = true;
    }

    public final boolean z() {
        LogTagBuildersKt.info(this, "endDrag");
        this.f6681q0.clear();
        this.f6690t0.clear();
        this.h1 = false;
        ArrayList arrayList = this.f6666l0;
        boolean z2 = !arrayList.isEmpty();
        if (!z2) {
            n0();
            d0(this, o.f18313e, N(), false, true, true, 96);
        }
        arrayList.clear();
        v0();
        return z2;
    }

    public final void z0() {
        LogTagBuildersKt.info(this, "showMonetizeTab() currentState: " + this.f6695v0 + ", workTabHiddenBySwipe: " + this.S0);
        if (k.d(this.f6695v0, AppScreen.Grid.INSTANCE) || this.S0) {
            return;
        }
        Boolean bool = Boolean.TRUE;
        this.J0.setValue(bool);
        LiveData liveData = this.f6652g0;
        MutableLiveData mutableLiveData = this.f6643b1;
        if (liveData != null && k.d(this.Q0.getValue(), bool)) {
            mutableLiveData.setValue(Integer.valueOf(O(false)));
        }
        LogTagBuildersKt.info(this, "showMonetizeTab() _workTabButtonHeight: " + mutableLiveData.getValue());
    }
}
