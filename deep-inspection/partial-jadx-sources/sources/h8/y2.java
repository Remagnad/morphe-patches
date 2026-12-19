package h8;

import android.app.Activity;
import android.content.Context;
import android.os.Bundle;
import android.view.Display;
import android.view.Window;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.di.HoneySpaceComponentVersion;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.reflection.WindowManagerLayoutParamReflection;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.sdk.HoneyPlugin;
import com.honeyspace.sdk.HoneySpace;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyWindowController;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.PackageOperation;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.io.PrintWriter;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.SharingStarted;

/* JADX INFO: loaded from: classes.dex */
public final class y2 implements HoneySpaceUtility, LogTag {
    public final HashMap A;
    public final HashMap B;
    public final Flow C;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySystemSource f12899e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyGeneratedComponentManager f12900h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Context f12901i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final CoroutineScope f12902j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CoroutineDispatcher f12903k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final CoroutineDispatcher f12904l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final o8.b f12905m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final q8.k f12906n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final j3 f12907o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f12908p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public HoneySpaceComponentVersion f12909q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final HashMap f12910r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final HashMap f12911s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final HashMap f12912t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final HashMap f12913u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final HashMap f12914v;
    public final HashMap w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final HashMap f12915x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final HashMap f12916y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final HashMap f12917z;

    @Inject
    public y2(HoneySystemSource honeySystemSource, HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager, @ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, o8.b bVar, q8.k kVar, j3 j3Var) {
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(honeyGeneratedComponentManager, "generatedComponentManager");
        gi.k.m(context, "applicationContext");
        gi.k.m(coroutineScope, "applicationScope");
        gi.k.m(coroutineDispatcher, "dispatcher");
        gi.k.m(coroutineDispatcher2, "ioDispatcher");
        gi.k.m(bVar, "pluginHomeUpController");
        gi.k.m(kVar, "spaceSession");
        gi.k.m(j3Var, "screenOffTimeout");
        this.f12899e = honeySystemSource;
        this.f12900h = honeyGeneratedComponentManager;
        this.f12901i = context;
        this.f12902j = coroutineScope;
        this.f12903k = coroutineDispatcher;
        this.f12904l = coroutineDispatcher2;
        this.f12905m = bVar;
        this.f12906n = kVar;
        this.f12907o = j3Var;
        this.f12908p = "HoneySpaceManagerContainer";
        this.f12910r = new HashMap();
        this.f12911s = new HashMap();
        this.f12912t = new HashMap();
        this.f12913u = new HashMap();
        this.f12914v = new HashMap();
        this.w = new HashMap();
        this.f12915x = new HashMap();
        this.f12916y = new HashMap();
        this.f12917z = new HashMap();
        this.A = new HashMap();
        this.B = new HashMap();
        Flow<PackageOperation> packageUpdateEvent = honeySystemSource.getPackageSource().getPackageUpdateEvent();
        this.C = packageUpdateEvent;
        this.f12909q = honeyGeneratedComponentManager.getVersionState().getValue();
        FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(honeyGeneratedComponentManager.getVersionState(), new u2(this, null)), coroutineDispatcher), coroutineScope);
        FlowKt.shareIn(FlowKt.flowOn(FlowKt.onEach(packageUpdateEvent, new t2(this, null)), coroutineDispatcher), coroutineScope, SharingStarted.Companion.getEagerly(), 0);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new q2(this, null), 2, null);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object a(y2 y2Var, int i6, Continuation continuation) {
        s2 s2Var;
        kotlin.jvm.internal.z zVar;
        kotlin.jvm.internal.z zVar2;
        HoneySpace honeySpace;
        kotlin.jvm.internal.z zVar3;
        y2Var.getClass();
        if (continuation instanceof s2) {
            s2Var = (s2) continuation;
            int i10 = s2Var.f12861l;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                s2Var.f12861l = i10 - Integer.MIN_VALUE;
            } else {
                s2Var = new s2(y2Var, continuation);
            }
        } else {
            s2Var = new s2(y2Var, continuation);
        }
        Object obj = s2Var.f12859j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = s2Var.f12861l;
        if (i11 == 0) {
            uh.a.l0(obj);
            zVar = new kotlin.jvm.internal.z();
            HoneySpace honeySpace2 = (HoneySpace) y2Var.f12917z.remove(Boxing.boxInt(i6));
            if (honeySpace2 != null) {
                String strC = y2Var.f12906n.c(i6);
                s2Var.f12856e = zVar;
                s2Var.f12857h = honeySpace2;
                s2Var.f12858i = zVar;
                s2Var.f12861l = 1;
                Object objExtractSpaceData = honeySpace2.extractSpaceData(strC, s2Var);
                if (objExtractSpaceData == coroutine_suspended) {
                    return coroutine_suspended;
                }
                zVar2 = zVar;
                honeySpace = honeySpace2;
                obj = objExtractSpaceData;
                zVar3 = zVar2;
            }
            return zVar.f16619e;
        }
        if (i11 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        zVar3 = s2Var.f12858i;
        honeySpace = s2Var.f12857h;
        zVar2 = s2Var.f12856e;
        uh.a.l0(obj);
        zVar3.f16619e = obj;
        honeySpace.onDestroy();
        zVar = zVar2;
        return zVar.f16619e;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object b(y2 y2Var, String str, Continuation continuation) {
        w2 w2Var;
        y2 y2Var2;
        Iterator it;
        Map map;
        boolean z2;
        y2Var.getClass();
        if (continuation instanceof w2) {
            w2Var = (w2) continuation;
            int i6 = w2Var.f12882m;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                w2Var.f12882m = i6 - Integer.MIN_VALUE;
            } else {
                w2Var = new w2(y2Var, continuation);
            }
        } else {
            w2Var = new w2(y2Var, continuation);
        }
        Object obj = w2Var.f12880k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = w2Var.f12882m;
        mm.n nVar = mm.n.f17980a;
        if (i10 == 0) {
            uh.a.l0(obj);
            LogTagBuildersKt.info(y2Var, "refreshHoneyPlugin, packageName: " + str);
            if (!y2Var.f12901i.getPackageName().equals(str)) {
                HashMap map2 = y2Var.f12914v;
                y2Var2 = y2Var;
                it = map2.entrySet().iterator();
                map = map2;
            }
            return nVar;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        it = w2Var.f12879j;
        Map map3 = w2Var.f12878i;
        String str2 = w2Var.f12877h;
        y2Var2 = w2Var.f12876e;
        uh.a.l0(obj);
        map = map3;
        str = str2;
        while (it.hasNext()) {
            Map.Entry entry = (Map.Entry) it.next();
            LinkedHashMap linkedHashMap = ((com.honeyspace.core.repository.s1) ((gl.q) ((z2) EntryPoints.get(y2Var2.f12900h.generatedComponent(((Number) entry.getKey()).intValue()), z2.class))).f12426t1.get()).f6118i;
            if (linkedHashMap.containsKey(str)) {
                uh.a.e(linkedHashMap);
                HoneyPlugin honeyPlugin = (HoneyPlugin) linkedHashMap.remove(str);
                if (honeyPlugin != null) {
                    honeyPlugin.onDestroy();
                }
                z2 = true;
            } else {
                z2 = false;
            }
            if (z2) {
                int iIntValue = ((Number) entry.getKey()).intValue();
                w2Var.f12876e = y2Var2;
                w2Var.f12877h = str;
                w2Var.f12878i = map;
                w2Var.f12879j = it;
                w2Var.f12882m = 1;
                if (y2Var2.f12900h.rebuildComponent(iIntValue, w2Var) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        }
        return nVar;
    }

    public final void c(Context context) {
        gi.k.m(context, "uiContext");
        Display display = context.getDisplay();
        int displayId = display != null ? display.getDisplayId() : 0;
        BuildersKt__Builders_commonKt.launch$default(this.f12902j, this.f12904l, null, new r2(this, null), 2, null);
        if ((context instanceof Activity ? (Activity) context : null) != null) {
            getHoneySystemController(displayId).clear(context);
        }
        this.f12913u.remove(context.getClass().getName());
        e(displayId).clearWindowInfo(context);
    }

    public final void d(Context context, String str, PrintWriter printWriter, boolean z2) {
        gi.k.m(context, "uiContext");
        gi.k.m(str, "prefix");
        gi.k.m(printWriter, "writer");
        try {
            Display display = context.getDisplay();
            HoneySpace honeySpace = (HoneySpace) this.f12917z.get(Integer.valueOf(display != null ? display.getDisplayId() : 0));
            if (honeySpace != null) {
                honeySpace.dump(str, printWriter, z2);
            }
        } catch (Exception e3) {
            LogTagBuildersKt.warn(this, "Error occurred while dump : " + e3);
        }
    }

    public final HoneyWindowController e(int i6) {
        return ((gl.q) ((z2) EntryPoints.get(this.f12900h.generatedComponent(i6), z2.class))).getHoneyWindowController();
    }

    public final void f(int i6, Context context, Window window) {
        LogTagBuildersKt.info(this, "setHoneySpaceUiInfo displayId=" + i6 + " uiContext=" + context + " window=" + window);
        if ((context instanceof Activity ? (Activity) context : null) != null) {
            getHoneySystemController(i6).init(context, window);
        }
        e(i6).setWindowInfo(context, window);
    }

    public final void g(Context context, Window window, Bundle bundle) {
        gi.k.m(context, "uiContext");
        Display display = context.getDisplay();
        int displayId = display != null ? display.getDisplayId() : 0;
        LogTagBuildersKt.info(this, "setUiInfo displayId=" + displayId);
        f(displayId, context, window);
        HashMap map = this.A;
        Job job = (Job) map.get(Integer.valueOf(displayId));
        HashMap map2 = this.f12911s;
        if (job != null && job.isActive()) {
            WeakReference weakReference = (WeakReference) map2.get(Integer.valueOf(displayId));
            if (gi.k.d(weakReference != null ? (Context) weakReference.get() : null, context)) {
                LogTagBuildersKt.warn(this, "setUiInfo call twice uiContext=" + context);
                return;
            }
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        map2.put(Integer.valueOf(displayId), new WeakReference(context));
        this.f12910r.put(Integer.valueOf(displayId), new WeakReference(window));
        map.put(Integer.valueOf(displayId), BuildersKt__Builders_commonKt.launch$default(this.f12902j, this.f12903k, null, new x2(this, displayId, context, window, bundle, null), 2, null));
    }

    @Override // com.honeyspace.common.utils.HoneySpaceUtility
    public final CoverSyncHelper getCoverSyncHelper(Context context) {
        Display display;
        return ((HoneySpaceComponentEntryPoint) EntryPoints.get(this.f12900h.generatedComponent((context == null || (display = context.getDisplay()) == null) ? 0 : display.getDisplayId()), HoneySpaceComponentEntryPoint.class)).getCoverSyncHelper();
    }

    @Override // com.honeyspace.common.utils.HoneySpaceUtility
    public final HoneySpaceManager getHoneySpaceManager(int i6) {
        HashMap map = this.f12914v;
        Integer numValueOf = Integer.valueOf(i6);
        Object obj = map.get(numValueOf);
        if (obj == null) {
            obj = (HoneySpaceManager) ((gl.q) ((z2) EntryPoints.get(this.f12900h.generatedComponent(i6), z2.class))).f12438w1.get();
            map.put(numValueOf, obj);
        }
        return (HoneySpaceManager) obj;
    }

    @Override // com.honeyspace.common.utils.HoneySpaceUtility
    public final HoneySystemController getHoneySystemController(int i6) {
        HashMap map = this.w;
        Integer numValueOf = Integer.valueOf(i6);
        Object honeySystemController = map.get(numValueOf);
        if (honeySystemController == null) {
            honeySystemController = ((gl.q) ((z2) EntryPoints.get(this.f12900h.generatedComponent(i6), z2.class))).getHoneySystemController();
            map.put(numValueOf, honeySystemController);
        }
        return (HoneySystemController) honeySystemController;
    }

    @Override // com.honeyspace.common.utils.HoneySpaceUtility
    public final PreferenceDataSource getPreferenceDataSource(int i6) {
        HashMap map = this.f12915x;
        Integer numValueOf = Integer.valueOf(i6);
        Object obj = map.get(numValueOf);
        if (obj == null) {
            obj = ((gl.q) ((z2) EntryPoints.get(this.f12900h.generatedComponent(i6), z2.class))).f12349d;
            map.put(numValueOf, obj);
        }
        return (PreferenceDataSource) obj;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f12908p;
    }

    @Override // com.honeyspace.common.utils.HoneySpaceUtility
    public final TaskbarController getTaskBarController(int i6) {
        HashMap map = this.f12916y;
        Integer numValueOf = Integer.valueOf(i6);
        Object obj = map.get(numValueOf);
        if (obj == null) {
            obj = (TaskbarController) ((gl.q) ((z2) EntryPoints.get(this.f12900h.generatedComponent(i6), z2.class))).H1.get();
            map.put(numValueOf, obj);
        }
        return (TaskbarController) obj;
    }

    @Override // com.honeyspace.common.utils.HoneySpaceUtility
    public final WindowBounds getWindowBound(Context context) {
        gi.k.m(context, "context");
        String name = context.getClass().getName();
        if (gi.k.d(context, context.getApplicationContext())) {
            name = "APPLICATION";
        }
        HashMap map = this.f12913u;
        Object obj = map.get(name);
        Object obj2 = obj;
        if (obj == null) {
            if (gi.k.d("APPLICATION", name)) {
                context = context.createWindowContext(new WindowManagerLayoutParamReflection().getTypeNaviPanel(), null);
            }
            Display display = context.getDisplay();
            WindowBounds windowBounds = ((HoneySpaceComponentEntryPoint) EntryPoints.get(this.f12900h.generatedComponent(display != null ? display.getDisplayId() : 0), HoneySpaceComponentEntryPoint.class)).getWindowBounds();
            windowBounds.setName(name);
            windowBounds.update(context);
            map.put(name, windowBounds);
            obj2 = windowBounds;
        }
        return (WindowBounds) obj2;
    }
}
