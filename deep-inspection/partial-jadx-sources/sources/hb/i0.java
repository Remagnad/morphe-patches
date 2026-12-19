package hb;

import android.animation.AnimatorSet;
import android.app.Activity;
import android.content.ClipData;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.Trace;
import android.view.DragEvent;
import android.view.View;
import androidx.databinding.ObservableArrayList;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.BinderChecker;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.common.utils.MultiWindowUtils;
import com.honeyspace.sdk.AddWidgetMode;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.OpenFolderMode;
import com.honeyspace.sdk.SelectMode;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.dialog.RemovePairAppsDialog;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.drag.DragAnimationOperator;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.drag.DropTarget;
import com.honeyspace.ui.common.drag.OtherType;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.common.model.FolderType;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.common.model.StkOperator;
import com.honeyspace.ui.common.util.TitleComparator;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderCellLayout;
import com.samsung.android.gtscell.data.FieldName;
import com.samsung.android.lib.episode.EternalContract;
import com.sec.android.app.launcher.R;
import eb.e2;
import eb.g2;
import eb.m2;
import f9.y1;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i0 extends ViewModel implements LogTag {
    public final MutableLiveData A;
    public final MutableLiveData B;
    public final MutableLiveData C;
    public final MutableLiveData D;
    public int E;
    public int F;
    public final boolean G;
    public cb.h H;
    public IconStyle I;
    public final MutableLiveData J;
    public final MutableLiveData K;
    public int L;
    public boolean M;
    public boolean N;
    public HoneyState O;
    public int P;
    public final ObservableArrayList Q;
    public final ObservableArrayList R;
    public g2 S;
    public a T;
    public final ArrayList U;
    public final ArrayList V;
    public int W;
    public DragInfo X;
    public final ArrayList Y;
    public String Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public um.e f13060a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public um.c f13061b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public int f13062c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public boolean f13063d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f13064e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public final MutableLiveData f13065e0;
    public final MutableLiveData f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public PendingItem f13066g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f13067h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public um.c f13068h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f13069i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public boolean f13070i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ObservableArrayList f13071j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public boolean f13072j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ObservableArrayList f13073k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public boolean f13074k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final MutableStateFlow f13075l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public um.c f13076l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final MutableStateFlow f13077m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public um.c f13078m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public um.c f13079n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public boolean f13080n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public um.c f13081o;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public boolean f13082o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList f13083p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public um.c f13084p0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f13085q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public um.a f13086q0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f13087r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public um.a f13088r0;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public um.f f13089s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public um.a f13090s0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public um.a f13091t;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public Job f13092t0;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final MutableLiveData f13093u;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public boolean f13094u0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final MutableLiveData f13095v;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public um.a f13096v0;
    public final MutableLiveData w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final MutableLiveData f13097x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public float f13098y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public float f13099z;

    public i0(Context context) {
        gi.k.m(context, "context");
        this.f13064e = context;
        this.f13067h = "AbsFolderViewModel";
        ObservableArrayList observableArrayList = new ObservableArrayList();
        this.f13071j = observableArrayList;
        this.f13073k = observableArrayList;
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(Boolean.TRUE);
        this.f13075l = MutableStateFlow;
        this.f13077m = MutableStateFlow;
        this.f13083p = new ArrayList();
        this.f13085q = -1;
        this.f13089s = q.b.f20440j;
        this.f13091t = y1.f10802y;
        MutableLiveData mutableLiveData = new MutableLiveData("");
        this.f13093u = mutableLiveData;
        this.f13095v = mutableLiveData;
        Float fValueOf = Float.valueOf(0.0f);
        MutableLiveData mutableLiveData2 = new MutableLiveData(fValueOf);
        this.w = mutableLiveData2;
        this.f13097x = mutableLiveData2;
        this.f13098y = 1.0f;
        MutableLiveData mutableLiveData3 = new MutableLiveData(fValueOf);
        this.A = mutableLiveData3;
        this.B = mutableLiveData3;
        MutableLiveData mutableLiveData4 = new MutableLiveData(Float.valueOf(1.0f));
        this.C = mutableLiveData4;
        this.D = mutableLiveData4;
        this.E = 3;
        this.F = 4;
        this.G = true;
        MutableLiveData mutableLiveData5 = new MutableLiveData("");
        this.J = mutableLiveData5;
        this.K = mutableLiveData5;
        this.O = HomeScreen.Normal.INSTANCE;
        ObservableArrayList observableArrayList2 = new ObservableArrayList();
        this.Q = observableArrayList2;
        this.R = observableArrayList2;
        this.U = new ArrayList();
        this.V = new ArrayList();
        this.W = -1;
        this.Y = new ArrayList();
        this.Z = PreferenceDataSource.SortType.CUSTOM_GRID.name();
        this.f13060a0 = g1.r.f11527m;
        this.f13061b0 = fa.d.f10850v;
        this.f13062c0 = -1;
        this.f13065e0 = new MutableLiveData(new MultiSelectMode(false, false));
        this.f0 = new MutableLiveData(Boolean.FALSE);
        this.f13076l0 = fa.d.w;
        this.f13078m0 = fa.d.f10848t;
        this.f13080n0 = true;
        this.f13084p0 = fa.d.f10847s;
        this.f13086q0 = y1.w;
        this.f13088r0 = y1.f10800v;
        this.f13090s0 = y1.f10801x;
    }

    public static boolean M0(View view, PointF pointF) {
        if (view != null) {
            return !new RectF(view.getX(), view.getY(), view.getX() + view.getWidth(), view.getY() + view.getHeight()).contains(pointF.x, pointF.y);
        }
        return false;
    }

    public static void Z0(i0 i0Var, List list) {
        boolean zS0 = i0Var.s0();
        i0Var.getClass();
        gi.k.m(list, "removedList");
        LogTagBuildersKt.info(i0Var, "notifyItemsRemoved: " + i0Var.d0());
        if (!i0Var.f13063d0) {
            i0Var.c1(false);
            return;
        }
        Iterator it = i0Var.Y.iterator();
        while (it.hasNext()) {
            ((eb.j) ((b) it.next())).b(list, zS0, new eb.g0(i0Var, true, 1));
        }
    }

    public static final void a(i0 i0Var) {
        ArrayList<FolderItem.AddItemToLastRank> arrayList = i0Var.f13083p;
        if (!arrayList.isEmpty()) {
            for (FolderItem.AddItemToLastRank addItemToLastRank : arrayList) {
                LogTagBuildersKt.info(i0Var, "addPendingItemToLast: " + addItemToLastRank + " " + i0Var.d0());
                if (x(i0Var.f13071j, uh.a.O(Integer.valueOf(addItemToLastRank.getIconItem().getId()))).isEmpty()) {
                    i0Var.f(addItemToLastRank);
                }
            }
        }
        arrayList.clear();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public static final Object b(i0 i0Var, ComponentKey componentKey, Continuation continuation) {
        e eVar;
        int i6;
        ComponentKey componentKey2;
        i0 i0Var2;
        String str;
        i0 i0Var3 = i0Var;
        i0Var.getClass();
        if (continuation instanceof e) {
            eVar = (e) continuation;
            int i10 = eVar.f13041n;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                eVar.f13041n = i10 - Integer.MIN_VALUE;
            } else {
                eVar = new e(i0Var3, continuation);
            }
        } else {
            eVar = new e(i0Var3, continuation);
        }
        e eVar2 = eVar;
        Object obj = eVar2.f13039l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = eVar2.f13041n;
        mm.n nVar = mm.n.f17980a;
        if (i11 == 0) {
            uh.a.l0(obj);
            String packageName = componentKey.getPackageName();
            if (i0Var.l0().isStk(packageName)) {
                String[] strArrRestoreStkPosition = i0Var.l0().restoreStkPosition(packageName);
                if (!(strArrRestoreStkPosition.length == 0)) {
                    String str2 = strArrRestoreStkPosition[0];
                    int i12 = Integer.parseInt(strArrRestoreStkPosition[1]);
                    i6 = Integer.parseInt(strArrRestoreStkPosition[4]);
                    if (gi.k.d(str2, HoneyType.FOLDER.toString()) && i12 == i0Var3.f13069i) {
                        AppItemCreator appItemCreatorA = i0Var.A();
                        int iE = i0Var.R().e();
                        eVar2.f13034e = i0Var3;
                        eVar2.f13035h = componentKey;
                        eVar2.f13036i = packageName;
                        eVar2.f13037j = i0Var3;
                        eVar2.f13038k = i6;
                        eVar2.f13041n = 1;
                        Object objCreate = appItemCreatorA.create(iE, null, componentKey, (24 & 8) != 0 ? false : false, (24 & 16) != 0 ? false : false, eVar2);
                        if (objCreate == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        componentKey2 = componentKey;
                        i0Var2 = i0Var3;
                        str = packageName;
                        obj = objCreate;
                    }
                }
            }
            return nVar;
        }
        if (i11 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        int i13 = eVar2.f13038k;
        i0 i0Var4 = eVar2.f13037j;
        str = eVar2.f13036i;
        componentKey2 = eVar2.f13035h;
        i0Var2 = eVar2.f13034e;
        uh.a.l0(obj);
        i6 = i13;
        i0Var3 = i0Var4;
        cb.n nVarL = i0Var3.l(i6, (BaseItem) obj, true, true);
        if (nVarL != null) {
            LogTagBuildersKt.info(i0Var2, "add STK item " + componentKey2 + " " + i0Var2.d0());
            i0Var2.e(nVarL, true);
            i0Var2.m1(i6, true);
            i0Var2.X0(nVarL);
            i0Var2.Y0(false);
            i0Var2.l0().clearStkPref(str);
        }
        return nVar;
    }

    public static final int c(i0 i0Var, cb.n nVar) {
        i0Var.getClass();
        if (!(nVar.d() instanceof AppItem)) {
            return 0;
        }
        IconItem iconItemD = nVar.d();
        gi.k.k(iconItemD, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
        return ((AppItem) iconItemD).getComponent().getUserId();
    }

    public static final void d(i0 i0Var) {
        i0Var.getClass();
        v1(i0Var, 100L, false, 2);
    }

    public static void v1(i0 i0Var, long j10, boolean z2, int i6) {
        if ((i6 & 1) != 0) {
            j10 = 0;
        }
        long j11 = j10;
        if ((i6 & 2) != 0) {
            z2 = false;
        }
        boolean z3 = z2;
        Job job = i0Var.f13092t0;
        Boolean boolValueOf = job != null ? Boolean.valueOf(job.isActive()) : null;
        LogTagBuildersKt.info(i0Var, "updateIcon " + boolValueOf + " " + i0Var.d0());
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(i0Var), null, null, new h0(j11, i0Var, z3, null), 3, null);
    }

    public static ArrayList x(ObservableArrayList observableArrayList, List list) {
        ArrayList arrayList = new ArrayList();
        for (Object obj : observableArrayList) {
            if (list.contains(Integer.valueOf(((cb.n) obj).d().getId()))) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:44:0x014f  */
    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public static /* synthetic */ Object z0(i0 i0Var, PackageOperation packageOperation, Continuation continuation) {
        l lVar;
        String[] packageNames;
        i0 i0Var2 = i0Var;
        PackageOperation packageOperation2 = packageOperation;
        if (continuation instanceof l) {
            lVar = (l) continuation;
            int i6 = lVar.f13115k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                lVar.f13115k = i6 - Integer.MIN_VALUE;
            } else {
                lVar = new l(i0Var2, continuation);
            }
        } else {
            lVar = new l(i0Var2, continuation);
        }
        l lVar2 = lVar;
        Object obj = lVar2.f13113i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = lVar2.f13115k;
        Object objM1 = nm.o.f18313e;
        int i11 = 2;
        int i12 = 1;
        int i13 = 3;
        if (i10 == 0) {
            uh.a.l0(obj);
            if (packageOperation2 instanceof PackageOperation.Removed) {
                PackageOperation.Removed removed = (PackageOperation.Removed) packageOperation2;
                i0Var.g0().handlePackageRemoved(i0Var2.f13073k, removed, new g(5, i0Var2));
                i0Var2.f13084p0.invoke(uh.a.O(removed.getPackageName()));
            } else if (packageOperation2 instanceof PackageOperation.Added) {
                n8.b bVar = new n8.b(i13, i0Var2);
                fa.d dVar = fa.d.f10849u;
                m mVar = new m(null);
                lVar2.f13111e = i0Var2;
                lVar2.f13112h = packageOperation2;
                lVar2.f13115k = 1;
                if (i0Var.g0().handlePackageAdded(i0Var2.f13073k, (PackageOperation.Added) packageOperation2, bVar, dVar, mVar, lVar2) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                i0Var2.f13084p0.invoke(uh.a.O(((PackageOperation.Added) packageOperation2).getPackageName()));
            } else if (packageOperation2 instanceof PackageOperation.Changed) {
                PackageEventOperator packageEventOperatorG0 = i0Var.g0();
                ObservableArrayList observableArrayList = i0Var2.f13073k;
                PackageOperation.Changed changed = (PackageOperation.Changed) packageOperation2;
                boolean zP0 = i0Var.P0();
                n nVar = i0Var.k0().isHomeOnlySpace() ? new n(i0Var2, null) : null;
                i iVar = new i(i0Var2, packageOperation2, i12);
                i iVar2 = new i(i0Var2, packageOperation2, i11);
                i iVar3 = new i(i0Var2, packageOperation2, i13);
                i iVar4 = new i(i0Var2, packageOperation2, 0);
                lVar2.f13111e = i0Var2;
                lVar2.f13112h = packageOperation2;
                lVar2.f13115k = 2;
                if (packageEventOperatorG0.handlePackageChanged(observableArrayList, changed, zP0, nVar, iVar, iVar2, iVar3, iVar4, lVar2) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                i0Var2.f13084p0.invoke(uh.a.O(((PackageOperation.Changed) packageOperation2).getPackageName()));
            } else if (packageOperation2 instanceof PackageOperation.Available) {
                g gVar = new g(i12, i0Var2);
                lVar2.f13111e = i0Var2;
                lVar2.f13112h = packageOperation2;
                lVar2.f13115k = 3;
                if (i0Var.g0().handlePackageAvailable(i0Var2.f13073k, (PackageOperation.Available) packageOperation2, gVar, lVar2) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                um.c cVar = i0Var2.f13084p0;
                packageNames = ((PackageOperation.Available) packageOperation2).getPackageNames();
                if (packageNames != null) {
                    objM1 = nm.j.m1(packageNames);
                }
                cVar.invoke(objM1);
            } else if (packageOperation2 instanceof PackageOperation.Unavailable) {
                PackageOperation.Unavailable unavailable = (PackageOperation.Unavailable) packageOperation2;
                i0Var.g0().handlePackageUnavailable(i0Var2.f13073k, unavailable, new g(i11, i0Var2));
                um.c cVar2 = i0Var2.f13084p0;
                String[] packageNames2 = unavailable.getPackageNames();
                if (packageNames2 != null) {
                    objM1 = nm.j.m1(packageNames2);
                }
                cVar2.invoke(objM1);
            } else if (packageOperation2 instanceof PackageOperation.Suspended) {
                PackageOperation.Suspended suspended = (PackageOperation.Suspended) packageOperation2;
                i0Var.g0().handlePackageSuspended(i0Var2.f13073k, suspended, new g(i13, i0Var2));
                i0Var2.f13084p0.invoke(nm.j.m1(suspended.getPackageNames()));
            } else if (packageOperation2 instanceof PackageOperation.ShortcutChanged) {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(i0Var), i0Var.N(), null, new k(i0Var2, nm.m.W0(i0Var2.f13073k), packageOperation2, null), 2, null);
            } else {
                LogTagBuildersKt.info(i0Var2, packageOperation2 + " " + i0Var.d0());
            }
        } else if (i10 == 1) {
            PackageOperation packageOperation3 = lVar2.f13112h;
            i0 i0Var3 = lVar2.f13111e;
            uh.a.l0(obj);
            packageOperation2 = packageOperation3;
            i0Var2 = i0Var3;
            i0Var2.f13084p0.invoke(uh.a.O(((PackageOperation.Added) packageOperation2).getPackageName()));
        } else if (i10 == 2) {
            PackageOperation packageOperation4 = lVar2.f13112h;
            i0 i0Var4 = lVar2.f13111e;
            uh.a.l0(obj);
            packageOperation2 = packageOperation4;
            i0Var2 = i0Var4;
            i0Var2.f13084p0.invoke(uh.a.O(((PackageOperation.Changed) packageOperation2).getPackageName()));
        } else {
            if (i10 != 3) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            PackageOperation packageOperation5 = lVar2.f13112h;
            i0 i0Var5 = lVar2.f13111e;
            uh.a.l0(obj);
            packageOperation2 = packageOperation5;
            i0Var2 = i0Var5;
            um.c cVar3 = i0Var2.f13084p0;
            packageNames = ((PackageOperation.Available) packageOperation2).getPackageNames();
            if (packageNames != null) {
                objM1 = nm.j.m1(packageNames);
            }
            cVar3.invoke(objM1);
        }
        return mm.n.f17980a;
    }

    public abstract AppItemCreator A();

    public final void A0() {
        Flow flowOnEach;
        if (p0()) {
            StateFlow<Point> folderGridForCover = h0().getFolderGridForCover();
            if (folderGridForCover != null && (flowOnEach = FlowKt.onEach(folderGridForCover, new o(this, null))) != null) {
                FlowKt.launchIn(flowOnEach, ViewModelKt.getViewModelScope(this));
            }
        } else {
            FlowKt.launchIn(FlowKt.onEach(h0().getFolderGrid(), new q(this, null)), ViewModelKt.getViewModelScope(this));
        }
        FlowKt.launchIn(FlowKt.onEach(R().getPackageUpdateEvent(), new r(this, null)), ViewModelKt.getViewModelScope(this));
    }

    public Drawable B() {
        boolean zK0 = K0();
        Context context = this.f13064e;
        return zK0 ? context.getDrawable(R.drawable.folder_background_dim_only) : context.getDrawable(R.drawable.folder_background);
    }

    public void B0() {
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new p(this, null), 3, null);
    }

    public abstract BackgroundUtils C();

    public void C0(String str) {
        gi.k.m(str, "closeFolderBy");
    }

    public final boolean D() {
        return r0.a.f(this.f13085q) < 0.30000001192092896d && ((float) Color.alpha(this.f13085q)) > 0.6f;
    }

    public void D0(boolean z2) {
    }

    public final boolean E() {
        int i6;
        return (K().getWorkspaceLock().getValue().booleanValue() && ((i6 = this.P) == 0 || i6 == 2)) ? false : true;
    }

    public void E0(int i6, boolean z2) {
    }

    public final boolean F() {
        return gi.k.d(this.Z, PreferenceDataSource.SortType.CUSTOM_GRID.name());
    }

    public void F0(y0 y0Var) {
    }

    public final List G(Map map) {
        if (map == null) {
            return i0(this.f13071j);
        }
        ArrayList arrayList = new ArrayList();
        for (Map.Entry entry : map.entrySet()) {
            cb.n nVarL = l(((Number) entry.getValue()).intValue(), (BaseItem) entry.getKey(), P0(), false);
            if (nVarL != null) {
                arrayList.add(nVarL);
            }
        }
        return i0(arrayList);
    }

    public void G0(int i6, long j10) {
    }

    public final um.c H() {
        return this.f13084p0;
    }

    public void H0(long j10) {
    }

    public ClipData I(BaseItem baseItem, View view) {
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        gi.k.m(view, "view");
        if (!P().isDockedTaskbar().getValue().booleanValue()) {
            return new ClipData("", new String[]{""}, new ClipData.Item(""));
        }
        Intent intent = new Intent();
        if (baseItem instanceof AppItem) {
            intent.putExtra("iconsize", ((IconView) view).getIconStyle().getIconSize());
            intent.putExtra("id", baseItem.getId());
            AppItem appItem = (AppItem) baseItem;
            intent.putExtra(ParserConstants.ATTR_CLASS_NAME, appItem.getComponent().getComponentName().getClassName());
            intent.putExtra(ParserConstants.ATTR_PACKAGE_NAME, appItem.getComponent().getComponentName().getPackageName());
            intent.putExtra("user", appItem.getComponent().getUser().semGetIdentifier());
        }
        return new ClipData(intent.toUri(1), new String[]{"text/plain"}, new ClipData.Item(intent));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void I0(boolean z2) {
        FolderIconView folderIconView;
        FolderIconView folderIconView2;
        ObservableArrayList observableArrayList = this.f13071j;
        IconItem iconItemD = observableArrayList.size() == 1 ? ((cb.n) observableArrayList.get(0)).d() : null;
        LogTagBuildersKt.info(this, "invokeRemoveCallback animate: " + z2 + " remainItem: " + iconItemD + " " + d0());
        a aVar = this.T;
        if (aVar != null) {
            i1.a aVar2 = new i1.a(15, this, iconItemD);
            eb.o0 o0Var = (eb.o0) aVar;
            LogTagBuildersKt.info(o0Var, "destroyIcon animate: " + z2 + " item: " + iconItemD + " " + o0Var.n().d0());
            bb.g gVar = o0Var.f9503n;
            if (gVar != null && (folderIconView2 = gVar.f3688e) != null) {
                folderIconView2.setOnClickListener(null);
            }
            if (z2) {
                bb.g gVar2 = o0Var.f9503n;
                if (gVar2 != null && (folderIconView = gVar2.f3688e) != null) {
                    folderIconView.startDestroyAnim(iconItemD, aVar2);
                }
            } else {
                aVar2.mo181invoke();
            }
            if (o0Var.q().f6831n == o0Var.n().f13069i) {
                o0Var.q().c();
            }
            if (Rune.Companion.getSUPPORT_FOLDER_LOCK() && o0Var.n().f13072j0) {
                o0Var.q().d(o0Var.getContext(), o0Var.n().f13069i, o0Var.n().P0());
            }
        }
    }

    public abstract ClipDataHelper J();

    public final boolean J0(BaseItem baseItem) {
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        ObservableArrayList observableArrayList = this.f13071j;
        ArrayList arrayList = new ArrayList(cn.n.u0(observableArrayList, 10));
        Iterator<T> it = observableArrayList.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(((cb.n) it.next()).d().getId()));
        }
        return arrayList.contains(Integer.valueOf(baseItem.getId()));
    }

    public abstract CommonSettingsDataSource K();

    public final boolean K0() {
        return C().isDimOnly() || C().useDimForBlur(BackgroundUtils.CustomBlurSetting.FolderSetting);
    }

    public final Context L() {
        return this.f13064e;
    }

    public final boolean L0() {
        return P().isDockedTaskbar().getValue().booleanValue();
    }

    public abstract CoverSyncHelper M();

    public abstract CoroutineDispatcher N();

    public final boolean N0() {
        return this.X != null;
    }

    public abstract DeviceStatusSource O();

    public boolean O0() {
        return false;
    }

    public abstract CombinedDexInfo P();

    public final boolean P0() {
        return gi.k.d(this.O, HomeScreen.Normal.INSTANCE);
    }

    public boolean Q() {
        return this.M;
    }

    public final boolean Q0() {
        MutableStateFlow state = HoneySharedDataKt.getState(X(), "IsNewDex");
        return state != null && ((Boolean) state.getValue()).booleanValue();
    }

    public abstract db.a R();

    public final boolean R0() {
        int i6;
        return Q0() && ((i6 = this.P) == 5 || i6 == 7);
    }

    public abstract FolderStyle S();

    public final boolean S0() {
        int i6 = this.P;
        return i6 == 3 || i6 == 4;
    }

    public abstract GlobalSettingsDataSource T();

    public final Boolean T0() {
        WeakReference<Activity> activity;
        Activity activity2;
        HoneySystemController.HoneyActivityData activityData = Y().getActivityData();
        if (activityData == null || (activity = activityData.getActivity()) == null || (activity2 = activity.get()) == null) {
            return null;
        }
        return Boolean.valueOf(activity2.semIsResumed());
    }

    public abstract HoneyActionController U();

    public void U0(int i6, boolean z2, boolean z3) {
        LogTagBuildersKt.info(this, "loadItems: " + z2 + " " + d0());
        this.f13075l.setValue(Boolean.TRUE);
        this.f13071j.clear();
        FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(R().get(i6), new u(i6, this, z2, null)), z3 ? N() : Dispatchers.getMain()), ViewModelKt.getViewModelScope(this));
    }

    public abstract HoneyDataSource V();

    public final void V0(IconView iconView, int i6) {
        int i10;
        Object next;
        gi.k.m(iconView, "iconView");
        if (F()) {
            LogTagBuildersKt.info(this, "moveItemByRank rank: " + i6 + " " + d0());
            Iterator<T> it = this.f13073k.iterator();
            do {
                i10 = 1;
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((cb.n) next).d().getId() == iconView.getItemId()));
            cb.n nVar = (cb.n) next;
            if (nVar != null) {
                ObservableArrayList observableArrayList = this.f13071j;
                if (i6 > observableArrayList.size() - 1) {
                    i6 = observableArrayList.size() - 1;
                }
                if (i6 == nVar.e()) {
                    return;
                }
                observableArrayList.remove(nVar);
                Iterator it2 = this.Y.iterator();
                while (it2.hasNext()) {
                    ((eb.j) ((b) it2.next())).b(uh.a.O(nVar), false, new t(i10, this));
                }
                nVar.i(i6);
                e(nVar, false);
                R().b(nVar, this.f13069i);
                m1(i6, false);
                X0(nVar);
                v1(this, 0L, false, 3);
            }
        }
    }

    public abstract HoneyScreenManager W();

    public final void W0(DragEvent dragEvent, View view, boolean z2) {
        g2 g2Var;
        bb.i iVar;
        OpenFolderCellLayout openFolderCellLayout;
        gi.k.m(dragEvent, "event");
        gi.k.m(view, "dropContainer");
        DragInfo dragInfo = this.X;
        if (dragInfo != null && dragInfo.from(OtherType.ADD_ITEM)) {
            q1(dragEvent);
        }
        DragInfo dragInfo2 = this.X;
        if (dragInfo2 == null || (g2Var = this.S) == null) {
            return;
        }
        m2 m2Var = g2Var.f9377a;
        LogTagBuildersKt.info(m2Var, "onDrop " + dragInfo2 + " " + m2Var.f9458e.d0());
        FastRecyclerViewModel fastRecyclerViewModel = m2Var.f9459h;
        if (fastRecyclerViewModel != null) {
            int[] iArr = new int[2];
            view.getLocationOnScreen(iArr);
            float x2 = dragEvent.getX() + iArr[0];
            float y2 = dragEvent.getY() + iArr[1];
            int iIntValue = fastRecyclerViewModel.getCurrentPage().getValue().intValue();
            ArrayList arrayList = m2Var.f9469r;
            e2 e2Var = iIntValue >= arrayList.size() ? null : (e2) arrayList.get(iIntValue);
            if (e2Var == null || (iVar = e2Var.f9355e) == null || (openFolderCellLayout = iVar.f3692e) == null) {
                return;
            }
            openFolderCellLayout.e(dragInfo2, x2, y2, z2);
        }
    }

    public abstract HoneySharedData X();

    public final void X0(cb.n nVar) {
        Iterator it = this.Y.iterator();
        while (it.hasNext()) {
            ((eb.j) ((b) it.next())).a(nVar, true, false);
        }
    }

    public abstract HoneySystemController Y();

    /* JADX WARN: Code duplicated, block: B:17:0x006d  */
    /* JADX WARN: Multi-variable type inference failed */
    public final void Y0(boolean z2) {
        boolean z3;
        Iterator it = this.Y.iterator();
        while (it.hasNext()) {
            eb.j jVar = (eb.j) ((b) it.next());
            int i6 = jVar.f9407a;
            LogTag logTag = jVar.f9408b;
            switch (i6) {
                case 0:
                    eb.o0 o0Var = (eb.o0) logTag;
                    i0 i0VarN = o0Var.n();
                    LogTagBuildersKt.info(o0Var, "itemChanged refreshData loading: " + i0VarN.f13077m.getValue() + " " + i0VarN.d0());
                    if (!((Boolean) i0VarN.f13077m.getValue()).booleanValue()) {
                        o0Var.v(z2);
                    } else {
                        i0VarN.f13079n = new eb.i(o0Var, i0VarN, z2);
                    }
                    break;
                default:
                    m2 m2Var = (m2) logTag;
                    AnimatorSet animatorSet = m2Var.f9471t;
                    if (animatorSet != null) {
                        z3 = animatorSet.isRunning();
                    }
                    if (!z3) {
                        m2Var.t();
                    } else {
                        LogTagBuildersKt.info(m2Var, "icon remove anim is running " + m2Var.f9458e.d0());
                    }
                    break;
            }
        }
    }

    public abstract x0 Z();

    public final ObservableArrayList a0() {
        return this.f13073k;
    }

    public final void a1(ArrayList arrayList) {
        ObservableArrayList observableArrayList = this.Q;
        observableArrayList.clear();
        observableArrayList.addAll(arrayList);
        observableArrayList.clear();
    }

    public boolean b0() {
        return e0();
    }

    public final void b1(int i6) {
        IconStyle iconStyle = this.I;
        if (iconStyle != null) {
            iconStyle.setTextColor(i6);
        }
        Iterator<T> it = this.f13071j.iterator();
        while (it.hasNext()) {
            IconStyle value = ((cb.n) it.next()).d().getStyle().getValue();
            if (value != null) {
                value.setTextColor(i6);
            }
        }
    }

    public final boolean c0() {
        Integer num = (Integer) T().get(GlobalSettingKeys.INSTANCE.getAPP_LOCK_ENABLED()).getValue();
        return num != null && num.intValue() == 1;
    }

    public final void c1(boolean z2) {
        j1(z2, true);
        ObservableArrayList observableArrayList = this.f13071j;
        LogTagBuildersKt.info(this, "onItemRemoved size: " + observableArrayList.size() + " " + d0());
        if (observableArrayList.size() < 2) {
            if (this.f13063d0) {
                x0();
            }
            I0(true);
        }
    }

    public final String d0() {
        int i6 = this.f13069i;
        Object value = this.f13095v.getValue();
        int i10 = this.f13085q;
        boolean zP0 = P0();
        int size = this.f13073k.size();
        HoneyState honeyState = this.O;
        int i11 = this.P;
        StringBuilder sb2 = new StringBuilder(" [id:");
        sb2.append(i6);
        sb2.append("] [title:");
        sb2.append(value);
        sb2.append("] [color:");
        sb2.append(i10);
        sb2.append("] [home:");
        sb2.append(zP0);
        sb2.append("] [size:");
        sb2.append(size);
        sb2.append("] [state:");
        sb2.append(honeyState);
        sb2.append("] [container:");
        return com.honeyspace.ui.common.parser.a.l(sb2, i11, "]");
    }

    public void d1(View view, IconItem iconItem) {
        gi.k.m(iconItem, ParserConstants.TAG_ITEM);
        gi.k.m(view, "view");
    }

    public final void e(cb.n nVar, boolean z2) {
        ArrayList arrayList = new ArrayList();
        ArrayList<cb.n> arrayList2 = new ArrayList();
        ObservableArrayList observableArrayList = this.f13071j;
        Iterator<T> it = observableArrayList.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((cb.n) next).e() >= nVar.e()) {
                arrayList2.add(next);
            }
        }
        for (cb.n nVar2 : arrayList2) {
            nVar2.i(nVar2.e() + 1);
            if (z2) {
                arrayList.add(nVar2);
            }
        }
        R().a(this.f13069i, arrayList);
        LogTagBuildersKt.info(this, "addItem: " + nVar + " " + z2 + " " + d0());
        observableArrayList.add(nVar);
        if (z2) {
            R().g(nVar, this.f13069i);
        }
    }

    public final boolean e0() {
        return f0() && this.P != 7;
    }

    public abstract void e1(int i6, View view, IconItem iconItem);

    public final void f(FolderItem.AddItemToLastRank addItemToLastRank) {
        Object next;
        cb.n nVar;
        LogTagBuildersKt.info(this, "addItemToLast: " + addItemToLastRank.getIconItem() + " " + d0());
        boolean z2 = addItemToLastRank.getInsertDb() && !(Q0() && R0() && addItemToLastRank.getFromPicker());
        BaseItem iconItem = addItemToLastRank.getIconItem();
        ObservableArrayList observableArrayList = this.f13071j;
        cb.n nVarA = Z().a(iconItem, observableArrayList.size(), P0(), addItemToLastRank.getInsertDb(), z2);
        if (nVarA != null) {
            IconStyle iconStyle = this.I;
            if (iconStyle != null) {
                nVarA.d().getStyle().setValue(iconStyle.copy((32766 & 1) != 0 ? iconStyle.iconSize : 0, (32766 & 2) != 0 ? iconStyle.hideLabel : false, (32766 & 4) != 0 ? iconStyle.orientation : 0, (32766 & 8) != 0 ? iconStyle.maxLine : 0, (32766 & 16) != 0 ? iconStyle.textColor : 0, (32766 & 32) != 0 ? iconStyle.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle.hideBadge : false, (32766 & 256) != 0 ? iconStyle.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle.applyThemeLabel : false));
            }
            if (!F() && this.f13063d0) {
                ArrayList arrayList = new ArrayList(observableArrayList);
                arrayList.add(nVarA.a());
                Iterator it = i0(arrayList).iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    } else {
                        next = it.next();
                        nVar = (cb.n) next;
                    }
                } while (!(nVar.d().getId() == nVarA.d().getId() && nVar.e() != nVarA.e()));
                cb.n nVar2 = (cb.n) next;
                if (nVar2 != null && nVarA.e() != nVar2.e()) {
                    ArrayList arrayList2 = new ArrayList();
                    nVarA.i(nVar2.e());
                    ArrayList arrayList3 = new ArrayList();
                    for (Object obj : observableArrayList) {
                        if (((cb.n) obj).e() >= nVar2.e()) {
                            arrayList3.add(obj);
                        }
                    }
                    for (cb.n nVar3 : nm.m.R0(arrayList3, new a0(4))) {
                        nVar3.i(nVar3.e() + 1);
                        LogTagBuildersKt.info(this, "sortAddedItem " + nVar3 + " " + d0());
                        arrayList2.add(nVar3);
                    }
                    if (!arrayList2.isEmpty()) {
                        R().a(this.f13069i, arrayList2);
                        ArrayList arrayList4 = new ArrayList();
                        ArrayList arrayList5 = new ArrayList(observableArrayList);
                        arrayList5.add(nVarA.a());
                        for (cb.n nVar4 : i0(arrayList5)) {
                            arrayList4.add(new c(String.valueOf(nVar4.d().getLabel().getValue()), nVar4.d().getId(), false, nVar4.e()));
                        }
                        a1(arrayList4);
                    }
                }
            }
            observableArrayList.add(nVarA);
            if (this.P != 7) {
                if (addItemToLastRank.getInsertDb()) {
                    R().g(nVarA, this.f13069i);
                } else {
                    R().b(nVarA, this.f13069i);
                }
            }
            m(nVarA, addItemToLastRank);
        }
        if (addItemToLastRank.getUpdateIcon()) {
            Y0(false);
        }
    }

    public boolean f0() {
        return this.P == 5 || S0();
    }

    public void f1() {
    }

    public final int g(int i6, int i10) {
        int i11;
        int i12 = this.E * this.F;
        ArrayList arrayList = this.U;
        ArrayList arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((c) next).f13025b / i12 == i10) {
                arrayList2.add(next);
            }
        }
        if (arrayList2.isEmpty()) {
            return i12 * i10;
        }
        Iterator it2 = arrayList2.iterator();
        if (!it2.hasNext()) {
            throw new NoSuchElementException();
        }
        Object next2 = it2.next();
        if (it2.hasNext()) {
            int i13 = ((c) next2).f13025b;
            do {
                Object next3 = it2.next();
                int i14 = ((c) next3).f13025b;
                if (i13 < i14) {
                    next2 = next3;
                    i13 = i14;
                }
            } while (it2.hasNext());
        }
        int i15 = ((c) next2).f13025b;
        return (i6 <= i15 || i6 == (i11 = i15 + 1)) ? i6 : i11;
    }

    public abstract PackageEventOperator g0();

    public abstract void g1(View view);

    public String getTag() {
        return this.f13067h;
    }

    public final void h() {
        LogTagBuildersKt.info(this, "cancelDrag: " + d0());
        ArrayList arrayList = this.V;
        for (cb.n nVar : nm.m.R0(arrayList, new k0.i(22))) {
            e(nVar, false);
            LogTagBuildersKt.info(this, "cancelDrag restore item: " + nVar.d() + " " + d0());
        }
        arrayList.clear();
        t();
        Y0(false);
        n1();
    }

    public abstract PreferenceDataSource h0();

    /* JADX WARN: Multi-variable type inference failed */
    public final void h1(int i6) {
        if (i6 == 1) {
            if (((Boolean) this.f13077m.getValue()).booleanValue()) {
                this.f13096v0 = new x(this);
            } else {
                i1();
            }
        }
    }

    public final void i(DragEvent dragEvent) {
        gi.k.m(dragEvent, "event");
        LogTagBuildersKt.info(this, "cancelDragOnDrop: " + d0());
        DragInfo dragInfoK = k(dragEvent);
        if (dragInfoK == null || dragInfoK.from(HoneyType.FOLDER)) {
            h();
            return;
        }
        LogTagBuildersKt.info(this, "cancelDragOnDrop dragged not from folder: " + d0());
        dragInfoK.getCancelCallback().invoke(Boolean.FALSE);
    }

    public final List i0(List list) {
        int i6;
        gi.k.m(list, FieldName.ITEMS);
        if (gi.k.d(this.Z, PreferenceDataSource.SortType.CUSTOM_GRID.name())) {
            return nm.m.R0(list, new k0.i(28));
        }
        ArrayList arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (true) {
            i6 = 0;
            if (!it.hasNext()) {
                break;
            }
            cb.n nVar = (cb.n) it.next();
            cb.n nVarL = l(nVar.e(), nVar.d(), nVar.g(), false);
            if (nVarL != null) {
                arrayList.add(nVarL);
            }
        }
        int i10 = 2;
        for (Object obj : nm.m.R0(arrayList, new ma.a0(new ma.z(new ma.a0(new ma.a0(TitleComparator.INSTANCE, i10), 3), this, i10), 4))) {
            int i11 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            ((cb.n) obj).i(i6);
            i6 = i11;
        }
        return nm.m.R0(arrayList, new k0.i(29));
    }

    public final void i1() {
        boolean zBooleanValue = ((Boolean) this.f13088r0.mo181invoke()).booleanValue();
        boolean zBooleanValue2 = ((Boolean) this.f13090s0.mo181invoke()).booleanValue();
        this.f13086q0.mo181invoke();
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new z(this, null, zBooleanValue2, zBooleanValue), 3, null);
    }

    public final void j() {
        ArrayList arrayList = new ArrayList();
        int i6 = 0;
        for (Object obj : nm.m.R0(this.f13071j, new k0.i(23))) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            cb.n nVar = (cb.n) obj;
            if (nVar.e() != i6) {
                LogTagBuildersKt.info(this, "cleanUp to " + i6 + " " + nVar + " " + d0());
                nVar.i(i6);
                arrayList.add(nVar);
            }
            i6 = i10;
        }
        if (arrayList.isEmpty()) {
            return;
        }
        R().a(this.f13069i, arrayList);
    }

    public final void j1(boolean z2, boolean z3) {
        ObservableArrayList observableArrayList = this.f13071j;
        if (!z3 || observableArrayList.size() >= 2) {
            ArrayList arrayList = new ArrayList();
            int i6 = 0;
            for (cb.n nVar : nm.m.R0(observableArrayList, new a0(0))) {
                if (nVar.e() != i6) {
                    LogTagBuildersKt.info(this, "removeEmptyCell to " + i6 + " item: " + nVar + " " + d0());
                    nVar.i(i6);
                    arrayList.add(nVar);
                }
                i6++;
            }
            R().a(this.f13069i, arrayList);
            ArrayList arrayList2 = new ArrayList();
            for (cb.n nVar2 : i0(observableArrayList)) {
                arrayList2.add(new c(String.valueOf(nVar2.d().getLabel().getValue()), nVar2.d().getId(), z2, nVar2.e()));
            }
            a1(arrayList2);
            Y0(false);
        }
    }

    public final DragInfo k(DragEvent dragEvent) {
        if (dragEvent != null) {
            if (J().isInterestingData(dragEvent, HoneyType.FOLDER)) {
                return J().getDragInfo(dragEvent);
            }
            LogTagBuildersKt.warn(this, "createDragInfo invalid type " + dragEvent.getLocalState() + " " + dragEvent.getClipDescription());
        }
        return null;
    }

    public abstract HoneySpaceInfo k0();

    /* JADX WARN: Multi-variable type inference failed */
    public final void k1(List list) {
        gi.k.m(list, FieldName.ITEMS);
        ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(((BaseItem) it.next()).getId()));
        }
        ObservableArrayList observableArrayList = this.f13071j;
        ArrayList<cb.n> arrayListX = x(observableArrayList, arrayList);
        if (arrayListX.isEmpty()) {
            return;
        }
        for (cb.n nVar : arrayListX) {
            LogTagBuildersKt.info(this, "removeFromHome: " + nVar + " " + d0());
            observableArrayList.remove(nVar);
            R().c(nVar, "RemoveFromHome");
        }
        MultiSelectMode multiSelectMode = (MultiSelectMode) this.f13065e0.getValue();
        if (multiSelectMode != null && multiSelectMode.getVisibility()) {
            v0(null, true);
        }
        Z0(this, arrayListX);
    }

    public final cb.n l(int i6, BaseItem baseItem, boolean z2, boolean z3) {
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        return Z().a(baseItem, i6, z2, z3, z3);
    }

    public abstract StkOperator l0();

    public final void l1(int i6, boolean z2) {
        if (!F() || this.W == i6) {
            return;
        }
        LogTagBuildersKt.info(this, "reorder to: " + i6 + " " + d0());
        ArrayList arrayList = new ArrayList();
        int i10 = this.E * this.F;
        int i11 = 0;
        for (c cVar : nm.m.R0(this.U, new a0(1))) {
            if (i11 == i6) {
                i11++;
            }
            if (cVar.f13025b != i11) {
                LogTagBuildersKt.info(this, "reorder drag to " + i11 + " item: " + cVar + " " + d0());
                if (!z2) {
                    cVar.f13027d = cVar.f13025b / i10 == i11 / i10;
                }
                cVar.f13025b = i11;
                arrayList.add(cVar);
            }
            i11++;
        }
        a1(arrayList);
        this.W = i6;
    }

    public final void m(cb.n nVar, FolderItem.AddItemToLastRank addItemToLastRank) {
        Boolean boolValueOf;
        if (this.f13063d0) {
            boolValueOf = addItemToLastRank != null ? Boolean.valueOf(addItemToLastRank.getFromPicker()) : null;
            LogTagBuildersKt.info(this, "doOnItemAdded opened folder: " + boolValueOf + " " + d0());
            Iterator it = this.Y.iterator();
            while (it.hasNext()) {
                ((eb.j) ((b) it.next())).a(nVar, false, addItemToLastRank != null && addItemToLastRank.getFromPicker());
            }
            return;
        }
        if (Rune.Companion.getSUPPORT_FOLDER_LOCK()) {
            boolValueOf = addItemToLastRank != null ? Boolean.valueOf(addItemToLastRank.getByDrop()) : null;
            LogTagBuildersKt.info(this, "doOnItemAdded locked folder: " + boolValueOf + " " + this.f13072j0 + " " + this.f13074k0 + " " + d0());
            if ((addItemToLastRank != null && addItemToLastRank.getByDrop()) && this.f13072j0 && !this.f13070i0 && c0()) {
                this.f13076l0.invoke(nVar);
            }
        }
    }

    public boolean m0() {
        return !r0();
    }

    public final void m1(int i6, boolean z2) {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : this.f13071j) {
            if (((cb.n) obj).e() >= i6) {
                arrayList2.add(obj);
            }
        }
        for (cb.n nVar : nm.m.R0(arrayList2, new a0(2))) {
            arrayList.add(new c(String.valueOf(nVar.d().getLabel().getValue()), nVar.d().getId(), z2, nVar.e()));
        }
        a1(arrayList);
    }

    public final void n(HoneyState honeyState, float f10) {
        gi.k.m(honeyState, "state");
        if (honeyState instanceof OpenFolderMode ? true : honeyState instanceof AddWidgetMode) {
            u1(f10, true);
            return;
        }
        if (!(honeyState instanceof SelectMode)) {
            u1(f10, false);
            return;
        }
        boolean zD = gi.k.d(honeyState, AppScreen.FolderSelect.INSTANCE);
        MutableLiveData mutableLiveData = this.C;
        if (!zD && !gi.k.d(honeyState, HomeScreen.FolderSelect.INSTANCE)) {
            mutableLiveData.setValue(Float.valueOf(this.f13098y));
        } else {
            float f11 = this.f13098y;
            mutableLiveData.setValue(Float.valueOf(f11 - ((f11 - 0.93f) * f10)));
        }
    }

    public final boolean n0() {
        if (K0()) {
            return false;
        }
        cb.h hVar = this.H;
        return (hVar != null && hVar.f4424r) || e0();
    }

    public final void n1() {
        g0().runPendingPackageOperation(getTag(), ViewModelKt.getViewModelScope(this), new b0(this));
    }

    public final void o(boolean z2) {
        LogTagBuildersKt.info(this, "doOnStateChangeEnd alpha: " + this.A.getValue() + " scale: " + this.C.getValue() + " " + d0());
        this.f13063d0 = z2;
    }

    public final boolean o0() {
        return S().getSupportColorButton() && !r0();
    }

    public final void o1(HoneySpaceInfo honeySpaceInfo) {
        cb.g gVar;
        cb.g gVar2;
        cb.h hVar = this.H;
        if (gi.k.d((hVar == null || (gVar2 = hVar.f4414h) == null) ? null : Boolean.valueOf(gVar2.f4411h), Boolean.TRUE)) {
            return;
        }
        if (honeySpaceInfo.isDexSpace()) {
            gVar = cb.g.DEX;
        } else {
            gVar = ModelFeature.Companion.isTabletModel() ? cb.g.TABLET : cb.g.PHONE;
        }
        Point point = gVar.f4410e;
        this.E = point.x;
        this.F = point.y;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void p(HoneyState honeyState) {
        gi.k.m(honeyState, "state");
        Float f10 = (Float) this.C.getValue();
        this.f13098y = f10 == null ? this.f13098y : f10.floatValue();
        Float f11 = (Float) this.A.getValue();
        this.f13099z = f11 == null ? this.f13099z : f11.floatValue();
        boolean z2 = honeyState instanceof SelectMode;
        MutableLiveData mutableLiveData = this.f13065e0;
        if (z2) {
            mutableLiveData.setValue(new MultiSelectMode(true, true));
        } else {
            mutableLiveData.setValue(new MultiSelectMode(false, true));
        }
    }

    public boolean p0() {
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            return DeviceStatusSource.DefaultImpls.isCoverState$default(O(), false, 1, null) || CoverSyncHelper.isCoverSyncedDisplay$default(M(), false, 1, null);
        }
        return false;
    }

    public void p1(boolean z2) {
        this.M = z2;
    }

    public abstract void q(ArrayList arrayList, um.a aVar);

    public final boolean q0() {
        return S().getSupportColorButton() && h0().getHomeUp().getFolderSetting().getValue().getBgColorEnabled() && Color.alpha(this.f13085q) != 0;
    }

    public final void q1(DragEvent dragEvent) {
        if (dragEvent != null) {
            DragInfo dragInfoK = k(dragEvent);
            this.X = dragInfoK;
            LogTagBuildersKt.info(this, "setDragInfo " + dragInfoK);
        }
    }

    public final void r(int i6, List list) {
        Object next;
        AnimatorSet animatorSet;
        gi.k.m(list, "draggedItems");
        if (F()) {
            g2 g2Var = this.S;
            if (g2Var != null && (animatorSet = g2Var.f9377a.f9472u) != null) {
                animatorSet.end();
            }
            int size = list.size() + i6;
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = this.U;
            ArrayList arrayList3 = new ArrayList();
            Iterator it = arrayList2.iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                Object next2 = it.next();
                if (((c) next2).f13025b >= i6) {
                    arrayList3.add(next2);
                }
            }
            for (c cVar : nm.m.R0(arrayList3, new k0.i(24))) {
                if (cVar.f13025b != size) {
                    cVar.f13025b = size;
                    arrayList.add(cVar);
                }
                size++;
            }
            ArrayList arrayList4 = new ArrayList();
            for (cb.n nVar : this.f13073k) {
                Iterator it2 = arrayList2.iterator();
                do {
                    if (!it2.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it2.next();
                } while (!(((c) next).f13024a == nVar.d().getId()));
                c cVar2 = (c) next;
                if (cVar2 != null) {
                    int iE = nVar.e();
                    int i10 = cVar2.f13025b;
                    if (iE != i10) {
                        LogTagBuildersKt.info(this, "commit drag backup to " + i10 + " item: " + cVar2 + " " + d0());
                        nVar.i(cVar2.f13025b);
                        arrayList4.add(nVar);
                    }
                }
            }
            R().a(this.f13069i, arrayList4);
            a1(arrayList);
            arrayList2.clear();
        }
    }

    public boolean r0() {
        return (S0() || f0()) && this.P != 7;
    }

    public void r1(ArrayList arrayList) {
        if (F()) {
            this.W = -1;
            ArrayList arrayList2 = this.U;
            if (!arrayList2.isEmpty()) {
                return;
            }
            for (cb.n nVar : this.f13071j) {
                arrayList2.add(new c(String.valueOf(nVar.d().getLabel().getValue()), nVar.d().getId(), true, nVar.e()));
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                BaseItem baseItem = (BaseItem) it.next();
                if (J0(baseItem)) {
                    arrayList2.removeIf(new com.honeyspace.ui.common.widget.d(10, new ma.k(baseItem, 3)));
                }
            }
        }
    }

    public final void s(int i6) {
        List<DragItem> dragItems;
        DragItem dragItem;
        ArrayList arrayList = this.U;
        if (!arrayList.isEmpty()) {
            ArrayList arrayList2 = new ArrayList();
            int i10 = 0;
            for (c cVar : nm.m.R0(arrayList, new a0(3))) {
                if (cVar.f13025b != i10) {
                    LogTagBuildersKt.info(this, "restore drag backup to " + i10 + " item: " + cVar + " " + d0());
                    cVar.f13025b = i10;
                    arrayList2.add(new c(cVar.f13026c, cVar.f13024a, true, i10));
                }
                i10++;
            }
            a1(arrayList2);
            arrayList.clear();
            Y0(false);
        }
        DragInfo dragInfo = this.X;
        BaseItem item = (dragInfo == null || (dragItems = dragInfo.getDragItems()) == null || (dragItem = dragItems.get(0)) == null) ? null : dragItem.getItem();
        PendingItem pendingItem = item instanceof PendingItem ? (PendingItem) item : null;
        if (pendingItem != null) {
            this.f13066g0 = pendingItem;
            pendingItem.setRank(i6);
            um.c cVar2 = this.f13068h0;
            if (cVar2 == null) {
                gi.k.Z("startConfigActivity");
                throw null;
            }
            Intent component = new Intent("android.intent.action.CREATE_SHORTCUT").setComponent(pendingItem.getComponentName());
            gi.k.l(component, "Intent(Intent.ACTION_CRE…mponent(it.componentName)");
            cVar2.invoke(component);
        }
    }

    public boolean s0() {
        return this.G;
    }

    public final boolean s1(int i6, boolean z2, boolean z3, boolean z9) {
        int color;
        if (z2) {
            color = i6;
        } else {
            color = S().getColor(i6 > 0 ? i6 : 0);
        }
        int i10 = z2 ? this.f13087r | 8 : this.f13087r & (-9);
        int i11 = this.f13085q;
        if (i11 == color && i11 != -1 && this.f13087r == i10) {
            return false;
        }
        this.f13087r = i10;
        this.f13085q = color;
        R().f(this.f13069i, i6, this.f13087r);
        this.f13089s.invoke(Integer.valueOf(color), Boolean.valueOf(z3), Boolean.valueOf(z9));
        String strD0 = d0();
        StringBuilder sbS = android.support.v4.media.e.s("updateColor: ", i6, " ", color, " ");
        sbS.append(strD0);
        LogTagBuildersKt.info(this, sbS.toString());
        return true;
    }

    public void t() {
        LogTagBuildersKt.info(this, "endDrag: " + d0());
        this.Q.clear();
        this.U.clear();
        this.W = -1;
        this.X = null;
        this.f13082o0 = false;
    }

    public String t0() {
        return null;
    }

    public final void u(DropTarget dropTarget, DragInfo dragInfo) {
        gi.k.m(dropTarget, "dropTarget");
        gi.k.m(dragInfo, "dragInfo");
        DragType fromType = dragInfo.getFromType();
        ArrayList arrayList = this.V;
        LogTagBuildersKt.info(this, "endDrop dropTarget: " + dropTarget + " " + fromType + " " + arrayList.size() + " " + d0());
        boolean z2 = dragInfo.from(AppScreen.OpenFolder.INSTANCE) || dragInfo.from(HomeScreen.OpenFolder.INSTANCE);
        boolean z3 = z2 && dragInfo.from(Integer.valueOf(this.f13069i)) && J0(dragInfo.getDragItems().get(0).getItem());
        boolean z9 = z2 && !z3;
        if (Rune.Companion.getSUPPORT_FOLDER_LOCK() && c0() && this.f13072j0 && z9) {
            um.c cVar = this.f13078m0;
            List<DragItem> dragItems = dragInfo.getDragItems();
            ArrayList arrayList2 = new ArrayList(cn.n.u0(dragItems, 10));
            Iterator<T> it = dragItems.iterator();
            while (it.hasNext()) {
                arrayList2.add(((DragItem) it.next()).getItem());
            }
            cVar.invoke(arrayList2);
        }
        boolean zFrom = dragInfo.from(AppScreen.OpenFolder.INSTANCE);
        boolean zD = gi.k.d(dropTarget, DropTarget.HomeFolder.INSTANCE) ? true : gi.k.d(dropTarget, DropTarget.Hotseat.INSTANCE) ? true : gi.k.d(dropTarget, DropTarget.Workspace.INSTANCE);
        if (zFrom && (zD || (dropTarget instanceof DropTarget.AppsDragGuide))) {
            h();
            return;
        }
        n1();
        ObservableArrayList<cb.n> observableArrayList = this.f13071j;
        if (observableArrayList.size() < 2) {
            I0(true);
            return;
        }
        if (((dropTarget instanceof DropTarget.HomeFolder) || (dropTarget instanceof DropTarget.AppsFolder)) && z2) {
            if (z3) {
                cb.n nVarY = y(dragInfo.getDragItems().get(0).getItem());
                if (nVarY != null) {
                    if (dragInfo.getDragItems().get(0).getPageIndex() != nVarY.e() / (this.E * this.F)) {
                        D0(false);
                    }
                }
            } else {
                D0(true);
            }
        }
        this.X = null;
        this.f13082o0 = false;
        if (arrayList.isEmpty()) {
            return;
        }
        if (!gi.k.d(((cb.n) arrayList.get(0)).d(), dragInfo.getDragItems().get(0).getItem())) {
            arrayList.clear();
            return;
        }
        arrayList.clear();
        for (cb.n nVar : observableArrayList) {
            db.a aVarR = R();
            gi.k.l(nVar, "it");
            aVarR.b(nVar, this.f13069i);
        }
    }

    public final boolean u0() {
        return (!Rune.Companion.getSUPPORT_FOLDER_ICON_CACHE() || R0() || this.f13094u0) ? false : true;
    }

    public final void u1(float f10, boolean z2) {
        MutableLiveData mutableLiveData = this.A;
        if (!z2) {
            mutableLiveData.setValue(Float.valueOf(ExtensionFloat.INSTANCE.comp(f10)));
            return;
        }
        MutableLiveData mutableLiveData2 = this.C;
        float f11 = this.f13098y;
        mutableLiveData2.setValue(Float.valueOf(((1.0f - f11) * f10) + f11));
        float f12 = this.f13099z;
        mutableLiveData.setValue(Float.valueOf(((1.0f - f12) * f10) + f12));
    }

    public final void v(View view, PairAppsItem pairAppsItem, Context context) {
        IconState value;
        gi.k.m(view, "view");
        gi.k.m(pairAppsItem, "iconItem");
        gi.k.m(context, "context");
        MutableLiveData<IconState> iconState = pairAppsItem.getIconState();
        if ((iconState == null || (value = iconState.getValue()) == null || !value.isGrayOrDimState()) ? false : true) {
            return;
        }
        List<PairAppsItem.PairAppChildren> children = pairAppsItem.getChildren();
        ArrayList arrayList = new ArrayList();
        for (Object obj : children) {
            if (!MultiWindowUtils.INSTANCE.isSupportMultiWindow(context, ((PairAppsItem.PairAppChildren) obj).getComponentKey())) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((PairAppsItem.PairAppChildren) it.next()).getLabel());
        }
        if (arrayList2.isEmpty()) {
            U().getStartPairActivity().invoke(PairAppsItem.createStartIntentMessage$default(pairAppsItem, false, false, 3, null), pairAppsItem, view);
        } else {
            new RemovePairAppsDialog().setMessage(context, arrayList2).setCallback(new i1.a(14, this, pairAppsItem)).show(((Activity) context).getFragmentManager(), "");
        }
    }

    public void v0(HoneyState honeyState, boolean z2) {
        if (honeyState == null) {
            if (this.O instanceof AppScreen.Normal) {
                cb.h hVar = this.H;
                honeyState = hVar != null && hVar.f4424r ? AppScreen.OpenPopupFolder.INSTANCE : AppScreen.OpenFolder.INSTANCE;
            } else {
                cb.h hVar2 = this.H;
                honeyState = hVar2 != null && hVar2.f4424r ? HomeScreen.OpenPopupFolder.INSTANCE : HomeScreen.OpenFolder.INSTANCE;
            }
        }
        HoneyState honeyState2 = honeyState;
        LogTagBuildersKt.info(this, "goToOpenFolderState: " + honeyState2 + " " + d0());
        if (z2) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(W(), honeyState2, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
        } else {
            W().gotoScreen(honeyState2);
        }
    }

    public final void w(ArrayList arrayList) {
        ObservableArrayList observableArrayList;
        LogTagBuildersKt.info(this, "exitDrag: " + d0());
        Iterator it = arrayList.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            Object obj = null;
            observableArrayList = this.f13071j;
            if (!zHasNext) {
                break;
            }
            BaseItem baseItem = (BaseItem) it.next();
            if (J0(baseItem)) {
                for (Object obj2 : observableArrayList) {
                    if (((cb.n) obj2).d().getId() == baseItem.getId()) {
                        obj = obj2;
                        break;
                    }
                }
                cb.n nVar = (cb.n) obj;
                if (nVar != null) {
                    this.V.add(nVar);
                }
                observableArrayList.removeIf(new com.honeyspace.ui.common.widget.d(9, new ma.k(baseItem, 2)));
            }
        }
        int i6 = 0;
        for (Object obj3 : nm.m.R0(observableArrayList, new k0.i(27))) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            cb.n nVar2 = (cb.n) obj3;
            nVar2.i(i6);
            LogTagBuildersKt.info(this, "exitDrag sort item: " + nVar2 + " " + d0());
            i6 = i10;
        }
        Y0(false);
        t();
    }

    public void w1(String str) {
        gi.k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        MutableLiveData mutableLiveData = this.f13093u;
        if (gi.k.d(mutableLiveData.getValue(), str)) {
            return;
        }
        LogTagBuildersKt.info(this, "updateLabel: " + str + " " + d0());
        mutableLiveData.setValue(str);
        R().d(this.f13069i, str);
    }

    public void x0() {
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(W(), this.O, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
    }

    public void x1(Context context, cb.g gVar, FolderType folderType) {
        gi.k.m(context, "context");
        gi.k.m(gVar, EternalContract.EXTRA_DEVICE_TYPE);
        gi.k.m(folderType, "folderType");
        try {
            cb.h hVar = this.H;
            if ((hVar == null || hVar.b(context, this.E, this.F, folderType, gVar)) ? false : true) {
                LogTagBuildersKt.info(this, "skip update open folder layout " + context.getResources().getConfiguration());
                return;
            }
            Trace.beginSection("folder updateLayoutStyle");
            this.H = new cb.h(context, this.P, gVar, folderType, this.E, this.F);
            o1(k0());
            LogTagBuildersKt.info(this, "updateLayoutStyle: " + gVar + " " + folderType + " " + context.getResources().getConfiguration() + BinderChecker.LINE_PREFIX + d0());
        } finally {
            Trace.endSection();
        }
    }

    public final cb.n y(BaseItem baseItem) {
        Object next;
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        Iterator it = i0(this.f13071j).iterator();
        while (it.hasNext()) {
            next = it.next();
            if (baseItem.getId() == ((cb.n) next).d().getId()) {
                return (cb.n) next;
            }
        }
        next = null;
        return (cb.n) next;
    }

    public Object y0(PackageOperation packageOperation, Continuation continuation) {
        return z0(this, packageOperation, continuation);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0025  */
    public final void z() {
        boolean z2;
        View view;
        DragAnimationOperator dragAnimationOperator;
        DragAnimationOperator dragAnimationOperator2;
        DragInfo dragInfo = this.X;
        if (dragInfo != null) {
            View view2 = dragInfo.getDragItems().get(0).getView();
            if (view2 != null && (dragAnimationOperator2 = DragAnimationOperator.Companion.getDragAnimationOperator(view2)) != null) {
                z2 = dragAnimationOperator2.isDragAnimRunning();
            }
            if (!z2 || (view = dragInfo.getDragItems().get(0).getView()) == null || (dragAnimationOperator = DragAnimationOperator.Companion.getDragAnimationOperator(view)) == null) {
                return;
            }
            dragAnimationOperator.finish();
        }
    }
}
