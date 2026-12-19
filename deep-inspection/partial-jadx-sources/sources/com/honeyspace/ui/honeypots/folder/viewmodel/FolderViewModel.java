package com.honeyspace.ui.honeypots.folder.viewmodel;

import ab.i;
import android.content.Context;
import android.view.View;
import androidx.appcompat.widget.b3;
import androidx.fragment.app.y;
import androidx.lifecycle.ViewModelKt;
import cb.n;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.ExternalMethodEventSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.ChangeDialer;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.common.model.StkOperator;
import com.honeyspace.ui.common.util.EditLockPopup;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import hb.i0;
import hb.n0;
import hb.p0;
import hb.r0;
import hb.s0;
import hb.t0;
import hb.u0;
import hb.v0;
import hb.w0;
import hb.x0;
import hb.y0;
import i4.e;
import java.util.ArrayList;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.j;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class FolderViewModel extends i0 {
    public final HoneyActionController A0;
    public final GlobalSettingsDataSource B0;
    public final ShortcutDataSource C0;
    public final HoneyDataSource D0;
    public final PackageEventOperator E0;
    public final BackgroundUtils F0;
    public final HoneySharedData G0;
    public final HoneySystemSource H0;
    public final DeviceStatusSource I0;
    public final CoverSyncHelper J0;
    public final ClipDataHelper K0;
    public final ExternalMethodEventSource L0;
    public final AppItemCreator M0;
    public final HoneySpaceInfo N0;
    public final StkOperator O0;
    public final ChangeDialer P0;
    public final CombinedDexInfo Q0;
    public final CommonSettingsDataSource R0;
    public final CoroutineDispatcher S0;
    public final HoneySystemController T0;
    public final CoroutineDispatcher U0;
    public final x0 V0;
    public final j W0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public final PreferenceDataSource f6843w0;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public final i f6844x0;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public final HoneyScreenManager f6845y0;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public final FolderStyle f6846z0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public FolderViewModel(@ApplicationContext Context context, PreferenceDataSource preferenceDataSource, i iVar, HoneyScreenManager honeyScreenManager, FolderStyle folderStyle, HoneyActionController honeyActionController, GlobalSettingsDataSource globalSettingsDataSource, ShortcutDataSource shortcutDataSource, HoneyDataSource honeyDataSource, PackageEventOperator<n> packageEventOperator, BackgroundUtils backgroundUtils, HoneySharedData honeySharedData, HoneySystemSource honeySystemSource, DeviceStatusSource deviceStatusSource, CoverSyncHelper coverSyncHelper, ClipDataHelper clipDataHelper, ExternalMethodEventSource externalMethodEventSource, AppItemCreator appItemCreator, HoneySpaceInfo honeySpaceInfo, StkOperator stkOperator, ChangeDialer changeDialer, CombinedDexInfo combinedDexInfo, CommonSettingsDataSource commonSettingsDataSource, CoroutineDispatcher coroutineDispatcher, HoneySystemController honeySystemController, CoroutineDispatcher coroutineDispatcher2) {
        Flow flowOnEach;
        Flow flowOnEach2;
        super(context);
        k.m(context, "context");
        k.m(preferenceDataSource, "preferenceSettings");
        k.m(iVar, "folderRepository");
        k.m(honeyScreenManager, "honeyScreenManager");
        k.m(folderStyle, "folderStyle");
        k.m(honeyActionController, "honeyActionController");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(shortcutDataSource, "shortcutDataSource");
        k.m(honeyDataSource, "honeyDataSource");
        k.m(packageEventOperator, "packageEventOperator");
        k.m(backgroundUtils, "backgroundUtils");
        k.m(honeySharedData, "honeySharedData");
        k.m(honeySystemSource, "systemSource");
        k.m(deviceStatusSource, "deviceStatusSource");
        k.m(coverSyncHelper, "coverSyncHelper");
        k.m(clipDataHelper, "clipDataHelper");
        k.m(externalMethodEventSource, "externalMethodEventSource");
        k.m(appItemCreator, "appItemCreator");
        k.m(honeySpaceInfo, "spaceInfo");
        k.m(stkOperator, "stkOperator");
        k.m(changeDialer, "changeDialer");
        k.m(combinedDexInfo, "dexInfo");
        k.m(commonSettingsDataSource, "commonSettingsDataSource");
        k.m(coroutineDispatcher, "mainDispatcher");
        k.m(honeySystemController, "honeySystemController");
        k.m(coroutineDispatcher2, "defaultDispatcher");
        this.f6843w0 = preferenceDataSource;
        this.f6844x0 = iVar;
        this.f6845y0 = honeyScreenManager;
        this.f6846z0 = folderStyle;
        this.A0 = honeyActionController;
        this.B0 = globalSettingsDataSource;
        this.C0 = shortcutDataSource;
        this.D0 = honeyDataSource;
        this.E0 = packageEventOperator;
        this.F0 = backgroundUtils;
        this.G0 = honeySharedData;
        this.H0 = honeySystemSource;
        this.I0 = deviceStatusSource;
        this.J0 = coverSyncHelper;
        this.K0 = clipDataHelper;
        this.L0 = externalMethodEventSource;
        this.M0 = appItemCreator;
        this.N0 = honeySpaceInfo;
        this.O0 = stkOperator;
        this.P0 = changeDialer;
        this.Q0 = combinedDexInfo;
        this.R0 = commonSettingsDataSource;
        this.S0 = coroutineDispatcher;
        this.T0 = honeySystemController;
        this.U0 = coroutineDispatcher2;
        this.V0 = new x0(context, iVar, honeyDataSource, shortcutDataSource);
        this.W0 = e.n(context, 16);
        A0();
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new t0(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new r0(this, null), 3, null);
        MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "UpdateOMCItems");
        if (event != null && (flowOnEach2 = FlowKt.onEach(event, new s0(this, null))) != null) {
            FlowKt.launchIn(flowOnEach2, ViewModelKt.getViewModelScope(this));
        }
        MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "ChangeDialer");
        if (event2 != null && (flowOnEach = FlowKt.onEach(event2, new n0(this, null))) != null) {
            FlowKt.launchIn(flowOnEach, ViewModelKt.getViewModelScope(this));
        }
        FlowKt.launchIn(FlowKt.onEach(externalMethodEventSource.getEvent(), new p0(this, null)), ViewModelKt.getViewModelScope(this));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object y1(FolderViewModel folderViewModel, AppItem appItem, Continuation continuation) {
        w0 w0Var;
        folderViewModel.getClass();
        if (continuation instanceof w0) {
            w0Var = (w0) continuation;
            int i6 = w0Var.f13174k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                w0Var.f13174k = i6 - Integer.MIN_VALUE;
            } else {
                w0Var = new w0(folderViewModel, continuation);
            }
        } else {
            w0Var = new w0(folderViewModel, continuation);
        }
        Object appIconAndLabel = w0Var.f13172i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = w0Var.f13174k;
        if (i10 == 0) {
            a.l0(appIconAndLabel);
            IconSource iconSource = folderViewModel.H0.getIconSource();
            ComponentKey component = appItem.getComponent();
            w0Var.f13170e = folderViewModel;
            w0Var.f13171h = appItem;
            w0Var.f13174k = 1;
            appIconAndLabel = iconSource.getAppIconAndLabel(component, w0Var);
            if (appIconAndLabel == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            appItem = w0Var.f13171h;
            folderViewModel = w0Var.f13170e;
            a.l0(appIconAndLabel);
        }
        IconAndLabel iconAndLabel = (IconAndLabel) appIconAndLabel;
        if (iconAndLabel != null) {
            appItem.updateIconAndLabel(folderViewModel.f13064e, iconAndLabel);
        }
        return mm.n.f17980a;
    }

    @Override // hb.i0
    public final AppItemCreator A() {
        return this.M0;
    }

    @Override // hb.i0
    public final BackgroundUtils C() {
        return this.F0;
    }

    /* JADX WARN: Code duplicated, block: B:16:0x002a  */
    /* JADX WARN: Code duplicated, block: B:18:0x0030 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:19:0x0032 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:20:0x0034  */
    /* JADX WARN: Code duplicated, block: B:21:0x0037  */
    /* JADX WARN: Code duplicated, block: B:23:0x003d  */
    /* JADX WARN: Code duplicated, block: B:24:0x0040  */
    @Override // hb.i0
    public final void C0(String str) {
        int iG;
        String str2;
        k.m(str, "closeFolderBy");
        int i6 = this.P;
        if (i6 == 0) {
            iG = b3.g(1);
            if (iG != 0) {
                str2 = SALogging.Constants.Screen.HOME_FOLDER_PAGE;
            } else if (iG != 1) {
                str2 = SALogging.Constants.Screen.HOME_FOLDER_SELECTED;
            } else {
                if (iG == 2) {
                    throw new y();
                }
                str2 = SALogging.Constants.Screen.HOME_FOLDER_SELECT_MODE;
            }
        } else if (i6 == 1) {
            int iG2 = b3.g(1);
            if (iG2 == 0) {
                str2 = SALogging.Constants.Screen.APPS_FOLDER_PRIMARY;
            } else if (iG2 == 1) {
                str2 = SALogging.Constants.Screen.APPS_FOLDER_SELECTED;
            } else {
                if (iG2 != 2) {
                    throw new y();
                }
                str2 = SALogging.Constants.Screen.APPS_FOLDER_SELECT_MODE;
            }
        } else if (i6 != 2) {
            str2 = null;
        } else {
            iG = b3.g(1);
            if (iG != 0) {
                str2 = SALogging.Constants.Screen.HOME_FOLDER_PAGE;
            } else if (iG != 1) {
                str2 = SALogging.Constants.Screen.HOME_FOLDER_SELECTED;
            } else {
                if (iG == 2) {
                    throw new y();
                }
                str2 = SALogging.Constants.Screen.HOME_FOLDER_SELECT_MODE;
            }
        }
        String str3 = str2;
        if (str3 != null) {
            SALogging.insertEventLog$default(z1(), this.f13064e, str3, SALogging.Constants.Event.FOLDER_CLOSE, 0L, str, null, 40, null);
        }
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0025  */
    /* JADX WARN: Code duplicated, block: B:18:0x002b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:19:0x002d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:20:0x002f  */
    /* JADX WARN: Code duplicated, block: B:21:0x0032  */
    /* JADX WARN: Code duplicated, block: B:23:0x0038  */
    /* JADX WARN: Code duplicated, block: B:24:0x003b  */
    @Override // hb.i0
    public final void D0(boolean z2) {
        int iG;
        String str;
        int i6 = this.P;
        if (i6 == 0) {
            iG = b3.g(2);
            if (iG != 0) {
                str = SALogging.Constants.Screen.HOME_FOLDER_PAGE;
            } else if (iG != 1) {
                str = SALogging.Constants.Screen.HOME_FOLDER_SELECTED;
            } else {
                if (iG == 2) {
                    throw new y();
                }
                str = SALogging.Constants.Screen.HOME_FOLDER_SELECT_MODE;
            }
        } else if (i6 == 1) {
            int iG2 = b3.g(2);
            if (iG2 == 0) {
                str = SALogging.Constants.Screen.APPS_FOLDER_PRIMARY;
            } else if (iG2 == 1) {
                str = SALogging.Constants.Screen.APPS_FOLDER_SELECTED;
            } else {
                if (iG2 != 2) {
                    throw new y();
                }
                str = SALogging.Constants.Screen.APPS_FOLDER_SELECT_MODE;
            }
        } else if (i6 != 2) {
            str = null;
        } else {
            iG = b3.g(2);
            if (iG != 0) {
                str = SALogging.Constants.Screen.HOME_FOLDER_PAGE;
            } else if (iG != 1) {
                str = SALogging.Constants.Screen.HOME_FOLDER_SELECTED;
            } else {
                if (iG == 2) {
                    throw new y();
                }
                str = SALogging.Constants.Screen.HOME_FOLDER_SELECT_MODE;
            }
        }
        String str2 = str;
        if (str2 != null) {
            SALogging.insertEventLog$default(z1(), this.f13064e, str2, z2 ? SALogging.Constants.Event.MOVE_APP_TO_OTHER_FOLDER : SALogging.Constants.Event.MOVE_APP_FROM_FOLDER, 0L, null, null, 56, null);
        }
    }

    /* JADX WARN: Code duplicated, block: B:20:0x002c  */
    /* JADX WARN: Code duplicated, block: B:22:0x0032 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:23:0x0034 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:24:0x0036  */
    /* JADX WARN: Code duplicated, block: B:25:0x0039  */
    /* JADX WARN: Code duplicated, block: B:27:0x003f  */
    /* JADX WARN: Code duplicated, block: B:28:0x0042  */
    @Override // hb.i0
    public final void E0(int i6, boolean z2) {
        int iG;
        String str;
        int i10 = this.P;
        int i11 = this.f13082o0 ? 3 : 2;
        if (i10 == 0) {
            iG = b3.g(i11);
            if (iG != 0) {
                str = SALogging.Constants.Screen.HOME_FOLDER_PAGE;
            } else if (iG != 1) {
                str = SALogging.Constants.Screen.HOME_FOLDER_SELECTED;
            } else {
                if (iG == 2) {
                    throw new y();
                }
                str = SALogging.Constants.Screen.HOME_FOLDER_SELECT_MODE;
            }
        } else if (i10 == 1) {
            int iG2 = b3.g(i11);
            if (iG2 == 0) {
                str = SALogging.Constants.Screen.APPS_FOLDER_PRIMARY;
            } else if (iG2 == 1) {
                str = SALogging.Constants.Screen.APPS_FOLDER_SELECTED;
            } else {
                if (iG2 != 2) {
                    throw new y();
                }
                str = SALogging.Constants.Screen.APPS_FOLDER_SELECT_MODE;
            }
        } else if (i10 != 2) {
            str = null;
        } else {
            iG = b3.g(i11);
            if (iG != 0) {
                str = SALogging.Constants.Screen.HOME_FOLDER_PAGE;
            } else if (iG != 1) {
                str = SALogging.Constants.Screen.HOME_FOLDER_SELECTED;
            } else {
                if (iG == 2) {
                    throw new y();
                }
                str = SALogging.Constants.Screen.HOME_FOLDER_SELECT_MODE;
            }
        }
        String str2 = str;
        if (str2 != null) {
            SALogging.insertEventLog$default(z1(), this.f13064e, str2, z2 ? SALogging.Constants.Event.MOVE_FROM_FOLDER_DRAG_TO_TOP : SALogging.Constants.Event.MOVE_FROM_FOLDER_DRAG_TO_BOTTOM, i6, null, null, 48, null);
        }
    }

    @Override // hb.i0
    public final void F0(y0 y0Var) {
        String str;
        String strW = qh.a.w(this.P);
        if (strW != null) {
            SALogging sALoggingZ1 = z1();
            Context context = this.f13064e;
            int iOrdinal = y0Var.ordinal();
            if (iOrdinal == 0) {
                str = SALogging.Constants.Event.FOLDER_COLOR_PICKER;
            } else if (iOrdinal == 1) {
                str = SALogging.Constants.Event.EXIT_FOLDER_COLOR;
            } else {
                if (iOrdinal != 2) {
                    throw new y();
                }
                str = SALogging.Constants.Event.FOLDER_ADD_APPS;
            }
            SALogging.insertEventLog$default(sALoggingZ1, context, strW, str, 0L, null, null, 56, null);
        }
    }

    @Override // hb.i0
    public final void G0(int i6, long j10) {
        String strW = qh.a.w(this.P);
        if (strW != null) {
            SALogging sALoggingZ1 = z1();
            Context context = this.f13064e;
            StringBuilder sb2 = new StringBuilder();
            sb2.append(i6);
            SALogging.insertEventLog$default(sALoggingZ1, context, strW, SALogging.Constants.Event.CHANGE_FOLDER_COLOR, j10, sb2.toString(), null, 32, null);
        }
    }

    @Override // hb.i0
    public final void H0(long j10) {
        String strW = qh.a.w(this.P);
        if (strW != null) {
            SALogging.insertEventLog$default(z1(), this.f13064e, strW, SALogging.Constants.Event.FOLDER_TRANSPARENCY, j10, null, null, 48, null);
        }
    }

    @Override // hb.i0
    public final ClipDataHelper J() {
        return this.K0;
    }

    @Override // hb.i0
    public final CommonSettingsDataSource K() {
        return this.R0;
    }

    @Override // hb.i0
    public final CoverSyncHelper M() {
        return this.J0;
    }

    @Override // hb.i0
    public final CoroutineDispatcher N() {
        return this.U0;
    }

    @Override // hb.i0
    public final DeviceStatusSource O() {
        return this.I0;
    }

    @Override // hb.i0
    public final CombinedDexInfo P() {
        return this.Q0;
    }

    @Override // hb.i0
    public final db.a R() {
        return this.f6844x0;
    }

    @Override // hb.i0
    public final FolderStyle S() {
        return this.f6846z0;
    }

    @Override // hb.i0
    public final GlobalSettingsDataSource T() {
        return this.B0;
    }

    @Override // hb.i0
    public final HoneyActionController U() {
        return this.A0;
    }

    @Override // hb.i0
    public final HoneyDataSource V() {
        return this.D0;
    }

    @Override // hb.i0
    public final HoneyScreenManager W() {
        return this.f6845y0;
    }

    @Override // hb.i0
    public final HoneySharedData X() {
        return this.G0;
    }

    @Override // hb.i0
    public final HoneySystemController Y() {
        return this.T0;
    }

    @Override // hb.i0
    public final x0 Z() {
        return this.V0;
    }

    @Override // hb.i0
    public final void e1(int i6, View view, IconItem iconItem) {
        k.m(view, "view");
        k.m(iconItem, "iconItem");
        boolean z2 = iconItem instanceof PairAppsItem;
        Context context = this.f13064e;
        String str = null;
        if (z2) {
            Context context2 = view.getContext();
            k.l(context2, "view.context");
            v(view, (PairAppsItem) iconItem, context2);
        } else {
            boolean zQ0 = Q0();
            HoneyActionController honeyActionController = this.A0;
            if (zQ0 && this.P == 1) {
                honeyActionController.getStartActivity().invoke(context, null, iconItem);
                this.f6845y0.gotoScreen(HomeScreen.Normal.INSTANCE);
            } else {
                honeyActionController.getStartShellTransition().invoke(iconItem, view);
            }
            if (iconItem instanceof AppItem) {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new u0(this, iconItem, null), 3, null);
            }
        }
        String strW = qh.a.w(this.P);
        if (strW != null) {
            int i10 = this.P;
            if (i10 == 0) {
                str = "4";
            } else if (i10 == 1) {
                str = SALogging.Constants.Detail.ITEM_CLICK_APP_FOLDER;
            } else if (i10 == 2) {
                str = SALogging.Constants.Detail.ITEM_CLICK_HOTSEAT_FOLDER;
            }
            if (str != null) {
                z1().loggingForLaunchingIcon(context, strW, str, iconItem);
                SALogging sALoggingZ1 = z1();
                Context context3 = this.f13064e;
                String str2 = k.d(str, SALogging.Constants.Detail.ITEM_CLICK_APP_FOLDER) ? SALogging.Constants.Event.APPS_FOLDER_LAUNCH_RANK : SALogging.Constants.Event.HOME_FOLDER_LAUNCH_RANK;
                StringBuilder sb2 = new StringBuilder();
                sb2.append(i6 + 1);
                SALogging.insertEventLog$default(sALoggingZ1, context3, strW, str2, 0L, sb2.toString(), null, 40, null);
            }
        }
        LogTagBuildersKt.info(this, "performClick: " + iconItem + " " + d0());
    }

    @Override // hb.i0
    public final PackageEventOperator g0() {
        return this.E0;
    }

    @Override // hb.i0
    public final void g1(View view) {
        if (view != null && this.f13082o0 && this.R0.getWorkspaceLock().getValue().booleanValue()) {
            EditLockPopup.createAndShow$default(EditLockPopup.INSTANCE, this.f13064e, view, true, null, 8, null);
        } else if (k.d(this.O, AppScreen.Normal.INSTANCE)) {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), this.S0, null, new v0(this, null), 2, null);
        }
    }

    @Override // hb.i0
    public final PreferenceDataSource h0() {
        return this.f6843w0;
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
    public final void q(ArrayList arrayList, um.a aVar) {
        LogTagBuildersKt.info(this, "dragOnExitArea");
        z();
        w(arrayList);
        if (aVar != null) {
            aVar.mo181invoke();
        }
        this.M = false;
    }

    @Override // hb.i0
    public final void w1(String str) {
        k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        super.w1(str);
        String strW = qh.a.w(this.P);
        if (strW != null) {
            SALogging.insertEventLog$default(z1(), this.f13064e, strW, SALogging.Constants.Event.FOLDER_RENAME, 0L, null, null, 56, null);
        }
    }

    public final SALogging z1() {
        return (SALogging) this.W0.getValue();
    }
}
