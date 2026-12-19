package com.samsung.app.honeyspace.edge.appsedge.ui.folder.viewmodel;

import aj.d;
import aj.e;
import aj.g;
import aj.h;
import aj.n;
import android.content.ClipData;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.drawable.Drawable;
import android.view.View;
import androidx.databinding.ObservableArrayList;
import androidx.lifecycle.ViewModelKt;
import bj.b;
import bj.c;
import bj.f;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.ChangeDialer;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.common.model.FolderType;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.common.model.StkOperator;
import com.samsung.android.gtscell.data.FieldName;
import com.samsung.android.lib.episode.EternalContract;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import hb.i0;
import hb.x0;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import li.a;

/* JADX INFO: loaded from: classes2.dex */
public final class AppsEdgeFolderViewModel extends i0 {
    public final PackageEventOperator A0;
    public final GlobalSettingsDataSource B0;
    public final ShortcutDataSource C0;
    public final HoneyDataSource D0;
    public final BackgroundUtils E0;
    public final HoneySharedData F0;
    public final HoneySystemSource G0;
    public final a H0;
    public final HoneySharedData I0;
    public final CoroutineDispatcher J0;
    public final DeviceStatusSource K0;
    public final CoverSyncHelper L0;
    public final ClipDataHelper M0;
    public final HoneySpaceInfo N0;
    public final StkOperator O0;
    public final AppItemCreator P0;
    public final CombinedDexInfo Q0;
    public final CommonSettingsDataSource R0;
    public final HoneyActionController S0;
    public final HoneySystemController T0;
    public final CoroutineDispatcher U0;
    public final MutableStateFlow V0;
    public final StateFlow W0;
    public ni.a X0;
    public final x0 Y0;
    public final Drawable Z0;

    /* JADX INFO: renamed from: a1, reason: collision with root package name */
    public boolean f7752a1;

    /* JADX INFO: renamed from: b1, reason: collision with root package name */
    public final b f7753b1;

    /* JADX INFO: renamed from: c1, reason: collision with root package name */
    public final boolean f7754c1;

    /* JADX INFO: renamed from: d1, reason: collision with root package name */
    public boolean f7755d1;

    /* JADX INFO: renamed from: e1, reason: collision with root package name */
    public boolean f7756e1;

    /* JADX INFO: renamed from: f1, reason: collision with root package name */
    public boolean f7757f1;

    /* JADX INFO: renamed from: g1, reason: collision with root package name */
    public final FolderType f7758g1;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public final PreferenceDataSource f7759w0;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public final n f7760x0;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public final HoneyScreenManager f7761y0;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public final FolderStyle f7762z0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public AppsEdgeFolderViewModel(@ApplicationContext Context context, PreferenceDataSource preferenceDataSource, n nVar, HoneyScreenManager honeyScreenManager, FolderStyle folderStyle, PackageEventOperator<cb.n> packageEventOperator, GlobalSettingsDataSource globalSettingsDataSource, ShortcutDataSource shortcutDataSource, HoneyDataSource honeyDataSource, BackgroundUtils backgroundUtils, HoneySharedData honeySharedData, HoneySystemSource honeySystemSource, a aVar, HoneySharedData honeySharedData2, CoroutineDispatcher coroutineDispatcher, BroadcastDispatcher broadcastDispatcher, DeviceStatusSource deviceStatusSource, CoverSyncHelper coverSyncHelper, ClipDataHelper clipDataHelper, HoneySpaceInfo honeySpaceInfo, StkOperator stkOperator, AppItemCreator appItemCreator, CombinedDexInfo combinedDexInfo, CommonSettingsDataSource commonSettingsDataSource, HoneyActionController honeyActionController, HoneySystemController honeySystemController, CoroutineDispatcher coroutineDispatcher2, ChangeDialer changeDialer) {
        super(context);
        k.m(context, "context");
        k.m(preferenceDataSource, "preferenceSettings");
        k.m(nVar, "folderRepository");
        k.m(honeyScreenManager, "honeyScreenManager");
        k.m(folderStyle, "folderStyle");
        k.m(packageEventOperator, "packageEventOperator");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(shortcutDataSource, "shortcutDataSource");
        k.m(honeyDataSource, "honeyDataSource");
        k.m(backgroundUtils, "backgroundUtils");
        k.m(honeySharedData, "honeySharedData");
        k.m(honeySystemSource, "systemSource");
        k.m(aVar, "multiGuideViewController");
        k.m(honeySharedData2, "sharedData");
        k.m(coroutineDispatcher, "ioDispatcher");
        k.m(broadcastDispatcher, "broadcastDispatcher");
        k.m(deviceStatusSource, "deviceStatusSource");
        k.m(coverSyncHelper, "coverSyncHelper");
        k.m(clipDataHelper, "clipDataHelper");
        k.m(honeySpaceInfo, "spaceInfo");
        k.m(stkOperator, "stkOperator");
        k.m(appItemCreator, "appItemCreator");
        k.m(combinedDexInfo, "dexInfo");
        k.m(commonSettingsDataSource, "commonSettingsDataSource");
        k.m(honeyActionController, "honeyActionController");
        k.m(honeySystemController, "honeySystemController");
        k.m(coroutineDispatcher2, "defaultDispatcher");
        k.m(changeDialer, "changeDialer");
        this.f7759w0 = preferenceDataSource;
        this.f7760x0 = nVar;
        this.f7761y0 = honeyScreenManager;
        this.f7762z0 = folderStyle;
        this.A0 = packageEventOperator;
        this.B0 = globalSettingsDataSource;
        this.C0 = shortcutDataSource;
        this.D0 = honeyDataSource;
        this.E0 = backgroundUtils;
        this.F0 = honeySharedData;
        this.G0 = honeySystemSource;
        this.H0 = aVar;
        this.I0 = honeySharedData2;
        this.J0 = coroutineDispatcher;
        this.K0 = deviceStatusSource;
        this.L0 = coverSyncHelper;
        this.M0 = clipDataHelper;
        this.N0 = honeySpaceInfo;
        this.O0 = stkOperator;
        this.P0 = appItemCreator;
        this.Q0 = combinedDexInfo;
        this.R0 = commonSettingsDataSource;
        this.S0 = honeyActionController;
        this.T0 = honeySystemController;
        this.U0 = coroutineDispatcher2;
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(new c(false, true));
        this.V0 = MutableStateFlow;
        this.W0 = FlowKt.asStateFlow(MutableStateFlow);
        this.Y0 = new x0(context, nVar, honeyDataSource, shortcutDataSource);
        this.Z0 = context.getDrawable(R.drawable.apps_edge_folder_bg);
        this.f7753b1 = new b();
        this.f7754c1 = true;
        this.f7757f1 = true;
        int iOrdinal = y1().ordinal();
        this.f7758g1 = (iOrdinal == 0 || iOrdinal == 2 || iOrdinal == 3) ? FolderType.FullType.INSTANCE : FolderType.PopupType.INSTANCE;
        Configuration configuration = context.getResources().getConfiguration();
        k.l(configuration, "context.resources.configuration");
        B1(configuration);
        A0();
        FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke("com.samsung.android.launcher.CLOSE_EXTERNAL_VIEW", "android.intent.action.SCREEN_OFF", "android.intent.action.CLOSE_SYSTEM_DIALOGS"), new bj.a(this, null)), ViewModelKt.getViewModelScope(this));
    }

    @Override // hb.i0
    public final AppItemCreator A() {
        return this.P0;
    }

    public final void A1() {
        t();
        this.V0.setValue(new c(false, false));
    }

    @Override // hb.i0
    public final Drawable B() {
        return this.Z0;
    }

    @Override // hb.i0
    public final void B0() {
    }

    public final void B1(Configuration configuration) {
        k.m(configuration, FieldName.CONFIG);
        this.f7753b1.setCurrentDisplay(configuration.semDisplayDeviceType == 5 ? DeviceStatusSource.Companion.getDISPLAY_COVER() : DeviceStatusSource.Companion.getDISPLAY_MAIN());
    }

    @Override // hb.i0
    public final BackgroundUtils C() {
        return this.E0;
    }

    @Override // hb.i0
    public final ClipData I(BaseItem baseItem, View view) {
        k.m(baseItem, ParserConstants.TAG_ITEM);
        k.m(view, "view");
        boolean z2 = this.f7757f1;
        a aVar = this.H0;
        return (z2 && (baseItem instanceof AppItem)) ? aVar.a(((AppItem) baseItem).getComponent(), true) : aVar.a(null, false);
    }

    @Override // hb.i0
    public final ClipDataHelper J() {
        return this.M0;
    }

    @Override // hb.i0
    public final CommonSettingsDataSource K() {
        return this.R0;
    }

    @Override // hb.i0
    public final CoverSyncHelper M() {
        return this.L0;
    }

    @Override // hb.i0
    public final CoroutineDispatcher N() {
        return this.U0;
    }

    @Override // hb.i0
    public final DeviceStatusSource O() {
        return this.K0;
    }

    @Override // hb.i0
    public final boolean O0() {
        return this.P == 6;
    }

    @Override // hb.i0
    public final CombinedDexInfo P() {
        return this.Q0;
    }

    @Override // hb.i0
    public final boolean Q() {
        return this.f7756e1;
    }

    @Override // hb.i0
    public final db.a R() {
        return this.f7760x0;
    }

    @Override // hb.i0
    public final FolderStyle S() {
        return this.f7762z0;
    }

    @Override // hb.i0
    public final GlobalSettingsDataSource T() {
        return this.B0;
    }

    @Override // hb.i0
    public final HoneyActionController U() {
        return this.S0;
    }

    @Override // hb.i0
    public final void U0(int i6, boolean z2, boolean z3) {
        LogTagBuildersKt.info(this, "loadItems : id=" + i6);
        n nVar = this.f7760x0;
        nVar.getClass();
        FlowKt.launchIn(FlowKt.onEach(FlowKt.m227catch(FlowKt.flow(new d(nVar, i6, null)), new e(null)), new bj.e(this, i6, z2, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(FlowKt.m227catch(FlowKt.flow(new g(nVar, i6, null)), new h(null)), new f(this, i6, null)), ViewModelKt.getViewModelScope(this));
    }

    @Override // hb.i0
    public final HoneyDataSource V() {
        return this.D0;
    }

    @Override // hb.i0
    public final HoneyScreenManager W() {
        return this.f7761y0;
    }

    @Override // hb.i0
    public final HoneySharedData X() {
        return this.F0;
    }

    @Override // hb.i0
    public final HoneySystemController Y() {
        return this.T0;
    }

    @Override // hb.i0
    public final x0 Z() {
        return this.Y0;
    }

    @Override // hb.i0
    public final boolean b0() {
        return this.f7754c1;
    }

    @Override // hb.i0
    public final void d1(View view, IconItem iconItem) {
        k.m(iconItem, ParserConstants.TAG_ITEM);
        k.m(view, "view");
        if (!this.f7757f1 || (iconItem instanceof PairAppsItem)) {
            view.performHapticFeedback(0);
        }
    }

    /* JADX WARN: Type inference failed for: r10v3, types: [kotlin.jvm.internal.k, um.f] */
    @Override // hb.i0
    public final void e1(int i6, View view, IconItem iconItem) {
        ?? r10;
        List<PairAppsItem.PairAppChildren> children;
        Object next;
        k.m(view, "view");
        k.m(iconItem, "iconItem");
        if (!k.d(iconItem.getShowMinusButton().getValue(), Boolean.TRUE)) {
            if (this.K0.isCoverState(true)) {
                PairAppsItem pairAppsItem = iconItem instanceof PairAppsItem ? (PairAppsItem) iconItem : null;
                if ((pairAppsItem == null || (children = pairAppsItem.getChildren()) == null || children.size() != 3) ? false : true) {
                    LogTagBuildersKt.info(this, "triple apps is not supported in cover display");
                    return;
                }
            }
            this.V0.setValue(new c(false, false));
            ni.a aVar = this.X0;
            if (aVar == null || (r10 = ((hj.h) aVar).f13734a) == 0) {
                return;
            }
            if (iconItem instanceof AppItem) {
                r10.invoke(view, new AppsEdgeItem.App(iconItem, -1, false, false, null, 28, null), Boolean.FALSE);
                return;
            } else {
                if (iconItem instanceof PairAppsItem) {
                    r10.invoke(view, new AppsEdgeItem.Pair((PairAppsItem) iconItem, -1, false, null, 12, null), Boolean.FALSE);
                    return;
                }
                return;
            }
        }
        ObservableArrayList observableArrayList = this.f13071j;
        Iterator it = observableArrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((cb.n) next).d().getId() == iconItem.getId()));
        cb.n nVar = (cb.n) next;
        if (nVar != null) {
            observableArrayList.remove(nVar);
            this.f7760x0.c(nVar, "");
            LogTagBuildersKt.info(this, "removeItem: " + d0());
            i0.Z0(this, uh.a.O(nVar));
            if (nVar.d() instanceof AppItem) {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), this.J0, null, new bj.g(this, nVar, null), 2, null);
            }
        }
    }

    @Override // hb.i0
    public final boolean f0() {
        return false;
    }

    @Override // hb.i0
    public final void f1() {
        DragInfo dragInfo;
        List<DragItem> dragItems;
        if (this.f7755d1 || (dragInfo = this.X) == null || (dragItems = dragInfo.getDragItems()) == null) {
            return;
        }
        ArrayList arrayList = new ArrayList(cn.n.u0(dragItems, 10));
        Iterator<T> it = dragItems.iterator();
        while (it.hasNext()) {
            arrayList.add(((DragItem) it.next()).getItem());
        }
        BaseItem baseItem = (BaseItem) arrayList.get(0);
        gf.a aVar = new gf.a(12, this);
        if (!this.f7757f1 || (baseItem instanceof PairAppsItem)) {
            return;
        }
        aVar.mo181invoke();
    }

    @Override // hb.i0
    public final PackageEventOperator g0() {
        return this.A0;
    }

    /* JADX WARN: Type inference failed for: r0v3, types: [kotlin.jvm.internal.k, um.a] */
    @Override // hb.i0
    public final void g1(View view) {
        ni.a aVar;
        ?? r10;
        if (this.f7755d1 || (aVar = this.X0) == null || (r10 = ((hj.h) aVar).f13735b) == 0) {
            return;
        }
        r10.mo181invoke();
    }

    @Override // hb.i0, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return android.support.v4.media.e.r("AppsEdge", this.f7757f1 ? "Panel" : "Setting", ".FolderViewModel");
    }

    @Override // hb.i0
    public final PreferenceDataSource h0() {
        return this.f7759w0;
    }

    @Override // hb.i0
    public final HoneySpaceInfo k0() {
        return this.N0;
    }

    @Override // hb.i0
    public final StkOperator l0() {
        return this.O0;
    }

    @Override // hb.i0
    public final boolean m0() {
        return false;
    }

    @Override // hb.i0
    public final boolean p0() {
        return Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && (this.K0.isCoverState(true) || this.L0.isCoverSyncedDisplay(true));
    }

    @Override // hb.i0
    public final void p1(boolean z2) {
        this.f7756e1 = !this.f7755d1;
    }

    /* JADX WARN: Type inference failed for: r1v3, types: [kotlin.jvm.internal.k, um.c] */
    @Override // hb.i0
    public final void q(ArrayList arrayList, um.a aVar) {
        ?? r10;
        if (this.f7757f1 && (!arrayList.isEmpty()) && (arrayList.get(0) instanceof PairAppsItem)) {
            return;
        }
        this.X = null;
        if (aVar != null) {
            aVar.mo181invoke();
        }
        ni.a aVar2 = this.X0;
        if (aVar2 == null || (r10 = ((hj.h) aVar2).f13737d) == 0) {
            return;
        }
        r10.invoke(arrayList);
    }

    @Override // hb.i0
    public final boolean r0() {
        return false;
    }

    @Override // hb.i0
    public final void r1(ArrayList arrayList) {
        LogTagBuildersKt.info(this, "startDrag");
        super.r1(arrayList);
        this.f7752a1 = true;
    }

    @Override // hb.i0
    public final boolean s0() {
        return false;
    }

    @Override // hb.i0
    public final void t() {
        this.f7752a1 = false;
        super.t();
    }

    @Override // hb.i0
    public final String t0() {
        if (this.f7757f1) {
            return "disableImage=true;disableSticker=true;disableGifKeyboard=true;disableSetting=true";
        }
        return null;
    }

    @Override // hb.i0
    public final void v0(HoneyState honeyState, boolean z2) {
        this.V0.setValue(new c(true, true));
        this.f7752a1 = false;
    }

    @Override // hb.i0
    public final void x0() {
        t();
        this.V0.setValue(new c(false, true));
    }

    @Override // hb.i0
    public final void x1(Context context, cb.g gVar, FolderType folderType) {
        k.m(context, "context");
        k.m(gVar, EternalContract.EXTRA_DEVICE_TYPE);
        k.m(folderType, "folderType");
        super.x1(context, y1(), this.f7758g1);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // hb.i0
    public final Object y0(PackageOperation packageOperation, Continuation continuation) {
        bj.d dVar;
        if (continuation instanceof bj.d) {
            dVar = (bj.d) continuation;
            int i6 = dVar.f3864j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                dVar.f3864j = i6 - Integer.MIN_VALUE;
            } else {
                dVar = new bj.d(this, continuation);
            }
        } else {
            dVar = new bj.d(this, continuation);
        }
        Object obj = dVar.f3862h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = dVar.f3864j;
        if (i10 == 0) {
            uh.a.l0(obj);
            dVar.f3861e = this;
            dVar.f3864j = 1;
            if (i0.z0(this, packageOperation, dVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            this = dVar.f3861e;
            uh.a.l0(obj);
        }
        this.j();
        return mm.n.f17980a;
    }

    public final cb.g y1() {
        if (this.N0.isDexSpace()) {
            return cb.g.DEX;
        }
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel()) {
            return cb.g.TABLET;
        }
        if (companion.isFoldModel()) {
            return this.f7753b1.f3856a == DeviceStatusSource.Companion.getDISPLAY_MAIN() ? cb.g.FOLD_MAIN : cb.g.FOLD_COVER;
        }
        return cb.g.PHONE;
    }

    public final StateFlow z1() {
        return this.W0;
    }
}
