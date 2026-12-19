package eb;

import android.content.ComponentName;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Point;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.hardware.display.DisplayManager;
import android.os.Bundle;
import android.os.Trace;
import android.provider.Settings;
import android.view.ContextThemeWrapper;
import android.view.Display;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ObservableArrayList;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LiveData;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import androidx.lifecycle.ViewModelLazy;
import com.android.systemui.shared.launcher.ViewCompat;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.DeviceType;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.sdk.ActivityResultInfo;
import com.honeyspace.sdk.AddWidgetMode;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyWindowController;
import com.honeyspace.sdk.ItemSearchable;
import com.honeyspace.sdk.KeyEventActionReceiver;
import com.honeyspace.sdk.OpenFolderMode;
import com.honeyspace.sdk.SelectMode;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.BadgeType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.action.FolderPreClickListener;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.FolderOption;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.transition.CloseTarget;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.entity.UiLifecycleObserver;
import com.honeyspace.ui.common.folderlock.LockOperator;
import com.honeyspace.ui.common.iconview.FolderIconInfo;
import com.honeyspace.ui.common.iconview.FolderIconSupplier;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.model.FolderType;
import com.honeyspace.ui.common.model.WorkProfileStringCache;
import com.honeyspace.ui.common.trace.TraceUtils;
import com.honeyspace.ui.common.util.SystemUIControlUtils;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderCellLayout;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRView;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderTitle;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderSharedViewModel;
import com.honeyspace.ui.honeypots.folder.viewmodel.SpaceSharedViewModel;
import com.samsung.android.lib.episode.EternalContract;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import javax.inject.Provider;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.MainCoroutineDispatcher;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public abstract class o0 extends HoneyPot implements hb.a, ItemSearchable, KeyEventActionReceiver {

    @Inject
    public AppTimerDataSource appTimerDataSource;

    @Inject
    public BroadcastDispatcher broadcastDispatcher;

    @Inject
    public DeviceStatusSource deviceStatusSource;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySpaceInfo f9496e;

    @Inject
    public Provider<GlobalSettingsDataSource> globalSettingsDataSourceProvider;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySharedData f9497h;

    @Inject
    public HoneySystemSource honeySystemSource;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoroutineDispatcher f9498i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final CoroutineDispatcher f9499j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f9500k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ViewModelLazy f9501l;

    @Inject
    public LockOperator lockOperator;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ViewModelLazy f9502m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public bb.g f9503n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public d4 f9504o;

    @Inject
    public o2 openFolderFactory;

    @Inject
    public w2 openFolderStore;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public ContextThemeWrapper f9505p;

    @Inject
    public PreferenceDataSource preferenceSettings;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public FolderPreClickListener f9506q;

    @Inject
    public QuickOptionUtil quickOptionUtil;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public j8.m0 f9507r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public String f9508s;

    @Inject
    public ShortcutDataSource shortcutDataSource;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final j f9509t;

    @Inject
    public VibratorUtil vibratorUtil;

    @Inject
    public WhiteBgColorUpdater whiteBgColorUpdater;

    @Inject
    public WorkProfileStringCache workProfileStringCache;

    /* JADX WARN: Illegal instructions before constructor call */
    /* JADX WARN: Multi-variable type inference failed */
    public o0(Context context, HoneySpaceInfo honeySpaceInfo, HoneySharedData honeySharedData, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2) {
        gi.k.m(context, "context");
        gi.k.m(honeySpaceInfo, "spaceInfo");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(coroutineDispatcher, "defaultDispatcher");
        gi.k.m(coroutineDispatcher2, "transitionDispatcher");
        int i6 = 2;
        super(context, null, i6, 0 == true ? 1 : 0);
        this.f9496e = honeySpaceInfo;
        this.f9497h = honeySharedData;
        this.f9498i = coroutineDispatcher;
        this.f9499j = coroutineDispatcher2;
        this.f9500k = "AbsFolderPot";
        j0 j0Var = new j0(this);
        this.f9501l = new ViewModelLazy(kotlin.jvm.internal.a0.a(FolderSharedViewModel.class), new ka.r1(this, 1), j0Var, null, 8, null);
        k0 k0Var = new k0(this);
        this.f9502m = new ViewModelLazy(kotlin.jvm.internal.a0.a(SpaceSharedViewModel.class), new ka.r1(this, i6), k0Var, null, 8, null);
        this.f9506q = new t();
        this.f9508s = "4";
        this.f9509t = new j(this, 0);
    }

    public static /* synthetic */ void D(o0 o0Var, FolderItem folderItem, boolean z2, int i6) {
        if ((i6 & 4) != 0) {
            z2 = false;
        }
        o0Var.C(folderItem, false, z2);
    }

    public static final void a(o0 o0Var) {
        o0Var.getContext().getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit().putBoolean("work_folder_edu_work", false).apply();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0, types: [nm.o] */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v4, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r2v0, types: [com.honeyspace.ui.honeypots.folder.viewmodel.FolderSharedViewModel] */
    /* JADX WARN: Type inference failed for: r5v0, types: [java.util.List] */
    public static final void c(o0 o0Var, Drawable drawable) {
        ?? arrayList;
        if (o0Var.n().u0()) {
            if (ModelFeature.Companion.isFoldModel()) {
                List listS0 = nm.m.S0(o0Var.n().a0(), FolderIconSupplier.Companion.getMaxCountInPreview());
                arrayList = new ArrayList(cn.n.u0(listS0, 10));
                Iterator it = listS0.iterator();
                while (it.hasNext()) {
                    arrayList.add(((cb.n) it.next()).c().getPackageName());
                }
            } else {
                arrayList = nm.o.f18313e;
            }
            o0Var.q().h(o0Var.getHoneyData().getId(), o0Var.getContext().getResources().getConfiguration().semDisplayDeviceType, arrayList, drawable, t(o0Var.getContext()));
        }
    }

    public static final void d(o0 o0Var, Integer num, Integer num2) {
        FolderItem folderItem;
        BadgeType badgeType;
        bb.g gVar = o0Var.f9503n;
        if (gVar == null || (folderItem = gVar.f3689h) == null) {
            return;
        }
        MutableLiveData<BadgeType> badgeType2 = folderItem.getBadgeType();
        if (num != null && num.intValue() == 0) {
            badgeType = BadgeType.NONE;
        } else {
            badgeType = (num2 != null && num2.intValue() == 0) ? BadgeType.NUMBER : BadgeType.DOT;
        }
        badgeType2.setValue(badgeType);
        LogTagBuildersKt.info(o0Var, "updateBadgeType: " + folderItem.getBadgeType().getValue() + " " + o0Var.n().d0());
    }

    public static boolean t(Context context) {
        return (context.getResources().getConfiguration().uiMode & 48) == 32;
    }

    public static /* synthetic */ void x(o0 o0Var, int i6, HoneyState honeyState, boolean z2, int i10) {
        if ((i10 & 1) != 0) {
            i6 = 0;
        }
        if ((i10 & 2) != 0) {
            honeyState = null;
        }
        boolean z3 = (i10 & 4) != 0;
        if ((i10 & 8) != 0) {
            z2 = false;
        }
        o0Var.w(i6, honeyState, z3, z2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void A(FolderItem folderItem, FolderIconView folderIconView, boolean z2, boolean z3) {
        Rune.Companion companion = Rune.Companion;
        if (companion.getSUPPORT_FOLDER_LOCK()) {
            s();
            folderItem.isLocked().setValue(Boolean.valueOf(n().f13072j0));
        }
        n().f13087r = folderItem.getOptions();
        CharSequence value = folderItem.getLabel().getValue();
        if (value != null) {
            n().w1(value.toString());
        }
        Integer value2 = folderItem.getColor().getValue();
        if (value2 != null) {
            n().s1(value2.intValue(), folderItem.getUseCustomColor(), (12 & 4) != 0, false);
        }
        IconStyle value3 = folderItem.getStyle().getValue();
        if (value3 != null) {
            folderIconView.setIconStyle(value3);
            LogTagBuildersKt.info(this, "setFolderItemData iconSize: " + value3.getIconSize());
            MutableLiveData<x0.h> supplier = folderItem.getSupplier();
            FolderIconSupplier folderIconSupplier = new FolderIconSupplier(getContext(), n().S().isDefaultTheme());
            if (companion.getSUPPORT_FOLDER_LOCK()) {
                folderIconSupplier.setLocked(n().f13072j0 && !n().f13074k0);
            }
            supplier.setValue(folderIconSupplier);
            FolderIconSupplier.Companion companion2 = FolderIconSupplier.Companion;
            PreferenceDataSource preferenceDataSource = this.preferenceSettings;
            if (preferenceDataSource == null) {
                gi.k.Z("preferenceSettings");
                throw null;
            }
            companion2.setIconGrid(preferenceDataSource.getHomeUp().getFolderIconGrid().getValue().getGridX());
        }
        if (folderItem.getChildren().isEmpty()) {
            n().f13079n = new g(this, 5);
        } else {
            if (((Boolean) n().f13077m.getValue()).booleanValue()) {
                n().f13079n = new a0(this, z3);
            } else {
                E(false);
                if (z3) {
                    n().h1(1);
                }
            }
            C(folderItem, n().u0(), z2);
        }
        FolderItem.FolderEvent folderEvent = folderItem.getFolderEvent();
        hb.i0 i0VarN = n();
        um.e removeFolder = folderEvent.getRemoveFolder();
        i0VarN.getClass();
        gi.k.m(removeFolder, "callback");
        i0VarN.f13060a0 = removeFolder;
        MutableSharedFlow<FolderItem.AddItemToLastRank> addItemToLastRank = folderEvent.getAddItemToLastRank();
        gi.k.m(addItemToLastRank, "flow");
        FlowKt.launchIn(FlowKt.onEach(addItemToLastRank, new hb.c0(i0VarN, null)), ViewModelKt.getViewModelScope(i0VarN));
        MutableSharedFlow<CharSequence> updateLabel = folderEvent.getUpdateLabel();
        gi.k.m(updateLabel, "flow");
        FlowKt.launchIn(FlowKt.onEach(updateLabel, new hb.f0(i0VarN, null)), ViewModelKt.getViewModelScope(i0VarN));
        MutableSharedFlow<FolderItem.RemoveItem> removeItem = folderEvent.getRemoveItem();
        gi.k.m(removeItem, "flow");
        FlowKt.launchIn(FlowKt.onEach(removeItem, new hb.e0(i0VarN, null)), ViewModelKt.getViewModelScope(i0VarN));
        MutableSharedFlow<mm.n> notifyItemChanged = folderEvent.getNotifyItemChanged();
        gi.k.m(notifyItemChanged, "flow");
        FlowKt.launchIn(FlowKt.onEach(notifyItemChanged, new hb.d0(i0VarN, null)), ViewModelKt.getViewModelScope(i0VarN));
        um.c labelChanged = folderEvent.getLabelChanged();
        gi.k.m(labelChanged, "<set-?>");
        i0VarN.f13061b0 = labelChanged;
        if (companion.getSUPPORT_FOLDER_LOCK()) {
            BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new c0(folderEvent.getLockOrUnLock(), this, null), 3, null);
            folderEvent.setRemoveLockedFolder(new z(i0VarN, this, folderItem));
        }
        FlowKt.launchIn(FlowKt.onEach(folderEvent.getUpdateColor(), new i0(folderItem, this, null)), getHoneyPotScope());
    }

    /* JADX WARN: Code duplicated, block: B:27:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:29:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:31:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:32:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:35:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:38:0x0110 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:39:0x0111  */
    /* JADX WARN: Code duplicated, block: B:41:0x011e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public final Object B(boolean z2, Continuation continuation) {
        n0 n0Var;
        bb.g gVar;
        Object objL;
        List list;
        FolderItem folderItem;
        LiveData icon;
        o0 o0Var = this;
        boolean z3 = z2;
        if (continuation instanceof n0) {
            n0Var = (n0) continuation;
            int i6 = n0Var.f9485l;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                n0Var.f9485l = i6 - Integer.MIN_VALUE;
            } else {
                n0Var = new n0(o0Var, continuation);
            }
        } else {
            n0Var = new n0(o0Var, continuation);
        }
        Object obj = n0Var.f9483j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = n0Var.f9485l;
        mm.n nVar = mm.n.f17980a;
        if (i10 == 0) {
            uh.a.l0(obj);
            gVar = o0Var.f9503n;
            if (gVar != null) {
                LogTagBuildersKt.info(o0Var, "updateIcon: " + z3 + " " + n().d0());
                FolderItem folderItem2 = gVar.f3689h;
                if (folderItem2 != null) {
                    FolderIconView folderIconView = gVar.f3688e;
                    gi.k.k(folderIconView, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                    boolean rtlMode = folderIconView.getRtlMode();
                    Map<IconItem, Integer> children = folderItem2.getChildren();
                    n0Var.f9480e = o0Var;
                    n0Var.f9481h = gVar;
                    n0Var.f9482i = z3;
                    n0Var.f9485l = 1;
                    objL = o0Var.l(children, rtlMode, n0Var);
                    if (objL == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    list = (List) objL;
                    if (z3) {
                        n0Var.f9480e = o0Var;
                        n0Var.f9481h = null;
                        n0Var.f9485l = 2;
                        if (o0Var.n().u0()) {
                            gVar.f3688e.setIcon((Drawable) o0Var.r().f6847e.get(Boxing.boxInt(o0Var.getHoneyData().getId())));
                            folderItem = gVar.f3689h;
                            if (folderItem != null) {
                                icon = folderItem.getIcon();
                            } else {
                                icon = null;
                            }
                            if (icon != null) {
                                icon.setValue(o0Var.r().f6847e.get(Boxing.boxInt(o0Var.getHoneyData().getId())));
                            }
                        }
                        o0Var.n().f13092t0 = BuildersKt__Builders_commonKt.launch$default(o0Var.getHoneyPotScope(), o0Var.f9498i, null, new b(o0Var, gVar, list, null), 2, null);
                        if (nVar == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        n0Var.f9480e = o0Var;
                        n0Var.f9481h = null;
                        n0Var.f9485l = 3;
                        if (o0Var.h(gVar, list, false, n0Var) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                }
            }
        } else if (i10 == 1) {
            boolean z9 = n0Var.f9482i;
            bb.g gVar2 = n0Var.f9481h;
            o0 o0Var2 = n0Var.f9480e;
            uh.a.l0(obj);
            z3 = z9;
            o0Var = o0Var2;
            objL = obj;
            gVar = gVar2;
            list = (List) objL;
            if (z3) {
                n0Var.f9480e = o0Var;
                n0Var.f9481h = null;
                n0Var.f9485l = 2;
                if (o0Var.n().u0()) {
                    gVar.f3688e.setIcon((Drawable) o0Var.r().f6847e.get(Boxing.boxInt(o0Var.getHoneyData().getId())));
                    folderItem = gVar.f3689h;
                    if (folderItem != null) {
                        icon = folderItem.getIcon();
                    } else {
                        icon = null;
                    }
                    if (icon != null) {
                        icon.setValue(o0Var.r().f6847e.get(Boxing.boxInt(o0Var.getHoneyData().getId())));
                    }
                }
                o0Var.n().f13092t0 = BuildersKt__Builders_commonKt.launch$default(o0Var.getHoneyPotScope(), o0Var.f9498i, null, new b(o0Var, gVar, list, null), 2, null);
                if (nVar == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                n0Var.f9480e = o0Var;
                n0Var.f9481h = null;
                n0Var.f9485l = 3;
                if (o0Var.h(gVar, list, false, n0Var) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i10 != 2 && i10 != 3) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            o0Var = n0Var.f9480e;
            uh.a.l0(obj);
        }
        o0Var.r().f6847e.remove(Boxing.boxInt(o0Var.getHoneyData().getId()));
        return nVar;
    }

    public final void C(FolderItem folderItem, boolean z2, boolean z3) {
        if (folderItem != null) {
            try {
                Trace.beginSection("updateIcon");
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain().getImmediate()), null, null, new m0(this, z2, z3, null), 3, null);
            } finally {
                Trace.endSection();
            }
        }
    }

    public final void E(boolean z2) {
        FolderItem folderItem;
        bb.g gVar = this.f9503n;
        if (gVar == null || (folderItem = gVar.f3689h) == null) {
            return;
        }
        if (n().f13073k.size() < 2) {
            LogTagBuildersKt.info(this, "verifyData remove folder " + n().d0());
            n().I0(false);
            return;
        }
        boolean z3 = true;
        if (Rune.Companion.getSUPPORT_FOLDER_LOCK()) {
            if (n().P == 4) {
                hb.i0 i0VarN = n();
                LockOperator lockOperator = this.lockOperator;
                if (lockOperator == null) {
                    gi.k.Z("lockOperator");
                    throw null;
                }
                i0VarN.f13074k0 = lockOperator.isTemporaryUnlocked(i0VarN.f13069i);
                x0.h value = folderItem.getSupplier().getValue();
                FolderIconSupplier folderIconSupplier = value instanceof FolderIconSupplier ? (FolderIconSupplier) value : null;
                if (folderIconSupplier != null) {
                    boolean z9 = i0VarN.f13072j0 && !i0VarN.f13074k0;
                    if (folderIconSupplier.getLocked() != z9) {
                        folderIconSupplier.setLocked(z9);
                        D(this, folderItem, false, 6);
                    }
                }
            }
            if (z2 && n().f13072j0 && n().f13080n0) {
                m().a();
                n().f13080n0 = false;
            }
        }
        Map<IconItem, Integer> children = folderItem.getChildren();
        ArrayList arrayList = new ArrayList(children.size());
        Iterator<Map.Entry<IconItem, Integer>> it = children.entrySet().iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(it.next().getKey().getId()));
        }
        ObservableArrayList observableArrayList = n().f13073k;
        ArrayList arrayList2 = new ArrayList(cn.n.u0(observableArrayList, 10));
        Iterator<T> it2 = observableArrayList.iterator();
        while (it2.hasNext()) {
            arrayList2.add(Integer.valueOf(((cb.n) it2.next()).d().getId()));
        }
        if (arrayList.size() == arrayList2.size() && arrayList.containsAll(arrayList2)) {
            z3 = false;
        }
        LogTagBuildersKt.info(this, "verifyData refresh: " + z3 + " " + n().d0());
        if (!z3) {
            if (n().F()) {
                return;
            }
            y();
        } else {
            y();
            if (z2) {
                D(this, folderItem, false, 6);
            }
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void changeState(HoneyState honeyState, float f10) {
        gi.k.m(honeyState, "honeyState");
        if (p().i() && !(honeyState instanceof AddWidgetMode)) {
            if ((honeyState instanceof SelectMode ? true : honeyState instanceof OpenFolderMode) && n().f13063d0) {
                n().n(honeyState, f10);
                return;
            }
            i1 i1Var = p().f9614i;
            if (i1Var != null) {
                i1Var.e(f10);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:59:0x01c4  */
    /* JADX WARN: Code duplicated, block: B:7:0x0069  */
    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public View createView() {
        boolean z2;
        mm.n nVar;
        boolean createInBackgroundThread;
        boolean z3;
        Flow flowOnEach;
        Flow flowOnEach2;
        Flow flowOnEach3;
        Flow flowOnEach4;
        Object next;
        LogTagBuildersKt.info(this, "createView itemId=" + getHoneyData().getId());
        int i6 = 0;
        bb.g gVar = (bb.g) DataBindingUtil.inflate(getLayoutInflater(), R.layout.folder_icon, null, false);
        q().f6842z = getContext().getResources().getConfiguration().hashCode();
        hb.j0 j0Var = (hb.j0) q().f6839v.get(Integer.valueOf(getHoneyData().getId()));
        if (j0Var == null) {
            z2 = false;
        } else if (j0Var.f13105d != t(getContext())) {
            z2 = true;
        } else {
            z2 = false;
        }
        if (z2) {
            q().g(getHoneyData().getId());
        }
        List<Object> data = getHoneyData().getData();
        if (data != null) {
            Iterator<T> it = data.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(next instanceof FolderOption));
            if (next != null) {
                FolderOption folderOption = (FolderOption) next;
                gVar.c(folderOption.getItem());
                hb.i0 i0VarN = n();
                i0VarN.P = folderOption.getAttachedContainer();
                HoneyState state = folderOption.getState();
                gi.k.m(state, "value");
                i0VarN.O = state;
                FlowKt.launchIn(FlowKt.onEach(i0VarN.h0().getApplistSortType(), new hb.s(i0VarN, null)), ViewModelKt.getViewModelScope(i0VarN));
                i0VarN.f13094u0 = folderOption.getCreateForWallpaperPreview();
                if (Rune.Companion.getSUPPORT_FOLDER_LOCK()) {
                    i0VarN.f13070i0 = q().f6838u == folderOption.getItem().getId();
                    Boolean bool = (Boolean) q().f6840x.get(Integer.valueOf(folderOption.getItem().getId()));
                    i0VarN.f13074k0 = bool != null ? bool.booleanValue() : false;
                }
                this.f9506q = folderOption.getPreClickListener();
                if (ModelFeature.Companion.isFoldModel() && (!folderOption.getDirtyPackage().isEmpty())) {
                    FolderSharedViewModel folderSharedViewModelQ = q();
                    int id2 = getHoneyData().getId();
                    List<IconItem> listW0 = nm.m.W0(folderOption.getItem().getChildren().keySet());
                    Set<String> dirtyPackage = folderOption.getDirtyPackage();
                    folderSharedViewModelQ.getClass();
                    gi.k.m(dirtyPackage, "dirtyPackageList");
                    String packageName = "";
                    for (IconItem iconItem : listW0) {
                        if (iconItem instanceof AppItem) {
                            packageName = ((AppItem) iconItem).getComponent().getPackageName();
                        } else if (iconItem instanceof ShortcutItem) {
                            ComponentName component = ((ShortcutItem) iconItem).getIntent().getComponent();
                            packageName = component != null ? component.getPackageName() : null;
                            if (packageName == null) {
                                packageName = "";
                            }
                        }
                        if (dirtyPackage.contains(packageName)) {
                            folderSharedViewModelQ.g(id2);
                        }
                    }
                }
                createInBackgroundThread = folderOption.getCreateInBackgroundThread();
                z3 = folderOption.getCreateInBackgroundThread() && r().f6847e.get(Integer.valueOf(getHoneyData().getId())) != null;
                nVar = mm.n.f17980a;
            } else {
                nVar = null;
                createInBackgroundThread = false;
                z3 = false;
            }
        } else {
            nVar = null;
            createInBackgroundThread = false;
            z3 = false;
        }
        if (nVar == null) {
            LogTagBuildersKt.info(this, "createView without folder option");
        }
        n();
        gVar.getClass();
        hb.i0 i0VarN2 = n();
        i0VarN2.f13069i = getHoneyData().getId();
        TraceUtils.INSTANCE.setTag("Folder> loadItems", new g0(i0VarN2, createInBackgroundThread, 0));
        int i10 = 6;
        i0VarN2.f13068h0 = new g(this, i10);
        int i11 = 3;
        i0VarN2.f13091t = new h(this, i11);
        int i12 = 4;
        i0VarN2.f13086q0 = new h(this, i12);
        i0VarN2.f13088r0 = new h(this, 5);
        i0VarN2.f13090s0 = new h(this, i10);
        int i13 = 7;
        if (ModelFeature.Companion.isFoldModel()) {
            i0VarN2.f13084p0 = new g(this, i13);
        }
        Rune.Companion companion = Rune.Companion;
        if (companion.getSUPPORT_FOLDER_LOCK()) {
            i0VarN2.f13076l0 = new g(this, 8);
            i0VarN2.f13078m0 = new g(this, 9);
        }
        gVar.setLifecycleOwner(this);
        this.f9503n = gVar;
        boolean z9 = n().P == 7;
        FolderIconView folderIconView = gVar.f3688e;
        folderIconView.setDockedTaskbarChild(z9);
        folderIconView.setIconSupplier(null);
        HoneySystemSource honeySystemSource = this.honeySystemSource;
        if (honeySystemSource == null) {
            gi.k.Z("honeySystemSource");
            throw null;
        }
        ShortcutDataSource shortcutDataSource = this.shortcutDataSource;
        if (shortcutDataSource == null) {
            gi.k.Z("shortcutDataSource");
            throw null;
        }
        AppTimerDataSource appTimerDataSource = this.appTimerDataSource;
        if (appTimerDataSource == null) {
            gi.k.Z("appTimerDataSource");
            throw null;
        }
        this.f9504o = new d4(honeySystemSource, shortcutDataSource, appTimerDataSource, getHoneyPotScope());
        hb.i0 i0VarN3 = n();
        x xVar = new x(this, i0VarN3, i6);
        i0VarN3.getClass();
        i0VarN3.f13089s = xVar;
        if (companion.getSUPPORT_FOLDER_LOCK()) {
            Context context = getContext();
            LockOperator lockOperator = this.lockOperator;
            if (lockOperator == null) {
                gi.k.Z("lockOperator");
                throw null;
            }
            this.f9507r = new j8.m0(context, lockOperator, n(), q(), getHoneyPotScope(), this.f9498i);
        }
        FolderItem folderItem = gVar.f3689h;
        if (folderItem != null) {
            try {
                Trace.beginSection("setFolderItemData");
                A(folderItem, folderIconView, z3, z2);
                Trace.endSection();
            } catch (Throwable th2) {
                Trace.endSection();
                throw th2;
            }
        }
        try {
            Trace.beginSection("observeTitle");
            n().f13095v.observe(this, new com.honeyspace.ui.common.d(i11, new g(this, i12)));
            Trace.endSection();
            folderIconView.setOnClickListener(new v1.d(14, this, folderIconView));
            folderIconView.setCreateIconBitmap(new p8.t(folderIconView, this, i10, gVar));
            hb.i0 i0VarN4 = n();
            i0VarN4.getClass();
            j jVar = this.f9509t;
            gi.k.m(jVar, "observer");
            i0VarN4.Y.add(jVar);
            i0VarN4.T = this;
            Provider<GlobalSettingsDataSource> provider = this.globalSettingsDataSourceProvider;
            if (provider == null) {
                gi.k.Z("globalSettingsDataSourceProvider");
                throw null;
            }
            GlobalSettingsDataSource globalSettingsDataSource = provider.get();
            GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
            FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(globalSettingKeys.getBADGE_ENABLE()), new l(this, globalSettingsDataSource, null)), getHoneyPotScope());
            FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(globalSettingKeys.getBADGE_TYPE()), new m(this, globalSettingsDataSource, null)), getHoneyPotScope());
            if (companion.getSUPPORT_FOLDER_LOCK()) {
                HoneySpaceInfo honeySpaceInfo = this.f9496e;
                if (honeySpaceInfo.isHomeOnlySpace() || !n().P0()) {
                    BroadcastDispatcher broadcastDispatcher = this.broadcastDispatcher;
                    if (broadcastDispatcher == null) {
                        gi.k.Z("broadcastDispatcher");
                        throw null;
                    }
                    FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke("android.intent.action.SCREEN_OFF"), new o(this, null)), getHoneyPotScope());
                }
                if (honeySpaceInfo.isHomeOnlySpace() || !n().P0()) {
                    BroadcastDispatcher broadcastDispatcher2 = this.broadcastDispatcher;
                    if (broadcastDispatcher2 == null) {
                        gi.k.Z("broadcastDispatcher");
                        throw null;
                    }
                    FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(broadcastDispatcher2.invoke("com.sec.android.launcher.intent.action.FOLDERLOCK_CHANGED"), new n(this, null)), this.f9498i), getHoneyPotScope());
                }
                if (honeySpaceInfo.isHomeOnlySpace() || !n().P0()) {
                    Provider<GlobalSettingsDataSource> provider2 = this.globalSettingsDataSourceProvider;
                    if (provider2 == null) {
                        gi.k.Z("globalSettingsDataSourceProvider");
                        throw null;
                    }
                    FlowKt.launchIn(FlowKt.onEach(provider2.get().get(globalSettingKeys.getAPP_LOCK_ENABLED()), new p(this, null)), getHoneyPotScope());
                }
            }
            HoneySharedData honeySharedData = this.f9497h;
            MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "CloseFolderBy");
            if (event != null && (flowOnEach4 = FlowKt.onEach(event, new v(this, null))) != null) {
                FlowKt.launchIn(flowOnEach4, getHoneyPotScope());
            }
            MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "ResetEducationWorkPref");
            if (event2 != null && (flowOnEach3 = FlowKt.onEach(event2, new f0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach3, getHoneyPotScope());
            }
            MutableSharedFlow event3 = HoneySharedDataKt.getEvent(honeySharedData, "AccessibilityMoveItem");
            if (event3 != null && (flowOnEach2 = FlowKt.onEach(event3, new u(this, null))) != null) {
                FlowKt.launchIn(flowOnEach2, getHoneyPotScope());
            }
            MutableSharedFlow event4 = HoneySharedDataKt.getEvent(honeySharedData, "RemoveFromApp");
            if (event4 != null && (flowOnEach = FlowKt.onEach(event4, new e0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach, getHoneyPotScope());
            }
            View root = gVar.getRoot();
            gi.k.l(root, "root");
            return root;
        } catch (Throwable th3) {
            Trace.endSection();
            throw th3;
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public void doOnStateChangeEnd(HoneyState honeyState) {
        MultiSelectPanelBinding multiSelectPanelBinding;
        MultiSelectPanel vm2;
        gi.k.m(honeyState, "honeyState");
        if (p().i()) {
            LogTagBuildersKt.info(this, "doOnStateChangeEnd: " + honeyState + " " + n().d0());
            n().N = false;
            i1 i1Var = p().f9614i;
            if (i1Var != null) {
                if (honeyState instanceof OpenFolderMode) {
                    if (n().f13063d0) {
                        return;
                    }
                    k(honeyState);
                    if (DeviceType.Companion.getIS_DEBUG_DEVICE()) {
                        Trace.endAsyncSection("[HS] Folder::OPEN", i1Var.hashCode());
                    }
                } else {
                    if (honeyState instanceof AddWidgetMode) {
                        return;
                    }
                    if (honeyState instanceof SelectMode) {
                        FrameLayout frameLayout = (FrameLayout) getRoot().getView().findViewById(R.id.multi_select_panel);
                        if (frameLayout == null || (multiSelectPanelBinding = (MultiSelectPanelBinding) DataBindingUtil.getBinding(frameLayout)) == null || (vm2 = multiSelectPanelBinding.getVm()) == null) {
                            return;
                        }
                        vm2.setOpenFolderId(n().f13069i);
                        vm2.setDexDockedFolder(n().R0());
                        return;
                    }
                    p().b(getContext(), getAccessibilityUtils(), false);
                    n().z();
                    g();
                    n().o(false);
                    if (DeviceType.Companion.getIS_DEBUG_DEVICE()) {
                        Trace.endAsyncSection("[HS] Folder::CLOSE", i1Var.hashCode());
                    }
                }
                i1Var.f(honeyState);
                u1 u1Var = p().f9613h;
                if (u1Var != null) {
                    u1Var.l(honeyState);
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:35:0x00c1  */
    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public void doOnStateChangeStart(HoneyState honeyState, long j10, boolean z2) {
        OpenFolderFRView openFolderFRView;
        gi.k.m(honeyState, "honeyState");
        if (p().i()) {
            LogTagBuildersKt.info(this, "doOnStateChangeStart: " + honeyState + " " + n().d0());
            n().N = true;
            n().p(honeyState);
            u1 u1Var = p().f9613h;
            if (u1Var != null) {
                LogTagBuildersKt.info(u1Var, "doOnStateChange " + honeyState + " " + u1Var.getViewModel().N0());
                boolean z3 = honeyState instanceof SelectMode;
                u1Var.v(!z3 && !u1Var.getViewModel().N0() ? 0 : 8);
                OpenFolderTitle title = u1Var.getTitle();
                if (title != null) {
                    title.setEnabled(!z3);
                }
                HoneyWindowController honeyWindowController = u1Var.getHoneyWindowController();
                if (honeyWindowController != null) {
                    Context context = u1Var.getContext();
                    gi.k.l(context, "context");
                    Window windowInfo = honeyWindowController.getWindowInfo(context);
                    if (windowInfo != null) {
                        if (honeyState instanceof OpenFolderMode) {
                            if (u1Var.getViewModel().N0()) {
                                cb.h hVar = u1Var.getViewModel().H;
                                if (hVar != null && hVar.f4424r) {
                                    SystemUIControlUtils systemUIControlUtils = SystemUIControlUtils.INSTANCE;
                                    systemUIControlUtils.showStatusBar(windowInfo);
                                    systemUIControlUtils.showNavigationBar(windowInfo);
                                }
                            } else {
                                SystemUIControlUtils systemUIControlUtils2 = SystemUIControlUtils.INSTANCE;
                                systemUIControlUtils2.showStatusBar(windowInfo);
                                systemUIControlUtils2.showNavigationBar(windowInfo);
                            }
                        } else if (z3) {
                            SystemUIControlUtils.INSTANCE.hideStatusBar(windowInfo);
                        }
                    }
                }
                hb.i0 viewModel = u1Var.getViewModel();
                if (viewModel.f13071j.size() > viewModel.E * viewModel.F) {
                    u1Var.c();
                }
            }
            i1 i1Var = p().f9614i;
            if (i1Var != null) {
                if (honeyState instanceof SelectMode ? true : honeyState instanceof AddWidgetMode) {
                    return;
                }
                if (!(honeyState instanceof OpenFolderMode)) {
                    p().g();
                    u1 u1Var2 = p().f9613h;
                    if (u1Var2 != null && (openFolderFRView = u1Var2.getOpenFolderFRView()) != null) {
                        openFolderFRView.forceFinishScroller();
                    }
                    i1Var.c(honeyState, j10, false);
                    if (DeviceType.Companion.getIS_DEBUG_DEVICE()) {
                        Trace.beginAsyncSection("[HS] Folder::CLOSE", i1Var.hashCode());
                    }
                } else {
                    if (n().f13063d0) {
                        return;
                    }
                    i1Var.c(honeyState, j10, true);
                    p().c();
                    if (DeviceType.Companion.getIS_DEBUG_DEVICE()) {
                        Trace.beginAsyncSection("[HS] Folder::OPEN", i1Var.hashCode());
                    }
                }
                i1Var.a(honeyState);
            }
        }
    }

    public final boolean e(View view) {
        FolderItem folderItem;
        MutableLiveData<Drawable> icon;
        Drawable value;
        int i6;
        boolean z2;
        hb.i0 i0VarN = n();
        if (u()) {
            LogTagBuildersKt.info(this, "can not open folder, screen is changed " + getHoneyScreenManager().getCurrentHoneyScreen() + " " + i0VarN.d0());
            return false;
        }
        if (getHoneyScreenManager().isOnStateTransition()) {
            LogTagBuildersKt.info(this, "can not open folder, state is in transition " + i0VarN.d0());
            return false;
        }
        if (getHoneyScreenManager().isAppTransitioning()) {
            LogTagBuildersKt.info(this, "can not open folder, app transition is running " + i0VarN.d0());
            return false;
        }
        if (QuickOptionUtil.Companion.isShowQuickOption()) {
            LogTagBuildersKt.info(this, "can not open folder, quick option is showing " + i0VarN.d0());
            return false;
        }
        int i10 = q().f6831n;
        HoneySharedData honeySharedData = this.f9497h;
        if (i10 != -1) {
            if (n().e0()) {
                OverlayAppsHelper.INSTANCE.notifyCloseOverlayApps(getHoneyPotScope(), honeySharedData);
                return false;
            }
            if (!getHoneyScreenManager().isOpenFolderMode()) {
                LogTagBuildersKt.info(this, "clear invalid open folder info " + i0VarN.d0());
                q().c();
                return true;
            }
            LogTagBuildersKt.info(this, "can not open folder, " + q().f6831n + " is opened " + i0VarN.d0());
            return false;
        }
        if (getHoneyScreenManager().isOpenFolderMode()) {
            if (n().S0() || (i6 = i0VarN.P) == 6) {
                return true;
            }
            if (i6 == 5) {
                if (!n().Q0() || gi.k.d(n().T0(), Boolean.FALSE)) {
                    z2 = true;
                } else {
                    if (getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.APPS) {
                        getHoneyScreenManager().gotoScreen(AppScreen.Normal.INSTANCE);
                    } else {
                        getHoneyScreenManager().gotoScreen(HomeScreen.Normal.INSTANCE);
                    }
                    z2 = false;
                }
                if (z2) {
                    return true;
                }
            }
            LogTagBuildersKt.info(this, "can not open folder, isOpenFolderMode " + i0VarN.d0());
            return false;
        }
        if (this.f9506q.onClick(view, i0VarN.P)) {
            LogTagBuildersKt.info(this, "can not open folder, pre clicked " + i0VarN.d0());
            return false;
        }
        if (!i0VarN.f13072j0 || i0VarN.f13074k0) {
            return true;
        }
        LogTagBuildersKt.info(this, "can not open folder, folder is locked " + i0VarN.d0());
        j8.m0 m0VarM = m();
        bb.g gVar = this.f9503n;
        j8.m0.g(m0VarM, 124, LockOperator.REQUEST_OPEN, (gVar == null || (folderItem = gVar.f3689h) == null || (icon = folderItem.getIcon()) == null || (value = icon.getValue()) == null) ? null : k9.a.v0(value, 0, 0, 7));
        if (n().P == 4) {
            OverlayAppsHelper.INSTANCE.notifyVisibleOverlayApps(getHoneyPotScope(), honeySharedData, 0);
        }
        return false;
    }

    public final void f() {
        OpenFolderFRView openFolderFRView;
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter;
        if (n().f13062c0 != -1) {
            w2 w2VarP = p();
            int i6 = n().f13062c0;
            u1 u1Var = w2VarP.f9613h;
            View viewFindViewById = (u1Var == null || (openFolderFRView = u1Var.getOpenFolderFRView()) == null || (adapter = openFolderFRView.getAdapter()) == null) ? null : adapter.findViewById(i6, openFolderFRView.getCurrentPage());
            IconView iconView = viewFindViewById instanceof IconView ? (IconView) viewFindViewById : null;
            if (iconView != null) {
                iconView.stopBounceAnimation();
            }
            n().f13062c0 = -1;
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.transition.CloseTarget
    public final CloseTarget.Value findCloseTarget(CloseTarget.Key key, boolean z2) {
        ModelItemSupplier targetItemSupplier$default;
        u1 u1Var;
        OpenFolderFRView openFolderFRView;
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter;
        gi.k.m(key, "key");
        if (!p().i() || (targetItemSupplier$default = CloseTarget.DefaultImpls.getTargetItemSupplier$default(this, n().f13073k, key, null, 4, null)) == null || (u1Var = p().f9613h) == null || (openFolderFRView = u1Var.getOpenFolderFRView()) == null || (adapter = openFolderFRView.getAdapter()) == null) {
            return null;
        }
        return adapter.findCloseTarget(targetItemSupplier$default, new an.c(openFolderFRView.getCurrentPage(), openFolderFRView.getCurrentPage()));
    }

    public final void g() {
        OpenFolderFRView openFolderFRView;
        LogTagBuildersKt.info(this, "clearOpenFolder: " + n().d0());
        if (n().f13062c0 != -1) {
            f();
        }
        u1 u1Var = p().f9613h;
        if (u1Var != null && (openFolderFRView = u1Var.getOpenFolderFRView()) != null) {
            openFolderFRView.removeObservePageMoved(this);
        }
        p().d();
        clearHoneys();
        this.f9505p = null;
        hb.i0 i0VarN = n();
        i0VarN.X = null;
        i0VarN.u1(1.0f, false);
        if (i0VarN.P == 7) {
            Honey root = getRoot();
            gi.k.k(root, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot");
            HoneyPot.removeHoney$default((HoneyPot) root, this, false, 2, null);
        }
        n().C0(this.f9508s);
        this.f9508s = "4";
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final Context getContext() {
        ContextThemeWrapper contextThemeWrapper;
        return (!n().e0() || (contextThemeWrapper = this.f9505p) == null) ? super.getContext() : contextThemeWrapper;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final HoneyData getData() {
        cb.h hVar = n().H;
        if (hVar == null) {
            return getHoneyData();
        }
        Bundle bundle = new Bundle();
        bundle.putSerializable(SharedDataConstants.OPEN_FOLDER_TYPE, hVar.f4415i);
        return HoneyData.copy$default(getHoneyData(), 0, null, bundle, null, 11, null);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f9500k;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object h(bb.g gVar, List list, boolean z2, Continuation continuation) {
        a aVar;
        int iconSize;
        int iconSize2;
        Bitmap bitmap;
        if (continuation instanceof a) {
            aVar = (a) continuation;
            int i6 = aVar.f9266n;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                aVar.f9266n = i6 - Integer.MIN_VALUE;
            } else {
                aVar = new a(this, continuation);
            }
        } else {
            aVar = new a(this, continuation);
        }
        a aVar2 = aVar;
        Object obj = aVar2.f9264l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = aVar2.f9266n;
        if (i10 == 0) {
            uh.a.l0(obj);
            FolderItem folderItem = gVar.f3689h;
            if (folderItem != null) {
                iconSize = n().S().getIconSize();
                iconSize2 = gVar.f3688e.getIconStyle().getIconSize();
                x0.h value = folderItem.getSupplier().getValue();
                gi.k.k(value, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier");
                int i11 = n().f13085q;
                Bitmap bitmapCreateBg = ((FolderIconSupplier) value).createBg(n().S().getColoredBg(getContext(), i11), getContext(), i11, iconSize);
                aVar2.f9259e = this;
                aVar2.f9260h = gVar;
                aVar2.f9261i = bitmapCreateBg;
                aVar2.f9262j = iconSize;
                aVar2.f9263k = iconSize2;
                aVar2.f9266n = 1;
                Object objJ = j(gVar, bitmapCreateBg, list, z2, aVar2);
                if (objJ == coroutine_suspended) {
                    return coroutine_suspended;
                }
                obj = objJ;
                bitmap = bitmapCreateBg;
            }
            return mm.n.f17980a;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        int i12 = aVar2.f9263k;
        int i13 = aVar2.f9262j;
        bitmap = aVar2.f9261i;
        bb.g gVar2 = aVar2.f9260h;
        o0 o0Var = aVar2.f9259e;
        uh.a.l0(obj);
        iconSize2 = i12;
        iconSize = i13;
        gVar = gVar2;
        this = o0Var;
        if (((Boolean) obj).booleanValue()) {
            Resources resources = this.getContext().getResources();
            gi.k.l(resources, "context.resources");
            BitmapDrawable bitmapDrawable = new BitmapDrawable(resources, bitmap);
            gVar.f3688e.getFolderBackground().setDrawable(bitmapDrawable);
            if (this.n().u0()) {
                this.q().w.put(Integer.valueOf(this.getHoneyData().getId()), bitmapDrawable);
            }
        }
        String strM = android.support.v4.media.e.m("iconStyle: ", iconSize2, " folderStyle: ", iconSize);
        int density = bitmap.getDensity();
        String strD0 = this.n().d0();
        StringBuilder sbL = i4.e.l("createBitmap density: ", density, " ", strM, " ");
        sbL.append(strD0);
        LogTagBuildersKt.info(this, sbL.toString());
        return mm.n.f17980a;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void handleActivityResult(ActivityResultInfo activityResultInfo) {
        FolderItem folderItem;
        gi.k.m(activityResultInfo, "activityResultInfo");
        int requestCode = activityResultInfo.getRequestCode();
        int i6 = 1;
        int i10 = 0;
        if (requestCode != 2) {
            switch (requestCode) {
                case 122:
                case 123:
                    j8.m0 m0VarM = m();
                    bb.g gVar = this.f9503n;
                    g gVar2 = new g(this, i10);
                    hb.i0 i0Var = (hb.i0) m0VarM.f15040k;
                    if (i0Var.f13070i0) {
                        boolean z2 = i0Var.f13072j0;
                        if (activityResultInfo.getResultCode() == -1) {
                            i0Var.f13072j0 = activityResultInfo.getRequestCode() == 122;
                        }
                        boolean z3 = i0Var.f13072j0;
                        Object obj = m0VarM.f15041l;
                        if (z2 != z3) {
                            if (gVar != null) {
                                FolderItem folderItem2 = gVar.f3689h;
                                MutableLiveData<Boolean> mutableLiveDataIsLocked = folderItem2 != null ? folderItem2.isLocked() : null;
                                if (mutableLiveDataIsLocked != null) {
                                    mutableLiveDataIsLocked.setValue(Boolean.valueOf(i0Var.f13072j0));
                                }
                                j8.m0.h(gVar, i0Var.f13072j0, gVar2);
                            }
                            i0Var.f13074k0 = false;
                            boolean z9 = i0Var.f13072j0;
                            ObservableArrayList observableArrayList = i0Var.f13073k;
                            Context context = m0VarM.f15036e;
                            Object obj2 = m0VarM.f15039j;
                            if (z9) {
                                LockOperator lockOperator = (LockOperator) obj2;
                                ArrayList arrayList = new ArrayList(cn.n.u0(observableArrayList, 10));
                                Iterator<T> it = observableArrayList.iterator();
                                while (it.hasNext()) {
                                    String packageName = ((cb.n) it.next()).c().getPackageName();
                                    gi.k.l(packageName, "it.getComponentName().packageName");
                                    arrayList.add(packageName);
                                }
                                lockOperator.lockFolderChildren(arrayList);
                                FolderSharedViewModel folderSharedViewModel = (FolderSharedViewModel) obj;
                                int i11 = i0Var.f13069i;
                                boolean zP0 = i0Var.P0();
                                String str = (String) i0Var.f13095v.getValue();
                                ArrayList arrayList2 = new ArrayList(cn.n.u0(observableArrayList, 10));
                                Iterator<T> it2 = observableArrayList.iterator();
                                while (it2.hasNext()) {
                                    arrayList2.add(((cb.n) it2.next()).c());
                                }
                                folderSharedViewModel.getClass();
                                gi.k.m(context, "context");
                                folderSharedViewModel.a(i11, str, arrayList2);
                                SharedPreferences sharedPreferences = context.getSharedPreferences("locked_folder_records", 0);
                                String strF = folderSharedViewModel.f(zP0);
                                String string = sharedPreferences.getString(strF, "");
                                if (string != null && !dn.n.D0(string, new String[]{","}).contains(String.valueOf(i11))) {
                                    Object objValueOf = (string.length() != 0 ? 0 : 1) != 0 ? Integer.valueOf(i11) : android.support.v4.media.e.l(",", i11);
                                    SharedPreferences.Editor editorEdit = sharedPreferences.edit();
                                    LogTagBuildersKt.info(folderSharedViewModel, "addFolderLockPref update: " + string + objValueOf + " added: " + i11 + " " + strF);
                                    StringBuilder sb2 = new StringBuilder();
                                    sb2.append(string);
                                    sb2.append(objValueOf);
                                    editorEdit.putString(strF, sb2.toString());
                                    editorEdit.apply();
                                }
                            } else {
                                LockOperator lockOperator2 = (LockOperator) obj2;
                                ArrayList arrayList3 = new ArrayList(cn.n.u0(observableArrayList, 10));
                                Iterator<T> it3 = observableArrayList.iterator();
                                while (it3.hasNext()) {
                                    String packageName2 = ((cb.n) it3.next()).c().getPackageName();
                                    gi.k.l(packageName2, "it.getComponentName().packageName");
                                    arrayList3.add(packageName2);
                                }
                                lockOperator2.unLockFolderChildren(arrayList3);
                                ((FolderSharedViewModel) obj).d(context, i0Var.f13069i, i0Var.P0());
                                lockOperator2.removeTemporaryUnlocked(i0Var.f13069i);
                            }
                            LogTagBuildersKt.info(i0Var, "locked: " + i0Var.f13072j0 + " " + i0Var.d0());
                        }
                        i0Var.f13070i0 = false;
                        ((FolderSharedViewModel) obj).f6838u = -1;
                    }
                    break;
                case 124:
                    j8.m0 m0VarM2 = m();
                    bb.g gVar3 = this.f9503n;
                    g gVar4 = new g(this, i6);
                    h hVar = new h(this, i10);
                    hb.i0 i0Var2 = (hb.i0) m0VarM2.f15040k;
                    if (i0Var2.f13070i0) {
                        if (activityResultInfo.getResultCode() == -1) {
                            hVar.mo181invoke();
                            i0Var2.f13074k0 = true;
                            ((LockOperator) m0VarM2.f15039j).addTemporaryUnlocked(i0Var2.f13069i);
                            j8.m0.h(gVar3, false, gVar4);
                        }
                        i0Var2.f13070i0 = false;
                        ((FolderSharedViewModel) m0VarM2.f15041l).f6838u = -1;
                    }
                    break;
                case 125:
                    j8.m0 m0VarM3 = m();
                    hb.i0 i0Var3 = (hb.i0) m0VarM3.f15040k;
                    if (i0Var3.f13070i0) {
                        if (activityResultInfo.getResultCode() == -1) {
                            LockOperator lockOperator3 = (LockOperator) m0VarM3.f15039j;
                            ObservableArrayList observableArrayList2 = i0Var3.f13073k;
                            ArrayList arrayList4 = new ArrayList(cn.n.u0(observableArrayList2, 10));
                            Iterator<T> it4 = observableArrayList2.iterator();
                            while (it4.hasNext()) {
                                String packageName3 = ((cb.n) it4.next()).c().getPackageName();
                                gi.k.l(packageName3, "it.getComponentName().packageName");
                                arrayList4.add(packageName3);
                            }
                            lockOperator3.lockFolderChildren(arrayList4);
                        }
                        m0VarM3.a();
                        i0Var3.f13070i0 = false;
                        ((FolderSharedViewModel) m0VarM3.f15041l).f6838u = -1;
                    }
                    break;
                case 126:
                    j8.m0 m0VarM4 = m();
                    bb.g gVar5 = this.f9503n;
                    hb.i0 i0Var4 = (hb.i0) m0VarM4.f15040k;
                    if (i0Var4.f13070i0) {
                        int resultCode = activityResultInfo.getResultCode();
                        Object obj3 = m0VarM4.f15041l;
                        if (resultCode == -1 && gVar5 != null && (folderItem = gVar5.f3689h) != null) {
                            BuildersKt__Builders_commonKt.launch$default((CoroutineScope) m0VarM4.f15037h, null, null, new a1(i0Var4, folderItem, null), 3, null);
                            LockOperator lockOperator4 = (LockOperator) m0VarM4.f15039j;
                            ObservableArrayList observableArrayList3 = i0Var4.f13073k;
                            ArrayList arrayList5 = new ArrayList(cn.n.u0(observableArrayList3, 10));
                            Iterator<T> it5 = observableArrayList3.iterator();
                            while (it5.hasNext()) {
                                String packageName4 = ((cb.n) it5.next()).c().getPackageName();
                                gi.k.l(packageName4, "it.getComponentName().packageName");
                                arrayList5.add(packageName4);
                            }
                            lockOperator4.unLockFolderChildren(arrayList5);
                            ((FolderSharedViewModel) obj3).d(m0VarM4.f15036e, i0Var4.f13069i, i0Var4.P0());
                            lockOperator4.removeTemporaryUnlocked(i0Var4.f13069i);
                        }
                        i0Var4.f13070i0 = false;
                        ((FolderSharedViewModel) obj3).f6838u = -1;
                    }
                    break;
            }
        } else if (p().i() && n().f13066g0 != null) {
            hb.i0 i0VarN = n();
            i0VarN.getClass();
            if (activityResultInfo.getResultCode() == -1) {
                ShortcutItem shortcutItemC = i0VarN.Z().c(activityResultInfo.getData(), i0VarN.f13066g0);
                if (shortcutItemC != null) {
                    PendingItem pendingItem = i0VarN.f13066g0;
                    cb.n nVarL = i0VarN.l(pendingItem != null ? pendingItem.getRank() : i0VarN.f13073k.size(), shortcutItemC, i0VarN.P0(), true);
                    if (nVarL != null) {
                        i0VarN.e(nVarL, true);
                        i0VarN.m1(nVarL.e(), true);
                        i0VarN.X0(nVarL);
                        i0VarN.Y0(false);
                        i0VarN.f13066g0 = null;
                    }
                }
            } else {
                i0VarN.f13066g0 = null;
            }
        }
        LogTagBuildersKt.info(this, "handleActivityResult: " + activityResultInfo + " " + n().d0());
    }

    public final FolderIconInfo i(cb.n nVar, boolean z2) {
        IconItem iconItemD = nVar.d();
        if (iconItemD.getIconBySoftwareConfig() == null && iconItemD.getIcon().getValue() == null) {
            LogTagBuildersKt.info(this, iconItemD + " bitmap null: " + n().d0());
        }
        IconState value = iconItemD.getIconState().getValue();
        boolean z3 = false;
        boolean z9 = value != null && value.needToShowGrayIcon();
        if (z9) {
            LogTagBuildersKt.info(this, iconItemD + " gray icon: " + n().d0());
        }
        IconState value2 = iconItemD.getIconState().getValue();
        if (value2 != null && value2.needToShowRestoredIcon()) {
            z3 = true;
        }
        if (z3) {
            LogTagBuildersKt.info(this, iconItemD + " restored icon: " + n().d0());
        }
        Object iconBySoftwareConfig = iconItemD.getIconBySoftwareConfig();
        if (iconBySoftwareConfig == null) {
            iconBySoftwareConfig = iconItemD.getIcon().getValue();
        }
        return new FolderIconInfo(iconBySoftwareConfig, FolderIconSupplier.Companion.getChildPosition(n().S().getIconSize(), nVar.e(), z2, true), z9, z3);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    public final Object j(bb.g gVar, Bitmap bitmap, List list, boolean z2, Continuation continuation) {
        c cVar;
        o0 o0Var;
        MutableLiveData<x0.h> supplier;
        if (continuation instanceof c) {
            cVar = (c) continuation;
            int i6 = cVar.f9300j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                cVar.f9300j = i6 - Integer.MIN_VALUE;
            } else {
                cVar = new c(this, continuation);
            }
        } else {
            cVar = new c(this, continuation);
        }
        c cVar2 = cVar;
        Object obj = cVar2.f9298h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = cVar2.f9300j;
        if (i10 == 0) {
            uh.a.l0(obj);
            FolderItem folderItem = gVar.f3689h;
            x0.h value = (folderItem == null || (supplier = folderItem.getSupplier()) == null) ? null : supplier.getValue();
            FolderIconSupplier folderIconSupplier = value instanceof FolderIconSupplier ? (FolderIconSupplier) value : null;
            if (folderIconSupplier == null) {
                LogTagBuildersKt.info(this, "skip createIconWithBg, supplier is null");
                return Boxing.boxBoolean(false);
            }
            if (z2) {
                Job job = n().f13092t0;
                if ((job == null || job.isActive()) ? false : true) {
                    LogTagBuildersKt.info(folderIconSupplier, "skip createIconWithBg, updateIconJob is not active");
                    return Boxing.boxBoolean(false);
                }
            }
            TraceUtils.INSTANCE.setTag("Folder> createIconWithBg", new r9.p(folderIconSupplier, bitmap, list, this, 6));
            folderIconSupplier.setDrawOnlyIcon(false);
            Drawable drawable = folderIconSupplier.get();
            if (drawable != null) {
                MainCoroutineDispatcher immediate = Dispatchers.getMain().getImmediate();
                d dVar = new d(folderIconSupplier, z2, this, gVar, drawable, null);
                cVar2.f9297e = this;
                cVar2.f9300j = 1;
                if (BuildersKt.withContext(immediate, dVar, cVar2) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            o0Var = this;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            o0Var = cVar2.f9297e;
            uh.a.l0(obj);
        }
        o0Var.n().f13092t0 = null;
        return Boxing.boxBoolean(true);
    }

    public final void k(HoneyState honeyState) {
        FolderItem folderItem;
        MutableLiveData<x0.h> supplier;
        FolderItem folderItem2;
        MutableLiveData<x0.h> supplier2;
        u1 u1Var;
        bb.i iVar;
        OpenFolderCellLayout openFolderCellLayout;
        IconStyle iconStyle;
        boolean z2;
        u1 u1Var2;
        IconView firstIconView;
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter;
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter2;
        View container;
        MutableSharedFlow event;
        Flow flowOnEach;
        View container2;
        MutableSharedFlow event2;
        Flow flowOnEach2;
        OpenFolderFRView openFolderFRViewH;
        FolderIconView folderIconView;
        OpenFolderFRView openFolderFRViewH2;
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter3;
        gi.k.m(honeyState, "honeyState");
        hb.i0 i0VarN = n();
        if (!i0VarN.b0() && (openFolderFRViewH2 = p().h()) != null && (adapter3 = openFolderFRViewH2.getAdapter()) != null) {
            int itemCount = adapter3.getItemCount();
            for (int i6 = 2; i6 < itemCount; i6++) {
                e2 e2VarE = openFolderFRViewH2.getViewHolder(i6);
                if (e2VarE != null) {
                    bb.i iVar2 = e2VarE.f9355e;
                    LogTagBuildersKt.info(openFolderFRViewH2, "loadRemainHolderItems position: " + i6 + " childCount: " + iVar2.f3692e.getChildCount());
                    if (iVar2.f3692e.getChildCount() == 0) {
                        adapter3.addRemainHolderItems(e2VarE, i6);
                    }
                }
            }
        }
        i0VarN.B0();
        i0VarN.o(true);
        bb.g gVar = this.f9503n;
        if (((gVar == null || (folderIconView = gVar.f3688e) == null || folderIconView.isInTouchMode()) ? false : true) && (openFolderFRViewH = p().h()) != null) {
            openFolderFRViewH.requestFocus();
        }
        p().b(getContext(), getAccessibilityUtils(), true);
        u1 u1Var3 = p().f9613h;
        HoneySharedData honeySharedData = this.f9497h;
        if (u1Var3 != null && (container2 = u1Var3.getContainer()) != null && (event2 = HoneySharedDataKt.getEvent(honeySharedData, "OpenQuickOption")) != null && (flowOnEach2 = FlowKt.onEach(event2, new d0(this, null))) != null) {
            FlowKt.launchIn(flowOnEach2, ViewExtensionKt.getViewScope(container2));
        }
        u1 u1Var4 = p().f9613h;
        if (u1Var4 != null && (container = u1Var4.getContainer()) != null && (event = HoneySharedDataKt.getEvent(honeySharedData, "CloseQuickOption")) != null && (flowOnEach = FlowKt.onEach(event, new w(this, null))) != null) {
            FlowKt.launchIn(flowOnEach, ViewExtensionKt.getViewScope(container));
        }
        w2 w2VarP = p();
        AccessibilityUtils accessibilityUtils = getAccessibilityUtils();
        gi.k.m(accessibilityUtils, "accessibilityUtils");
        if (accessibilityUtils.isScreenReaderEnabled()) {
            LogTagBuildersKt.info(w2VarP, "updateFolderAccessibility, state=" + honeyState);
            if (honeyState instanceof OpenFolderMode) {
                OpenFolderFRView openFolderFRViewH3 = w2VarP.h();
                if (openFolderFRViewH3 != null && (adapter2 = openFolderFRViewH3.getAdapter()) != null) {
                    adapter2.updatePageAccessibility(2);
                }
                OpenFolderFRView openFolderFRViewH4 = w2VarP.h();
                if (openFolderFRViewH4 != null && (adapter = openFolderFRViewH4.getAdapter()) != null) {
                    adapter.updateItemAccessibility(1);
                }
            }
        }
        w2 w2VarP2 = p();
        hb.i0 i0Var = w2VarP2.f9615j;
        if (i0Var == null) {
            gi.k.Z("folderViewModel");
            throw null;
        }
        cb.h hVar = i0Var.H;
        if (hVar != null && (iconStyle = i0Var.I) != null) {
            hb.i0 i0Var2 = w2VarP2.f9615j;
            if (i0Var2 == null) {
                gi.k.Z("folderViewModel");
                throw null;
            }
            Point point = new Point(i0Var2.E, i0Var2.F);
            cb.g gVar2 = hVar.f4414h;
            if (!gVar2.f4412i.contains(point)) {
                List list = gVar2.f4412i;
                if (!(list instanceof Collection) || !list.isEmpty()) {
                    Iterator it = list.iterator();
                    while (true) {
                        if (!it.hasNext()) {
                            z2 = false;
                            break;
                        }
                        Point point2 = (Point) it.next();
                        if (point2.x < point.x || point2.y < point.y) {
                            z2 = true;
                            break;
                        }
                    }
                } else {
                    z2 = false;
                    break;
                }
                if (z2 && (u1Var2 = w2VarP2.f9613h) != null && (firstIconView = u1Var2.getFirstIconView()) != null && firstIconView.getIconStyle().getIconSize() != iconStyle.getIconSize()) {
                    hb.i0 i0Var3 = w2VarP2.f9615j;
                    if (i0Var3 == null) {
                        gi.k.Z("folderViewModel");
                        throw null;
                    }
                    int iconSize = firstIconView.getIconStyle().getIconSize();
                    IconStyle iconStyle2 = i0Var3.I;
                    if (iconStyle2 != null) {
                        iconStyle2.setIconSize(iconSize);
                    }
                    Iterator<T> it2 = i0Var3.f13071j.iterator();
                    while (it2.hasNext()) {
                        IconStyle value = ((cb.n) it2.next()).d().getStyle().getValue();
                        if (value != null) {
                            value.setIconSize(iconSize);
                        }
                    }
                    LogTagBuildersKt.info(w2VarP2, "setAdjustedIconStyle " + firstIconView.getIconStyle().getIconSize());
                }
            }
        }
        if (i0VarN.N0() && (u1Var = p().f9613h) != null) {
            FastRecyclerView frView = u1Var.getFrView();
            androidx.recyclerview.widget.t2 viewHolder = frView != null ? frView.getViewHolder(0) : null;
            e2 e2Var = viewHolder instanceof e2 ? (e2) viewHolder : null;
            if (e2Var != null && (iVar = e2Var.f9355e) != null && (openFolderCellLayout = iVar.f3692e) != null) {
                openFolderCellLayout.d(true);
            }
        }
        bb.g gVar3 = this.f9503n;
        x0.h value2 = (gVar3 == null || (folderItem2 = gVar3.f3689h) == null || (supplier2 = folderItem2.getSupplier()) == null) ? null : supplier2.getValue();
        FolderIconSupplier folderIconSupplier = value2 instanceof FolderIconSupplier ? (FolderIconSupplier) value2 : null;
        if (folderIconSupplier != null && folderIconSupplier.getDrawOnlyIcon()) {
            LogTagBuildersKt.info(this, "doOnOpenFolderStateEnd drawOnlyIcon " + n().d0());
            bb.g gVar4 = this.f9503n;
            x0.h value3 = (gVar4 == null || (folderItem = gVar4.f3689h) == null || (supplier = folderItem.getSupplier()) == null) ? null : supplier.getValue();
            FolderIconSupplier folderIconSupplier2 = value3 instanceof FolderIconSupplier ? (FolderIconSupplier) value3 : null;
            if (folderIconSupplier2 != null) {
                folderIconSupplier2.setDrawOnlyIcon(false);
            }
        }
        LogTagBuildersKt.info(this, getRoot().getView() + " " + n().d0());
    }

    /* JADX WARN: Code duplicated, block: B:26:0x008f  */
    /* JADX WARN: Code duplicated, block: B:28:0x00c1 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:29:0x00c2  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:29:0x00c2 -> B:30:0x00c7). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object l(java.util.Map r13, boolean r14, kotlin.coroutines.Continuation r15) {
        /*
            Method dump skipped, instruction units count: 212
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: eb.o0.l(java.util.Map, boolean, kotlin.coroutines.Continuation):java.lang.Object");
    }

    @Override // com.honeyspace.sdk.ItemSearchable
    public final void locateApp(IconItem iconItem) {
        if (iconItem != null) {
            LogTagBuildersKt.info(this, "locateApp item: " + iconItem + " " + n().d0());
            cb.n nVarY = n().y(iconItem);
            if (nVarY != null) {
                BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new k(this, nVarY, null), 3, null);
            }
        }
    }

    public final j8.m0 m() {
        j8.m0 m0Var = this.f9507r;
        if (m0Var != null) {
            return m0Var;
        }
        gi.k.Z("folderLockOperator");
        throw null;
    }

    public abstract hb.i0 n();

    /* JADX WARN: Code duplicated, block: B:47:0x00f8  */
    /* JADX WARN: Code duplicated, block: B:49:0x0115  */
    /* JADX WARN: Code duplicated, block: B:50:0x0119  */
    /* JADX WARN: Code duplicated, block: B:52:0x011d  */
    /* JADX WARN: Instruction removed from duplicated block: B:47:0x00f8, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:52:0x011d, please report this as an issue */
    public IconStyle o(bb.g gVar) {
        WhiteBgColorUpdater whiteBgColorUpdater;
        cb.i iVar;
        IconStyle iconStyle = gVar.f3688e.getIconStyle();
        IconStyle iconStyleCopy = iconStyle.copy((32766 & 1) != 0 ? iconStyle.iconSize : 0, (32766 & 2) != 0 ? iconStyle.hideLabel : false, (32766 & 4) != 0 ? iconStyle.orientation : 0, (32766 & 8) != 0 ? iconStyle.maxLine : 0, (32766 & 16) != 0 ? iconStyle.textColor : 0, (32766 & 32) != 0 ? iconStyle.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle.hideBadge : false, (32766 & 256) != 0 ? iconStyle.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle.applyThemeLabel : false);
        iconStyleCopy.setHideLabel(false);
        hb.i0 i0VarN = n();
        cb.h hVar = i0VarN.H;
        iconStyleCopy.setIconPadding(new Point((hVar == null || (iVar = hVar.f4426t) == null) ? 0 : iVar.e(), 0));
        if (i0VarN.S().isDefaultTheme() || !i0VarN.S().getHasIconTitleBg()) {
            boolean zQ0 = i0VarN.q0();
            int i6 = TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR;
            if (zQ0) {
                if (i0VarN.D()) {
                    i6 = -1;
                }
                iconStyleCopy.setTextColor(i6);
            } else if (i0VarN.S().isNightModeTheme()) {
                LogTagBuildersKt.info(i0VarN, "set white Color " + n().d0());
                iconStyleCopy.setTextColor(-1);
            } else if (i0VarN.K0() || i0VarN.r0()) {
                LogTagBuildersKt.info(i0VarN, "set black Color " + n().d0());
                iconStyleCopy.setTextColor(TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR);
            } else {
                cb.h hVar2 = i0VarN.H;
                if (hVar2 != null && hVar2.f4424r) {
                    LogTagBuildersKt.info(i0VarN, "set black Color " + n().d0());
                    iconStyleCopy.setTextColor(TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR);
                } else if (i0VarN.S().isDefaultTheme()) {
                    WhiteBgColorUpdater whiteBgColorUpdater2 = this.whiteBgColorUpdater;
                    if (whiteBgColorUpdater2 == null) {
                        gi.k.Z("whiteBgColorUpdater");
                        throw null;
                    }
                    if (whiteBgColorUpdater2.getDarkFont().getValue().booleanValue()) {
                        LogTagBuildersKt.info(i0VarN, "set dark font Color " + n().d0());
                        whiteBgColorUpdater = this.whiteBgColorUpdater;
                        if (whiteBgColorUpdater != null) {
                            gi.k.Z("whiteBgColorUpdater");
                            throw null;
                        }
                        whiteBgColorUpdater.changeWhiteBgTextColor(iconStyleCopy, 0);
                    }
                } else {
                    LogTagBuildersKt.info(i0VarN, "set dark font Color " + n().d0());
                    whiteBgColorUpdater = this.whiteBgColorUpdater;
                    if (whiteBgColorUpdater != null) {
                        gi.k.Z("whiteBgColorUpdater");
                        throw null;
                    }
                    whiteBgColorUpdater.changeWhiteBgTextColor(iconStyleCopy, 0);
                }
            }
        } else {
            LogTagBuildersKt.info(i0VarN, "set title bg Color " + n().d0());
            WhiteBgColorUpdater whiteBgColorUpdater3 = this.whiteBgColorUpdater;
            if (whiteBgColorUpdater3 == null) {
                gi.k.Z("whiteBgColorUpdater");
                throw null;
            }
            whiteBgColorUpdater3.changeWhiteBgTextColor(iconStyleCopy, 1);
        }
        return iconStyleCopy;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onDataChanged(um.a aVar) {
        LogTagBuildersKt.info(this, "onDataChanged: " + n().d0());
        if (!((Boolean) n().f13077m.getValue()).booleanValue()) {
            n().f13079n = new a2.c(19, this, aVar);
            n().U0(n().f13069i, true, false);
            return;
        }
        LogTagBuildersKt.info(this, "onDataChanged loading: " + n().d0());
        if (aVar != null) {
            aVar.mo181invoke();
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public void onDestroy() {
        TraceUtils.INSTANCE.setTag("folderpot onDestroy", new q(this));
    }

    @Override // com.honeyspace.sdk.KeyEventActionReceiver
    public final void onHomeKeyClick() {
        hb.i0 i0VarN = n();
        if (i0VarN.f13072j0 && i0VarN.f13070i0) {
            i0VarN.f13070i0 = false;
            q().f6838u = -1;
        }
        if (p().i() && i0VarN.N0()) {
            LogTagBuildersKt.info(i0VarN, "home key clicked while open folder dragging " + i0VarN.d0());
            DragInfo dragInfo = i0VarN.X;
            if (dragInfo != null) {
                hb.i0 i0VarN2 = n();
                List<DragItem> dragItems = dragInfo.getDragItems();
                ArrayList arrayList = new ArrayList(cn.n.u0(dragItems, 10));
                Iterator<T> it = dragItems.iterator();
                while (it.hasNext()) {
                    arrayList.add(((DragItem) it.next()).getItem());
                }
                i0VarN2.w(arrayList);
            }
        }
    }

    @Override // com.honeyspace.sdk.KeyEventActionReceiver
    public final void onSearchKeyClick() {
        KeyEventActionReceiver.DefaultImpls.onSearchKeyClick(this);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onUiModeUpdated() {
        TraceUtils.INSTANCE.setTag("Folder> onUiModeUpdated", new h(this, 2));
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void onViewCreated() {
        super.onViewCreated();
        observeUiLifecycle(new UiLifecycleObserver() { // from class: com.honeyspace.ui.honeypots.folder.presentation.AbsFolderPot$onViewCreated$1
            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onPause(LifecycleOwner lifecycleOwner) {
                k.m(lifecycleOwner, "owner");
                super.onPause(lifecycleOwner);
                this.f6780e.f();
            }
        });
        LogTagBuildersKt.info(this, "onViewCreated " + n().d0());
    }

    public final w2 p() {
        w2 w2Var = this.openFolderStore;
        if (w2Var != null) {
            return w2Var;
        }
        gi.k.Z("openFolderStore");
        throw null;
    }

    public final FolderSharedViewModel q() {
        return (FolderSharedViewModel) this.f9501l.getValue();
    }

    public final SpaceSharedViewModel r() {
        return (SpaceSharedViewModel) this.f9502m.getValue();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void refresh(int i6) {
        n().h1(i6);
    }

    @Override // com.honeyspace.sdk.ItemSearchable
    public final void resetLocatedApp() {
        ItemSearchable.DefaultImpls.resetLocatedApp(this);
    }

    public final void s() {
        hb.i0 i0VarN = n();
        FolderSharedViewModel folderSharedViewModelQ = q();
        Context context = getContext();
        int i6 = i0VarN.f13069i;
        boolean zP0 = i0VarN.P0();
        folderSharedViewModelQ.getClass();
        gi.k.m(context, "context");
        boolean z2 = false;
        String string = context.getSharedPreferences("locked_folder_records", 0).getString(folderSharedViewModelQ.f(zP0), "");
        if ((string != null ? dn.n.D0(string, new String[]{","}).contains(String.valueOf(i6)) : false) && i0VarN.c0()) {
            z2 = true;
        }
        i0VarN.f13072j0 = z2;
    }

    public final String toString() {
        return android.support.v4.media.e.l("Folder ", getHoneyData().getId());
    }

    public final boolean u() {
        if (n().e0()) {
            return false;
        }
        int i6 = n().P;
        if (i6 != 0) {
            if (i6 == 1) {
                return getHoneyScreenManager().getCurrentHoneyScreen() != HoneyScreen.Name.APPS;
            }
            if (i6 != 2) {
                return false;
            }
        }
        return getHoneyScreenManager().getCurrentHoneyScreen() != HoneyScreen.Name.HOME;
    }

    public void v(boolean z2) {
        LogTagBuildersKt.info(this, "onItemRefreshed " + n().d0());
        Job job = n().f13092t0;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        n().f13092t0 = null;
        y();
        bb.g gVar = this.f9503n;
        if (gVar != null) {
            D(this, gVar.f3689h, z2, 2);
            FolderItem folderItem = gVar.f3689h;
            if (folderItem != null) {
                BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new l0(folderItem, null), 3, null);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void w(int i6, HoneyState honeyState, boolean z2, boolean z3) {
        u1 u1Var;
        hb.i0 i0VarN = n();
        if (p().i() || ((Boolean) i0VarN.f13077m.getValue()).booleanValue() || i0VarN.N) {
            LogTagBuildersKt.info(this, "skip open folder reason: " + p().i() + " " + i0VarN.f13077m.getValue() + " " + i0VarN.N + " " + i0VarN.d0());
            return;
        }
        LogTagBuildersKt.info(this, "open folder pageRank: " + i6 + " " + i0VarN.d0());
        if (i0VarN.e0()) {
            Context context = getContext();
            Object obj = n0.g.f17990a;
            Object objB = o0.c.b(context, DisplayManager.class);
            if (objB == null) {
                throw new IllegalStateException(android.support.v4.media.e.r("Cannot find system service ", kotlin.jvm.internal.a0.a(DisplayManager.class).b(), ".").toString());
            }
            Display display = ((DisplayManager) objB).getDisplay(0);
            gi.k.l(display, "displayManager.getDisplay(Display.DEFAULT_DISPLAY)");
            this.f9505p = new ContextThemeWrapper(getContext().createWindowContext(display, (n().P == 4 || !Settings.canDrawOverlays(getContext())) ? 2226 : 2038, null), 2132018057);
            p().f9620o = new i1.a(10, this, i0VarN);
        }
        FolderSharedViewModel folderSharedViewModelQ = q();
        cb.g gVarE = folderSharedViewModelQ.e(getContext());
        Context context2 = getContext();
        gi.k.m(gVarE, EternalContract.EXTRA_DEVICE_TYPE);
        i0VarN.x1(context2, gVarE, (gVarE == cb.g.TABLET || gVarE == cb.g.DEX || folderSharedViewModelQ.f6841y) ? FolderType.PopupType.INSTANCE : FolderType.FullType.INSTANCE);
        w2 w2VarP = p();
        hb.i0 i0VarN2 = n();
        o2 o2Var = this.openFolderFactory;
        if (o2Var == null) {
            gi.k.Z("openFolderFactory");
            throw null;
        }
        gi.k.m(i0VarN2, "folderViewModel");
        HoneySharedData honeySharedData = this.f9497h;
        gi.k.m(honeySharedData, "honeySharedData");
        w2VarP.f9615j = i0VarN2;
        w2VarP.f9616k = o2Var;
        w2VarP.f9617l = honeySharedData;
        Context context3 = getContext();
        LayoutInflater layoutInflater = getLayoutInflater();
        AccessibilityUtils accessibilityUtils = getAccessibilityUtils();
        bb.g gVar = this.f9503n;
        FolderItem folderItem = gVar != null ? gVar.f3689h : null;
        FolderIconView folderIconView = gVar != null ? gVar.f3688e : null;
        Honey root = getRoot();
        gi.k.k(root, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot");
        View rootView = ((HoneyPot) root).getRootView();
        gi.k.k(rootView, "null cannot be cast to non-null type android.view.ViewGroup");
        w2VarP.j(context3, layoutInflater, this, accessibilityUtils, i6, folderItem, folderIconView, (ViewGroup) rootView);
        bb.g gVar2 = this.f9503n;
        if (gVar2 != null) {
            n().I = o(gVar2);
            OpenFolderFRView openFolderFRViewH = w2VarP.h();
            if (openFolderFRViewH != null) {
                z(openFolderFRViewH, i6, z3);
            }
        }
        if (!i0VarN.e0()) {
            bb.g gVar3 = this.f9503n;
            if (gVar3 != null) {
                w2 w2VarP2 = p();
                Context context4 = getContext();
                Honey root2 = getRoot();
                gi.k.k(root2, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot");
                View rootView2 = ((HoneyPot) root2).getRootView();
                gi.k.k(rootView2, "null cannot be cast to non-null type android.view.ViewGroup");
                FolderIconView folderIconView2 = gVar3.f3688e;
                gi.k.l(folderIconView2, "icon.folderIconView");
                w2VarP2.f(context4, (ViewGroup) rootView2, folderIconView2);
            }
            n().p1(false);
            if (!this.f9496e.isDexSpace() || n().P0()) {
                n().v0(honeyState, z2);
            } else {
                AppScreen.OpenPopupFolder openPopupFolder = AppScreen.OpenPopupFolder.INSTANCE;
                Honey.DefaultImpls.doOnStateChangeStart$default(this, openPopupFolder, 350L, false, 4, null);
                q().f6833p = AppScreen.OpenFolder.INSTANCE;
                changeState(openPopupFolder, 1.0f);
                doOnStateChangeEnd(openPopupFolder);
                q().c();
            }
        }
        hb.i0 i0VarN3 = n();
        if (!(i0VarN3.k0().isHomeOnlySpace() && i0VarN3.P0() && (i0VarN3.f13087r & 2) != 0) || getContext().getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).getBoolean("work_folder_edu_work", false) || (u1Var = p().f9613h) == null) {
            return;
        }
        WorkProfileStringCache workProfileStringCache = this.workProfileStringCache;
        if (workProfileStringCache == null) {
            gi.k.Z("workProfileStringCache");
            throw null;
        }
        u1Var.setEducationWork(workProfileStringCache);
        getContext().getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit().putBoolean("work_folder_edu_work", true).apply();
    }

    public final void y() {
        Map<IconItem, Integer> children;
        Map<IconItem, Integer> children2;
        bb.g gVar = this.f9503n;
        if (gVar != null) {
            LogTagBuildersKt.info(this, "resetItemChildren: " + n().d0());
            synchronized (n().f13073k) {
                FolderItem folderItem = gVar.f3689h;
                if (folderItem != null && (children2 = folderItem.getChildren()) != null) {
                    children2.clear();
                }
                hb.i0 i0VarN = n();
                for (cb.n nVar : i0VarN.i0(i0VarN.f13071j)) {
                    FolderItem folderItem2 = gVar.f3689h;
                    if (folderItem2 != null && (children = folderItem2.getChildren()) != null) {
                        children.put(nVar.d(), Integer.valueOf(nVar.e()));
                    }
                    LogTagBuildersKt.info(this, "resetItemChildren put: " + nVar.d());
                }
                if (n().f13072j0) {
                    m().a();
                }
            }
        }
    }

    public final void z(OpenFolderFRView openFolderFRView, int i6, boolean z2) {
        hb.i0 i0VarN = n();
        FastRecyclerViewModel frViewModel = openFolderFRView.getFrViewModel();
        QuickOptionUtil quickOptionUtil = this.quickOptionUtil;
        if (quickOptionUtil == null) {
            gi.k.Z("quickOptionUtil");
            throw null;
        }
        ShortcutDataSource shortcutDataSource = this.shortcutDataSource;
        if (shortcutDataSource == null) {
            gi.k.Z("shortcutDataSource");
            throw null;
        }
        HoneySystemSource honeySystemSource = this.honeySystemSource;
        if (honeySystemSource == null) {
            gi.k.Z("honeySystemSource");
            throw null;
        }
        HoneySharedData honeySharedData = this.f9497h;
        Context context = getContext();
        u1 u1Var = p().f9613h;
        View container = u1Var != null ? u1Var.getContainer() : null;
        VibratorUtil vibratorUtil = this.vibratorUtil;
        if (vibratorUtil == null) {
            gi.k.Z("vibratorUtil");
            throw null;
        }
        openFolderFRView.setAdapter(new m2(i0VarN, frViewModel, this, quickOptionUtil, shortcutDataSource, honeySystemSource, honeySharedData, context, container, vibratorUtil));
        boolean z3 = n().b0() || i6 != 0 || z2;
        hb.i0 i0VarN2 = n();
        gi.k.m(i0VarN2, "folderViewModel");
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter = openFolderFRView.getAdapter();
        if (adapter != null) {
            openFolderFRView.f6805m = i0VarN2;
            cb.h hVar = i0VarN2.H;
            openFolderFRView.getFrViewModel().setState(hVar != null && hVar.f4424r ? 10 : 3);
            int itemCount = adapter.getItemCount();
            LogTagBuildersKt.info(openFolderFRView, "setup addItemsAtOnce: " + z3 + " itemCount: " + itemCount);
            int i10 = 0;
            while (i10 < itemCount) {
                e2 e2Var = (e2) FastRecyclerView.createViewHolder$default(openFolderFRView, i10, false, 2, null);
                boolean z9 = z3 || i10 < 2;
                LogTagBuildersKt.info(openFolderFRView, "setup bindViewHolder " + i10 + " " + z9);
                adapter.bindViewHolder(e2Var, i10, z9);
                i10++;
            }
        }
        openFolderFRView.observePageMoved(this);
        openFolderFRView.getFrViewModel().moveToPageImmediately(i6);
    }
}
