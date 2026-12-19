package com.honeyspace.ui.honeypots.hotseat.viewmodel;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.os.UserHandle;
import android.support.v4.media.e;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import cc.c;
import cc.f;
import com.android.systemui.shared.system.MultiWindowManagerWrapper;
import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.reflection.UserManagerReflection;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.BadgeDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.dex.ExclusiveTasksKt;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.common.widget.d;
import dagger.hilt.android.qualifiers.ApplicationContext;
import dc.m;
import gc.a;
import gc.b;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import javax.inject.Inject;
import jc.j1;
import jc.m1;
import jc.n1;
import jc.q1;
import jc.s1;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;
import yc.g;

/* JADX INFO: loaded from: classes2.dex */
public final class RunningTaskViewModel extends ViewModel implements LogTag {
    public final MutableStateFlow A;
    public final StateFlow B;
    public final MutableLiveData C;
    public final MutableStateFlow D;
    public final StateFlow E;
    public final String F;
    public final MutableStateFlow G;
    public final StateFlow H;
    public int I;
    public int J;
    public int K;

    @Inject
    public DisplayHelper displayHelper;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f7023e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final b f7024h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final a f7025i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneyActionController f7026j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneySharedData f7027k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final BadgeDataSource f7028l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final f f7029m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final GlobalSettingsDataSource f7030n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final CombinedDexInfo f7031o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final SALogging f7032p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final c f7033q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final QuickOptionUtil f7034r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final PackageEventOperator f7035s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final UserManagerReflection f7036t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final String f7037u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final ArrayList f7038v;
    public final MutableLiveData w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final MutableLiveData f7039x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final MutableStateFlow f7040y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final MutableStateFlow f7041z;

    @Inject
    public RunningTaskViewModel(@ApplicationContext Context context, b bVar, a aVar, HoneyActionController honeyActionController, HoneySharedData honeySharedData, BadgeDataSource badgeDataSource, f fVar, GlobalSettingsDataSource globalSettingsDataSource, CombinedDexInfo combinedDexInfo, SALogging sALogging, c cVar, QuickOptionUtil quickOptionUtil, PackageEventOperator<g> packageEventOperator, UserManagerReflection userManagerReflection) {
        k.m(context, "context");
        k.m(bVar, "runningTaskRepository");
        k.m(aVar, "hotseatRepository");
        k.m(honeyActionController, "honeyActionController");
        k.m(honeySharedData, "honeySharedData");
        k.m(badgeDataSource, "badgeDataSource");
        k.m(fVar, "taskUtil");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(combinedDexInfo, "combinedDexInfo");
        k.m(sALogging, "saLogging");
        k.m(cVar, "previewPresenter");
        k.m(quickOptionUtil, "quickOptionUtil");
        k.m(packageEventOperator, "packageEventOperator");
        k.m(userManagerReflection, "userManagerReflection");
        this.f7023e = context;
        this.f7024h = bVar;
        this.f7025i = aVar;
        this.f7026j = honeyActionController;
        this.f7027k = honeySharedData;
        this.f7028l = badgeDataSource;
        this.f7029m = fVar;
        this.f7030n = globalSettingsDataSource;
        this.f7031o = combinedDexInfo;
        this.f7032p = sALogging;
        this.f7033q = cVar;
        this.f7034r = quickOptionUtil;
        this.f7035s = packageEventOperator;
        this.f7036t = userManagerReflection;
        this.f7037u = "RunningTaskViewModel";
        this.f7038v = new ArrayList();
        MutableLiveData mutableLiveData = new MutableLiveData(17);
        this.w = mutableLiveData;
        this.f7039x = mutableLiveData;
        MutableStateFlow state = HoneySharedDataKt.getState(honeySharedData, "MoreTaskVisible");
        state = state == null ? StateFlowKt.MutableStateFlow(Boolean.FALSE) : state;
        this.f7040y = state;
        this.f7041z = state;
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(new ArrayList());
        this.A = MutableStateFlow;
        this.B = FlowKt.asStateFlow(MutableStateFlow);
        this.C = new MutableLiveData(new IconStyle(48, true, 0, 0, 0, 0, 0.0f, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 24572, null));
        MutableStateFlow MutableStateFlow2 = StateFlowKt.MutableStateFlow(0);
        this.D = MutableStateFlow2;
        this.E = FlowKt.asStateFlow(MutableStateFlow2);
        this.F = "com.sec.android.app.sbrowser/com.sec.android.app.sbrowser.webapp.WebApkActivity";
        MutableStateFlow MutableStateFlow3 = StateFlowKt.MutableStateFlow(0);
        this.G = MutableStateFlow3;
        this.H = FlowKt.asStateFlow(MutableStateFlow3);
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new j1(this, null), 3, null);
    }

    /* JADX WARN: Code duplicated, block: B:101:0x01d6  */
    /* JADX WARN: Code duplicated, block: B:102:0x01e8  */
    /* JADX WARN: Code duplicated, block: B:104:0x01eb A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:105:0x01ed  */
    /* JADX WARN: Code duplicated, block: B:106:0x01f2  */
    /* JADX WARN: Code duplicated, block: B:109:0x01fb  */
    /* JADX WARN: Code duplicated, block: B:110:0x020b  */
    /* JADX WARN: Code duplicated, block: B:111:0x020d  */
    /* JADX WARN: Code duplicated, block: B:114:0x0214  */
    /* JADX WARN: Code duplicated, block: B:115:0x0230  */
    /* JADX WARN: Code duplicated, block: B:117:0x023f  */
    /* JADX WARN: Code duplicated, block: B:126:0x01a2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:54:0x012f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:55:0x0131  */
    /* JADX WARN: Code duplicated, block: B:65:0x015c  */
    /* JADX WARN: Code duplicated, block: B:70:0x016b  */
    /* JADX WARN: Code duplicated, block: B:79:0x019c  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code duplicated, block: B:84:0x01a9  */
    /* JADX WARN: Code duplicated, block: B:86:0x01ac A[Catch: NameNotFoundException -> 0x01a7, NullPointerException -> 0x01ba, TryCatch #6 {NameNotFoundException -> 0x01a7, NullPointerException -> 0x01ba, blocks: (B:81:0x01a2, B:86:0x01ac), top: B:126:0x01a2 }] */
    /* JADX WARN: Code duplicated, block: B:99:0x01d3  */
    public static final Object a(RunningTaskViewModel runningTaskViewModel, g gVar, Continuation continuation) {
        n1 n1Var;
        RunningTaskViewModel runningTaskViewModel2;
        Object obj;
        g gVar2;
        ApplicationInfo applicationInfo;
        ComponentName componentName;
        PackageManager packageManager;
        ActivityInfo activityInfo;
        boolean z2;
        boolean z3;
        ComponentName componentName2;
        g gVarC;
        IconItem iconItem;
        String strFlattenToString;
        Bundle bundle;
        String string;
        String packageName;
        ActivityInfo activityInfo2;
        Bundle bundle2;
        Bundle bundle3;
        runningTaskViewModel.getClass();
        if (continuation instanceof n1) {
            n1Var = (n1) continuation;
            int i6 = n1Var.f15346k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                n1Var.f15346k = i6 - Integer.MIN_VALUE;
            } else {
                n1Var = new n1(runningTaskViewModel, continuation);
            }
        } else {
            n1Var = new n1(runningTaskViewModel, continuation);
        }
        Object obj2 = n1Var.f15344i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = n1Var.f15346k;
        n nVar = n.f17980a;
        if (i10 == 0) {
            uh.a.l0(obj2);
            ComponentName componentNameA = gVar.a();
            if (componentNameA == null || (!ExclusiveTasksKt.checkExclusiveTask(componentNameA) && !gVar.d())) {
                ComponentName componentNameA2 = gVar.a();
                UserHandle userHandleSemOf = UserHandle.semOf(gVar.f());
                k.l(userHandleSemOf, "semOf(event.userId)");
                n1Var.f15342e = runningTaskViewModel;
                n1Var.f15343h = gVar;
                n1Var.f15346k = 1;
                Object objG = ((m) runningTaskViewModel.f7025i).g(componentNameA2, userHandleSemOf, n1Var);
                if (objG == coroutine_suspended) {
                    return coroutine_suspended;
                }
                runningTaskViewModel2 = runningTaskViewModel;
                obj = objG;
                gVar2 = gVar;
            }
            return nVar;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        g gVar3 = n1Var.f15343h;
        RunningTaskViewModel runningTaskViewModel3 = n1Var.f15342e;
        uh.a.l0(obj2);
        runningTaskViewModel2 = runningTaskViewModel3;
        gVar2 = gVar3;
        obj = obj2;
        if (obj == null) {
            if (runningTaskViewModel2.d(gVar2.e()) == null) {
                StringBuilder sb2 = new StringBuilder("addRunningTaskApp() Enter  taskId=");
                int i11 = gVar2.f26066e;
                sb2.append(i11);
                sb2.append(", userId=");
                int i12 = gVar2.f26067h;
                sb2.append(i12);
                sb2.append(", cn=");
                ComponentName componentName3 = gVar2.f26068i;
                sb2.append(componentName3);
                LogTagBuildersKt.info(runningTaskViewModel2, sb2.toString());
                if (runningTaskViewModel2.f7031o.getPrimaryDisplayId() == gVar2.f26072m) {
                    f fVar = runningTaskViewModel2.f7029m;
                    ComponentName componentNameA3 = fVar.a(i12, componentName3);
                    boolean zC = fVar.c(componentName3);
                    Context context = fVar.f4509e;
                    PackageManager packageManager2 = context.getPackageManager();
                    boolean z9 = false;
                    if (componentNameA3 != null) {
                        try {
                            applicationInfo = packageManager2.getActivityInfo(componentNameA3, 128).applicationInfo;
                        } catch (PackageManager.NameNotFoundException e3) {
                            e3.printStackTrace();
                        } catch (NullPointerException unused) {
                            LogTagBuildersKt.errorInfo(fVar, "isMultiInstanceMainActivityIgnore occur NullPointerException!! cName=" + componentNameA3);
                        }
                    } else {
                        applicationInfo = null;
                    }
                    if (applicationInfo != null && (bundle3 = applicationInfo.metaData) != null) {
                        z9 = bundle3.getBoolean("com.samsung.android.dex.mainactivity.ignore", false);
                    }
                    if (componentNameA3 != null && zC && z9) {
                        if (k.d(componentName3 != null ? componentName3.flattenToString() : null, componentNameA3.flattenToString())) {
                            StringBuilder sbS = e.s("addRunningTaskApp() MultiInstance Main activity shows dummy. ignored it!!!::taskId=", i11, ", userId=", i12, ", cn=");
                            sbS.append(componentName3);
                            LogTagBuildersKt.info(runningTaskViewModel2, sbS.toString());
                        } else {
                            if (componentNameA3 != null) {
                                activityInfo2 = context.getPackageManager().getActivityInfo(componentNameA3, 128);
                                if (activityInfo2 != null) {
                                    string = null;
                                } else {
                                    string = null;
                                }
                                if (string != null) {
                                    componentName = null;
                                } else {
                                    componentName = null;
                                }
                            } else {
                                componentName = null;
                            }
                            if (zC) {
                                packageManager = context.getPackageManager();
                                if (componentName3 != null) {
                                    activityInfo = packageManager.getActivityInfo(componentName3, 128);
                                } else {
                                    activityInfo = null;
                                }
                                if (activityInfo != null) {
                                    z3 = false;
                                } else {
                                    z3 = false;
                                }
                                if (z3) {
                                    StringBuilder sbS2 = e.s("addRunningTaskApp() MultiInstance specific activity shows dummy. ignored it!!!::taskId=", i11, ", userId=", i12, ", cn=");
                                    sbS2.append(componentName3);
                                    LogTagBuildersKt.info(runningTaskViewModel2, sbS2.toString());
                                } else {
                                    if (componentNameA3 != null) {
                                        if (componentName3 != null) {
                                            strFlattenToString = componentName3.flattenToString();
                                        } else {
                                            strFlattenToString = null;
                                        }
                                        if (k.d(strFlattenToString, runningTaskViewModel2.F)) {
                                            StringBuilder sbS3 = e.s("addRunningTaskApp() WebApkActivity should not combined. taskId=", i11, ", userId=", i12, ", cn=");
                                            sbS3.append(componentName3);
                                            LogTagBuildersKt.info(runningTaskViewModel2, sbS3.toString());
                                            componentName2 = componentName3;
                                        } else {
                                            componentName2 = componentNameA3;
                                        }
                                    } else {
                                        componentName2 = componentName3;
                                    }
                                    gVarC = runningTaskViewModel2.c(i12, componentName2);
                                    if (gVarC == null) {
                                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(runningTaskViewModel2), null, null, new m1(gVar2.f26066e, componentName2, runningTaskViewModel2, gVar2, null, zC), 3, null);
                                        gVar2.f26077r = true;
                                    } else {
                                        iconItem = gVarC.f26073n;
                                        k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                                        if (((AppItem) iconItem).getRunningTaskId() != i11) {
                                            runningTaskViewModel2.h(gVarC, i11, gVar2.f26069j);
                                        }
                                    }
                                }
                            } else {
                                packageManager = context.getPackageManager();
                                if (componentName3 != null) {
                                    activityInfo = packageManager.getActivityInfo(componentName3, 128);
                                } else {
                                    activityInfo = null;
                                }
                                if (activityInfo != null) {
                                    z3 = false;
                                } else {
                                    z3 = false;
                                }
                                if (z3) {
                                    StringBuilder sbS4 = e.s("addRunningTaskApp() MultiInstance specific activity shows dummy. ignored it!!!::taskId=", i11, ", userId=", i12, ", cn=");
                                    sbS4.append(componentName3);
                                    LogTagBuildersKt.info(runningTaskViewModel2, sbS4.toString());
                                } else {
                                    if (componentNameA3 != null) {
                                        if (componentName3 != null) {
                                            strFlattenToString = componentName3.flattenToString();
                                        } else {
                                            strFlattenToString = null;
                                        }
                                        if (k.d(strFlattenToString, runningTaskViewModel2.F)) {
                                            StringBuilder sbS5 = e.s("addRunningTaskApp() WebApkActivity should not combined. taskId=", i11, ", userId=", i12, ", cn=");
                                            sbS5.append(componentName3);
                                            LogTagBuildersKt.info(runningTaskViewModel2, sbS5.toString());
                                            componentName2 = componentName3;
                                        } else {
                                            componentName2 = componentNameA3;
                                        }
                                    } else {
                                        componentName2 = componentName3;
                                    }
                                    gVarC = runningTaskViewModel2.c(i12, componentName2);
                                    if (gVarC == null) {
                                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(runningTaskViewModel2), null, null, new m1(gVar2.f26066e, componentName2, runningTaskViewModel2, gVar2, null, zC), 3, null);
                                        gVar2.f26077r = true;
                                    } else {
                                        iconItem = gVarC.f26073n;
                                        k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                                        if (((AppItem) iconItem).getRunningTaskId() != i11) {
                                            runningTaskViewModel2.h(gVarC, i11, gVar2.f26069j);
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        if (componentNameA3 != null) {
                            try {
                                activityInfo2 = context.getPackageManager().getActivityInfo(componentNameA3, 128);
                                if (activityInfo2 != null || (bundle2 = activityInfo2.metaData) == null) {
                                    string = null;
                                } else {
                                    string = bundle2.getString("com.samsung.android.multiwindow.activity.alias.targetactivity");
                                }
                            } catch (PackageManager.NameNotFoundException e10) {
                                e10.printStackTrace();
                            } catch (NullPointerException unused2) {
                                LogTagBuildersKt.errorInfo(fVar, "getMultiInstanceLaunchActivity occur NullPointerException!! cName=" + componentNameA3);
                            }
                            if (string != null || (packageName = componentNameA3.getPackageName()) == null) {
                                componentName = null;
                            } else {
                                componentName = new ComponentName(packageName, string);
                            }
                        } else {
                            componentName = null;
                        }
                        if (zC || componentName == null) {
                            packageManager = context.getPackageManager();
                            if (componentName3 != null) {
                                try {
                                    activityInfo = packageManager.getActivityInfo(componentName3, 128);
                                } catch (PackageManager.NameNotFoundException e11) {
                                    e = e11;
                                    z2 = false;
                                    e.printStackTrace();
                                    z3 = z2;
                                    if (z3) {
                                        StringBuilder sbS6 = e.s("addRunningTaskApp() MultiInstance specific activity shows dummy. ignored it!!!::taskId=", i11, ", userId=", i12, ", cn=");
                                        sbS6.append(componentName3);
                                        LogTagBuildersKt.info(runningTaskViewModel2, sbS6.toString());
                                    } else {
                                        if (componentNameA3 != null) {
                                            if (componentName3 != null) {
                                                strFlattenToString = componentName3.flattenToString();
                                            } else {
                                                strFlattenToString = null;
                                            }
                                            if (k.d(strFlattenToString, runningTaskViewModel2.F)) {
                                                StringBuilder sbS7 = e.s("addRunningTaskApp() WebApkActivity should not combined. taskId=", i11, ", userId=", i12, ", cn=");
                                                sbS7.append(componentName3);
                                                LogTagBuildersKt.info(runningTaskViewModel2, sbS7.toString());
                                                componentName2 = componentName3;
                                            } else {
                                                componentName2 = componentNameA3;
                                            }
                                        } else {
                                            componentName2 = componentName3;
                                        }
                                        gVarC = runningTaskViewModel2.c(i12, componentName2);
                                        if (gVarC == null) {
                                            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(runningTaskViewModel2), null, null, new m1(gVar2.f26066e, componentName2, runningTaskViewModel2, gVar2, null, zC), 3, null);
                                            gVar2.f26077r = true;
                                        } else {
                                            iconItem = gVarC.f26073n;
                                            k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                                            if (((AppItem) iconItem).getRunningTaskId() != i11) {
                                                runningTaskViewModel2.h(gVarC, i11, gVar2.f26069j);
                                            }
                                        }
                                    }
                                    return nVar;
                                } catch (NullPointerException unused3) {
                                    z2 = false;
                                    LogTagBuildersKt.info(fVar, "isDeXSpecificActivityIgnore occur NullPointerException!! cName=" + componentName3);
                                    z3 = z2;
                                    if (z3) {
                                        StringBuilder sbS8 = e.s("addRunningTaskApp() MultiInstance specific activity shows dummy. ignored it!!!::taskId=", i11, ", userId=", i12, ", cn=");
                                        sbS8.append(componentName3);
                                        LogTagBuildersKt.info(runningTaskViewModel2, sbS8.toString());
                                    } else {
                                        if (componentNameA3 != null) {
                                            if (componentName3 != null) {
                                                strFlattenToString = componentName3.flattenToString();
                                            } else {
                                                strFlattenToString = null;
                                            }
                                            if (k.d(strFlattenToString, runningTaskViewModel2.F)) {
                                                StringBuilder sbS9 = e.s("addRunningTaskApp() WebApkActivity should not combined. taskId=", i11, ", userId=", i12, ", cn=");
                                                sbS9.append(componentName3);
                                                LogTagBuildersKt.info(runningTaskViewModel2, sbS9.toString());
                                                componentName2 = componentName3;
                                            } else {
                                                componentName2 = componentNameA3;
                                            }
                                        } else {
                                            componentName2 = componentName3;
                                        }
                                        gVarC = runningTaskViewModel2.c(i12, componentName2);
                                        if (gVarC == null) {
                                            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(runningTaskViewModel2), null, null, new m1(gVar2.f26066e, componentName2, runningTaskViewModel2, gVar2, null, zC), 3, null);
                                            gVar2.f26077r = true;
                                        } else {
                                            iconItem = gVarC.f26073n;
                                            k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                                            if (((AppItem) iconItem).getRunningTaskId() != i11) {
                                                runningTaskViewModel2.h(gVarC, i11, gVar2.f26069j);
                                            }
                                        }
                                    }
                                    return nVar;
                                }
                            } else {
                                activityInfo = null;
                            }
                            if (activityInfo != null || (bundle = activityInfo.metaData) == null) {
                                z3 = false;
                            } else {
                                z2 = false;
                                try {
                                    z3 = bundle.getBoolean("com.samsung.android.dex.specificactivity.ignore", false);
                                } catch (PackageManager.NameNotFoundException e12) {
                                    e = e12;
                                    e.printStackTrace();
                                    z3 = z2;
                                } catch (NullPointerException unused4) {
                                    LogTagBuildersKt.info(fVar, "isDeXSpecificActivityIgnore occur NullPointerException!! cName=" + componentName3);
                                    z3 = z2;
                                }
                            }
                            if (z3) {
                                StringBuilder sbS10 = e.s("addRunningTaskApp() MultiInstance specific activity shows dummy. ignored it!!!::taskId=", i11, ", userId=", i12, ", cn=");
                                sbS10.append(componentName3);
                                LogTagBuildersKt.info(runningTaskViewModel2, sbS10.toString());
                            } else {
                                if (componentNameA3 != null) {
                                    if (componentName3 != null) {
                                        strFlattenToString = componentName3.flattenToString();
                                    } else {
                                        strFlattenToString = null;
                                    }
                                    if (k.d(strFlattenToString, runningTaskViewModel2.F)) {
                                        StringBuilder sbS11 = e.s("addRunningTaskApp() WebApkActivity should not combined. taskId=", i11, ", userId=", i12, ", cn=");
                                        sbS11.append(componentName3);
                                        LogTagBuildersKt.info(runningTaskViewModel2, sbS11.toString());
                                        componentName2 = componentName3;
                                    } else {
                                        componentName2 = componentNameA3;
                                    }
                                } else {
                                    componentName2 = componentName3;
                                }
                                gVarC = runningTaskViewModel2.c(i12, componentName2);
                                if (gVarC == null) {
                                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(runningTaskViewModel2), null, null, new m1(gVar2.f26066e, componentName2, runningTaskViewModel2, gVar2, null, zC), 3, null);
                                    gVar2.f26077r = true;
                                } else {
                                    iconItem = gVarC.f26073n;
                                    k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                                    if (((AppItem) iconItem).getRunningTaskId() != i11) {
                                        runningTaskViewModel2.h(gVarC, i11, gVar2.f26069j);
                                    }
                                }
                            }
                        } else {
                            if (k.d(componentName3 != null ? componentName3.flattenToString() : null, componentName.flattenToString())) {
                                StringBuilder sbS12 = e.s("addRunningTaskApp() MultiInstance Launch activity shows dummy. ignored it!!!::taskId=", i11, ", userId=", i12, ", cn=");
                                sbS12.append(componentName3);
                                sbS12.append(", isMultiInstance=");
                                sbS12.append(zC);
                                LogTagBuildersKt.info(runningTaskViewModel2, sbS12.toString());
                            } else {
                                packageManager = context.getPackageManager();
                                if (componentName3 != null) {
                                    activityInfo = packageManager.getActivityInfo(componentName3, 128);
                                } else {
                                    activityInfo = null;
                                }
                                if (activityInfo != null) {
                                    z3 = false;
                                } else {
                                    z3 = false;
                                }
                                if (z3) {
                                    StringBuilder sbS13 = e.s("addRunningTaskApp() MultiInstance specific activity shows dummy. ignored it!!!::taskId=", i11, ", userId=", i12, ", cn=");
                                    sbS13.append(componentName3);
                                    LogTagBuildersKt.info(runningTaskViewModel2, sbS13.toString());
                                } else {
                                    if (componentNameA3 != null) {
                                        if (componentName3 != null) {
                                            strFlattenToString = componentName3.flattenToString();
                                        } else {
                                            strFlattenToString = null;
                                        }
                                        if (k.d(strFlattenToString, runningTaskViewModel2.F)) {
                                            StringBuilder sbS14 = e.s("addRunningTaskApp() WebApkActivity should not combined. taskId=", i11, ", userId=", i12, ", cn=");
                                            sbS14.append(componentName3);
                                            LogTagBuildersKt.info(runningTaskViewModel2, sbS14.toString());
                                            componentName2 = componentName3;
                                        } else {
                                            componentName2 = componentNameA3;
                                        }
                                    } else {
                                        componentName2 = componentName3;
                                    }
                                    gVarC = runningTaskViewModel2.c(i12, componentName2);
                                    if (gVarC == null) {
                                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(runningTaskViewModel2), null, null, new m1(gVar2.f26066e, componentName2, runningTaskViewModel2, gVar2, null, zC), 3, null);
                                        gVar2.f26077r = true;
                                    } else {
                                        iconItem = gVarC.f26073n;
                                        k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                                        if (((AppItem) iconItem).getRunningTaskId() != i11) {
                                            runningTaskViewModel2.h(gVarC, i11, gVar2.f26069j);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                runningTaskViewModel2.i(gVar2.b(), gVar2.e());
            }
        }
        return nVar;
    }

    public static final void b(RunningTaskViewModel runningTaskViewModel, int i6) {
        g gVarD = runningTaskViewModel.d(i6);
        if (gVarD == null) {
            LogTagBuildersKt.info(runningTaskViewModel, "removeRunningTaskApp()::Stop  Not in the list!!  taskId=" + i6);
            return;
        }
        IconItem iconItem = gVarD.f26073n;
        if (iconItem == null) {
            throw new IllegalStateException("Invalid app item".toString());
        }
        AppItem appItem = (AppItem) iconItem;
        int size = appItem.getRunningTaskIdList().size();
        f fVar = runningTaskViewModel.f7029m;
        int i10 = 0;
        if (size <= 1) {
            if (!appItem.removeTaskId(i6)) {
                runningTaskViewModel.f7038v.removeIf(new d(14, new q1(i10, gVarD)));
            }
            runningTaskViewModel.g();
        } else {
            appItem.removeTaskId(i6);
            Integer num = appItem.getRunningTaskIdList().get(0);
            k.l(num, "appItem.runningTaskIdList[0]");
            appItem.setRunningTaskId(num.intValue());
            int runningTaskId = appItem.getRunningTaskId();
            ActivityManager.RunningTaskInfo runningTaskInfoB = fVar.b(appItem.getRunningTaskId());
            runningTaskViewModel.i(runningTaskInfoB != null ? runningTaskInfoB.taskDescription : null, runningTaskId);
        }
        IconItem iconItem2 = gVarD.f26073n;
        k.k(iconItem2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
        AppItem appItem2 = (AppItem) iconItem2;
        if (appItem2.getRunningTaskIdList().size() > 1) {
            int runningTaskId2 = appItem2.getRunningTaskId();
            ActivityManager.RunningTaskInfo runningTaskInfoB2 = fVar.b(appItem2.getRunningTaskId());
            runningTaskViewModel.i(runningTaskInfoB2 != null ? runningTaskInfoB2.taskDescription : null, runningTaskId2);
        }
    }

    public final g c(int i6, ComponentName componentName) {
        Object next;
        Iterator it = this.f7038v.iterator();
        while (it.hasNext()) {
            next = it.next();
            g gVar = (g) next;
            IconItem iconItem = gVar.f26073n;
            k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            if (k.d(((AppItem) iconItem).getComponent().getComponentName(), componentName) && gVar.f26067h == i6) {
                return (g) next;
            }
        }
        next = null;
        return (g) next;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x003a  */
    public final g d(int i6) {
        Object next;
        boolean z2;
        Iterator it = this.f7038v.iterator();
        while (it.hasNext()) {
            next = it.next();
            g gVar = (g) next;
            IconItem iconItem = gVar.f26073n;
            k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            if (((AppItem) iconItem).getRunningTaskId() != i6) {
                IconItem iconItem2 = gVar.f26073n;
                k.k(iconItem2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                if (((AppItem) iconItem2).getRunningTaskIdList().contains(Integer.valueOf(i6))) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            } else {
                z2 = true;
            }
            if (z2) {
                return (g) next;
            }
        }
        next = null;
        return (g) next;
    }

    public final void e(int i6, View view, IconItem iconItem) {
        if (QuickOptionUtil.Companion.isShowQuickOption()) {
            this.f7034r.close();
            return;
        }
        OverlayAppsHelper.INSTANCE.notifyCloseOverlayApps(ViewModelKt.getViewModelScope(this), this.f7027k);
        if (this.f7031o.isDockedTaskbar().getValue().booleanValue()) {
            this.f7032p.loggingForLaunchingIconDeX(this.f7023e, "900", SALogging.Constants.Event.NEW_DEX_CLICK_ICON_IN_TASKBAR, i6, SALogging.Constants.Detail.NEW_DEX_RUNNING_ITEM_POSITION, iconItem);
        }
        AppItem appItem = (AppItem) iconItem;
        boolean zIsRunning = appItem.isRunning();
        HoneyActionController honeyActionController = this.f7026j;
        if (zIsRunning) {
            int size = appItem.getRunningTaskIdList().size();
            c cVar = this.f7033q;
            if (size > 1) {
                cVar.b(view, PanelState.OPEN);
                return;
            }
            cVar.f4501g = true;
            cVar.b(null, PanelState.CLOSE);
            int runningTaskId = appItem.getRunningTaskId();
            f fVar = this.f7029m;
            fVar.getClass();
            if (!f.e(runningTaskId) || fVar.d(appItem.getRunningTaskId())) {
                LogTagBuildersKt.info(this, "itemClick(start) - " + appItem.getComponent().getComponentName());
                um.f startActivity = honeyActionController.getStartActivity();
                Context context = view.getContext();
                k.l(context, "view.context");
                startActivity.invoke(context, null, iconItem);
            } else {
                LogTagBuildersKt.info(this, "itemClick(minimize) - " + appItem.getComponent().getComponentName());
                MultiWindowManagerWrapper.getInstance().minimizeTaskById(appItem.getRunningTaskId());
            }
        } else {
            view.setTooltipText(null);
            um.f startActivity2 = honeyActionController.getStartActivity();
            Context context2 = view.getContext();
            k.l(context2, "view.context");
            startActivity2.invoke(context2, null, iconItem);
        }
        f(PanelState.CLOSE);
    }

    public final void f(PanelState panelState) {
        k.m(panelState, "state");
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new s1(this, panelState, null), 3, null);
    }

    public final void g() {
        this.A.setValue(nm.m.W0(this.f7038v));
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7037u;
    }

    public final void h(g gVar, int i6, ActivityManager.TaskDescription taskDescription) {
        if (taskDescription == null) {
            return;
        }
        IconItem iconItem = gVar.f26073n;
        k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
        ((AppItem) iconItem).addTaskId(i6);
        ArrayList arrayList = this.f7038v;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            if (k.d(arrayList.get(i10), gVar)) {
                arrayList.remove(i10);
                arrayList.add(i10, gVar);
                break;
            }
        }
        g();
    }

    public final void i(ActivityManager.TaskDescription taskDescription, int i6) {
        g gVarD = d(i6);
        if (gVarD != null) {
            h(gVarD, i6, taskDescription);
            return;
        }
        LogTagBuildersKt.info(this, "updateRunningTaskApp()::Update  Not in the list!! taskId=" + i6);
    }

    @Override // androidx.lifecycle.ViewModel
    public final void onCleared() {
        super.onCleared();
        LogTagBuildersKt.info(this, "onCleared");
    }
}
