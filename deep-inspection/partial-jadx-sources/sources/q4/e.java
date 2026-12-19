package q4;

import android.content.Context;
import android.graphics.drawable.ColorDrawable;
import android.os.Looper;
import android.util.Log;
import android.view.Choreographer;
import android.view.InputEvent;
import android.view.View;
import android.view.ViewGroup;
import androidx.lifecycle.Lifecycle;
import androidx.preference.Preference;
import androidx.preference.SwitchPreferenceCompat;
import com.android.quickstep.RecentsActivity;
import com.android.systemui.shared.system.InputChannelCompat;
import com.android.systemui.shared.system.InputMonitorCompat;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.GestureInputHandler;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.RecentScreen;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.search.ui.setting.SearchLocationSettingActivity;
import com.honeyspace.search.ui.setting.SearchMainSettingActivity;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.honeypots.suggestedapps.viewmodel.SuggestedAppsViewModel;
import com.honeyspace.ui.honeypots.taskbar.presentation.TaskbarView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.sec.android.app.launcher.R;
import com.sec.android.app.launcher.globalgesture.TouchInteractionService;
import g9.b2;
import g9.g3;
import g9.t2;
import ie.q1;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.MutableSharedFlow;
import xd.f1;

/* JADX INFO: loaded from: classes.dex */
public final class e implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20520e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f20521h;

    public /* synthetic */ e(int i6, Object obj) {
        this.f20520e = i6;
        this.f20521h = obj;
    }

    public final Object a(int i6, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i10 = this.f20520e;
        Object obj = this.f20521h;
        switch (i10) {
            case 10:
                g3 g3Var = (g3) obj;
                MutableSharedFlow mutableSharedFlow = g3Var.f11735j;
                int i11 = g3Var.f11764l;
                g3Var.f11764l = i11 + 1;
                Object objEmit = mutableSharedFlow.emit(Boxing.boxInt(i11), continuation);
                return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : nVar;
            case 22:
                ie.u uVar = (ie.u) obj;
                LogTagBuildersKt.info(uVar, "collect leashRunningTaskId : " + i6);
                uVar.f14484o = i6;
                return nVar;
            default:
                ((TaskListViewModel) obj).N.setValue(Boxing.boxInt(i6));
                return nVar;
        }
    }

    public final Object b(PackageOperation packageOperation, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f20520e;
        Object obj = this.f20521h;
        switch (i6) {
            case 7:
                if (!(packageOperation instanceof PackageOperation.Added ? true : packageOperation instanceof PackageOperation.Removed)) {
                    return nVar;
                }
                g9.n0 n0Var = (g9.n0) obj;
                Log.i(n0Var.f11885l, "package changed");
                int i10 = n0Var.D;
                n0Var.D = i10 + 1;
                Object objEmit = n0Var.f11735j.emit(Boxing.boxInt(i10), continuation);
                return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : nVar;
            default:
                if (!(packageOperation instanceof PackageOperation.Added ? true : packageOperation instanceof PackageOperation.Removed ? true : packageOperation instanceof PackageOperation.Changed)) {
                    return nVar;
                }
                t2 t2Var = (t2) obj;
                LogTagBuildersKt.info(t2Var, "package changed");
                MutableSharedFlow mutableSharedFlow = t2Var.f11735j;
                int i11 = t2Var.f11990m;
                t2Var.f11990m = i11 + 1;
                Object objEmit2 = mutableSharedFlow.emit(Boxing.boxInt(i11), continuation);
                return objEmit2 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit2 : nVar;
        }
    }

    public final Object c(Boolean bool, Continuation continuation) {
        int i6;
        mm.n nVar = mm.n.f17980a;
        int i10 = this.f20520e;
        Object obj = this.f20521h;
        switch (i10) {
            case 5:
                f9.f fVar = (f9.f) obj;
                gi.k.l(bool, "isFold");
                if (bool.booleanValue()) {
                    fVar.getClass();
                    i6 = 0;
                } else {
                    i6 = fVar.f10509h;
                }
                fVar.f10512k = i6;
                fVar.a();
                break;
            case 12:
                gi.k.l(bool, "isFold");
                if (bool.booleanValue()) {
                    SearchLocationSettingActivity searchLocationSettingActivity = (SearchLocationSettingActivity) obj;
                    LogTagBuildersKt.info(searchLocationSettingActivity, "foldFlow : finish");
                    searchLocationSettingActivity.finish();
                }
                break;
            default:
                gi.k.l(bool, "isFold");
                if (bool.booleanValue()) {
                    SearchMainSettingActivity searchMainSettingActivity = (SearchMainSettingActivity) obj;
                    LogTagBuildersKt.info(searchMainSettingActivity, "foldFlow : finish");
                    searchMainSettingActivity.finish();
                }
                break;
        }
        return nVar;
    }

    public final Object d(Integer num) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f20520e;
        boolean z2 = false;
        Object obj = this.f20521h;
        switch (i6) {
            case 0:
                i iVar = (i) obj;
                iVar.setRequestedOrientation((num == null || num.intValue() != 1 || iVar.isInMultiWindowMode()) ? -1 : 5);
                return nVar;
            case 1:
                Preference preference = (Preference) obj;
                gi.k.k(preference, "null cannot be cast to non-null type androidx.preference.SwitchPreferenceCompat");
                SwitchPreferenceCompat switchPreferenceCompat = (SwitchPreferenceCompat) preference;
                if (num != null && num.intValue() == 0) {
                    z2 = true;
                }
                switchPreferenceCompat.X(z2);
                return nVar;
            default:
                RecentsActivity recentsActivity = (RecentsActivity) obj;
                LogTagBuildersKt.info(recentsActivity, "minimalBatteryUse: " + num);
                boolean z3 = num != null && num.intValue() == 1;
                if (z3) {
                    recentsActivity.getWindow().clearFlags(AppTransitionParams.TransitionParams.FLAG_WIDTH);
                    recentsActivity.getWindow().setStatusBarColor(TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR);
                    recentsActivity.getWindow().setBackgroundDrawable(new ColorDrawable(recentsActivity.getResources().getColor(R.color.main_screen_recent_background_color, null)));
                } else {
                    recentsActivity.getWindow().addFlags(AppTransitionParams.TransitionParams.FLAG_WIDTH);
                    recentsActivity.getWindow().setStatusBarColor(0);
                    recentsActivity.getWindow().setBackgroundDrawable(new ColorDrawable(0));
                }
                if (!z3) {
                    BackgroundManager backgroundManager = recentsActivity.backgroundManager;
                    if (backgroundManager == null) {
                        gi.k.Z("backgroundManager");
                        throw null;
                    }
                    View rootView = recentsActivity.getWindow().getDecorView().getRootView();
                    gi.k.k(rootView, "null cannot be cast to non-null type android.view.ViewGroup");
                    Lifecycle lifecycle = recentsActivity.getLifecycle();
                    gi.k.l(lifecycle, "lifecycle");
                    backgroundManager.addWallpaperView(recentsActivity, (ViewGroup) rootView, lifecycle);
                    BackgroundManager backgroundManager2 = recentsActivity.backgroundManager;
                    if (backgroundManager2 == null) {
                        gi.k.Z("backgroundManager");
                        throw null;
                    }
                    View rootView2 = recentsActivity.getWindow().getDecorView().getRootView();
                    gi.k.k(rootView2, "null cannot be cast to non-null type android.view.ViewGroup");
                    Lifecycle lifecycle2 = recentsActivity.getLifecycle();
                    gi.k.l(lifecycle2, "lifecycle");
                    backgroundManager2.addViews(recentsActivity, (ViewGroup) rootView2, lifecycle2);
                    BackgroundManager backgroundManager3 = recentsActivity.backgroundManager;
                    if (backgroundManager3 == null) {
                        gi.k.Z("backgroundManager");
                        throw null;
                    }
                    backgroundManager3.checkAndUpdateBackgroundEffect(recentsActivity.getResources(), recentsActivity.hashCode(), RecentScreen.Normal.INSTANCE, true);
                }
                return nVar;
        }
    }

    public final Object e(List list, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f20520e;
        Object obj = this.f20521h;
        switch (i6) {
            case 16:
                SuggestedAppsViewModel suggestedAppsViewModel = (SuggestedAppsViewModel) obj;
                LogTagBuildersKt.info(suggestedAppsViewModel, "loadItems() collected : " + list.size());
                suggestedAppsViewModel.f7162o.clear();
                suggestedAppsViewModel.f7162o.addAll(list);
                suggestedAppsViewModel.f7164q.setValue(Boxing.boxBoolean(true));
                StringBuilder sb2 = new StringBuilder();
                Iterator it = suggestedAppsViewModel.f7163p.iterator();
                while (it.hasNext()) {
                    sb2.append(((od.a) it.next()).f18927a.getComponent().getPackageName());
                    sb2.append(" ");
                }
                String string = sb2.toString();
                gi.k.l(string, "packageDetails.toString()");
                Object[] objArr = {string};
                Context context = suggestedAppsViewModel.f7154e;
                gi.k.m(context, "context");
                tf.d dVar = new tf.d(context);
                tf.a aVar = new tf.a();
                aVar.f23049a = "Suggested apps";
                aVar.f23050b = objArr;
                tf.d.a(dVar, aVar);
                suggestedAppsViewModel.B = null;
                break;
            default:
                af.g gVarA = ((af.j) obj).a();
                gVarA.getClass();
                gi.k.m(list, "itemList");
                gVarA.f425i = list;
                gVarA.f426j.b(list);
                break;
        }
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0055  */
    /* JADX WARN: Code duplicated, block: B:26:0x0059  */
    /* JADX WARN: Code duplicated, block: B:27:0x005e  */
    /* JADX WARN: Code duplicated, block: B:30:0x0067  */
    /* JADX WARN: Code duplicated, block: B:33:0x0071  */
    /* JADX WARN: Code duplicated, block: B:34:0x0084  */
    /* JADX WARN: Code duplicated, block: B:53:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:67:0x0122  */
    /* JADX WARN: Code duplicated, block: B:97:0x01c2 A[PHI: r10
      0x01c2: PHI (r10v9 int) = (r10v8 int), (r10v10 int) binds: [B:93:0x01bc, B:95:0x01bf] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v18 */
    /* JADX WARN: Type inference failed for: r1v19 */
    /* JADX WARN: Type inference failed for: r1v23 */
    /* JADX WARN: Type inference failed for: r1v24 */
    /* JADX WARN: Type inference failed for: r1v25 */
    /* JADX WARN: Type inference failed for: r1v31 */
    /* JADX WARN: Type inference failed for: r1v32 */
    /* JADX WARN: Type inference failed for: r1v33 */
    /*  JADX ERROR: JadxRuntimeException in pass: LoopRegionVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r10v20 java.lang.Object, still in use, count: 2, list:
          (r10v20 java.lang.Object) from 0x004d: PHI (r10 I:??) = (r10v17 java.lang.Object), (r10v20 java.lang.Object) binds: [B:21:0x004c, B:198:0x004d] A[DONT_GENERATE, DONT_INLINE]
          (r10v20 java.lang.Object) from 0x003a: CHECK_CAST (ye.a) (r10v20 java.lang.Object)
        	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
        	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
        	at jadx.core.utils.InsnRemover.unbindInsn(InsnRemover.java:93)
        	at jadx.core.dex.visitors.regions.TernaryMod.makeTernaryInsn(TernaryMod.java:132)
        	at jadx.core.dex.visitors.regions.TernaryMod.processRegion(TernaryMod.java:67)
        	at jadx.core.dex.visitors.regions.TernaryMod.enterRegion(TernaryMod.java:50)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:96)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:27)
        	at jadx.core.dex.visitors.regions.TernaryMod.process(TernaryMod.java:36)
        	at jadx.core.dex.visitors.regions.IfRegionVisitor.process(IfRegionVisitor.java:44)
        	at jadx.core.dex.visitors.regions.IfRegionVisitor.processIfRequested(IfRegionVisitor.java:36)
        	at jadx.core.dex.visitors.regions.LoopRegionVisitor.visit(LoopRegionVisitor.java:56)
        */
    @Override // kotlinx.coroutines.flow.FlowCollector
    public final java.lang.Object emit(java.lang.Object r9, kotlin.coroutines.Continuation r10) {
        /*
            Method dump skipped, instruction units count: 1028
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: q4.e.emit(java.lang.Object, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0042  */
    public final Object f(boolean z2, Continuation continuation) {
        boolean z3;
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f20520e;
        int i10 = 0;
        Object obj = this.f20521h;
        switch (i6) {
            case 8:
                b2 b2Var = (b2) obj;
                i4.e.t("Pref changed: Directory ", z2, b2Var.f11665n);
                int i11 = b2Var.f11672u;
                b2Var.f11672u = i11 + 1;
                Object objEmit = b2Var.f11735j.emit(Boxing.boxInt(i11), continuation);
                return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : nVar;
            case 18:
                if (z2) {
                    xd.r0 r0Var = (xd.r0) obj;
                    z3 = ((Number) r0Var.l().K.getValue()).intValue() == 1 && !((Boolean) r0Var.l().Z.getValue()).booleanValue();
                }
                xd.r0 r0Var2 = (xd.r0) obj;
                f1 f1Var = r0Var2.f25569o;
                TaskbarView taskbarView = r0Var2.C;
                if (taskbarView != null) {
                    f1Var.a(taskbarView, z3, new xd.i0(z3, i10, r0Var2));
                    return nVar;
                }
                gi.k.Z("taskbarContainer");
                throw null;
            case 20:
                SettingsKey settingsKey = q1.F;
                ((q1) obj).g().t();
                return nVar;
            default:
                final TouchInteractionService touchInteractionService = (TouchInteractionService) obj;
                LogTagBuildersKt.info(touchInteractionService, "initInputMonitor: " + z2);
                int i12 = TouchInteractionService.f8147q;
                touchInteractionService.a("naviMode changed");
                if (z2) {
                    LogTagBuildersKt.info(touchInteractionService, "initInputMonitor, reason : naviMode changed");
                    try {
                        InputMonitorCompat inputMonitorCompat = new InputMonitorCompat("swipe-up", 0);
                        touchInteractionService.f8149k = inputMonitorCompat;
                        touchInteractionService.f8150l = inputMonitorCompat.getInputReceiver(Looper.getMainLooper(), Choreographer.getInstance(), new ll.u(touchInteractionService));
                        touchInteractionService.b().setMonitor(touchInteractionService.f8149k, touchInteractionService.f8150l);
                    } catch (NoClassDefFoundError e3) {
                        e3.printStackTrace();
                    }
                }
                if (Rune.Companion.getSUPPORT_EXTRA_DISPLAY()) {
                    LogTagBuildersKt.info(touchInteractionService, "initExtraInputMonitor, reason : naviMode changed");
                    try {
                        InputMonitorCompat inputMonitorCompat2 = new InputMonitorCompat("extra-swipe-up", 1);
                        touchInteractionService.f8152n = inputMonitorCompat2;
                        touchInteractionService.f8153o = inputMonitorCompat2.getInputReceiver(Looper.getMainLooper(), Choreographer.getInstance(), new InputChannelCompat.InputEventListener() { // from class: ll.b
                            @Override // com.android.systemui.shared.system.InputChannelCompat.InputEventListener
                            public final void onInputEvent(InputEvent inputEvent) {
                                int i13 = TouchInteractionService.f8147q;
                                TouchInteractionService touchInteractionService2 = touchInteractionService;
                                gi.k.m(touchInteractionService2, "this$0");
                                GestureInputHandler gestureInputHandlerB = touchInteractionService2.b();
                                gi.k.l(inputEvent, "ev");
                                gestureInputHandlerB.onInputEvent(1, inputEvent);
                            }
                        });
                        touchInteractionService.b().setExtraMonitor(touchInteractionService.f8152n, touchInteractionService.f8153o);
                    } catch (NoClassDefFoundError e10) {
                        LogTagBuildersKt.errorInfo(touchInteractionService, "initExtraInputMonitor, " + e10);
                    }
                }
                return nVar;
        }
    }
}
