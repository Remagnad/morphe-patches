package df;

import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.LauncherActivityInfo;
import android.graphics.Point;
import android.os.Process;
import android.os.UserHandle;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.common.widget.SamsungWidgetSupportedSpans;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.common.widget.WidgetSpanUtil;
import gi.k;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import nm.m;
import nm.o;
import nm.u;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f8828e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f8829h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f8830i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ f f8831j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ String f8832k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ boolean f8833l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ int[] f8834m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ UserHandle f8835n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(f fVar, String str, boolean z2, int[] iArr, UserHandle userHandle, Continuation continuation) {
        super(2, continuation);
        this.f8831j = fVar;
        this.f8832k = str;
        this.f8833l = z2;
        this.f8834m = iArr;
        this.f8835n = userHandle;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a aVar = new a(this.f8831j, this.f8832k, this.f8833l, this.f8834m, this.f8835n, continuation);
        aVar.f8830i = obj;
        return aVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:110:0x0388  */
    /* JADX WARN: Code duplicated, block: B:132:0x03f0  */
    /* JADX WARN: Code duplicated, block: B:137:0x041f A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:143:0x0409 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:145:? A[LOOP:0: B:130:0x03ea->B:145:?, LOOP_END, SYNTHETIC] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        ArrayList arrayList;
        Map widgetMap;
        LinkedHashMap linkedHashMap;
        Object obj2;
        Object objD;
        FlowCollector flowCollector2;
        boolean z2;
        Iterable<AppWidgetProviderInfo> iterable;
        Iterator it;
        Outcome outcomeSuccess$default;
        Outcome outcomeLoading;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f8829h;
        f fVar = this.f8831j;
        if (i6 != 0) {
            if (i6 == 1) {
                arrayList = (ArrayList) this.f8828e;
                flowCollector = (FlowCollector) this.f8830i;
                uh.a.l0(obj);
            } else if (i6 == 2) {
                FlowCollector flowCollector3 = (FlowCollector) this.f8830i;
                uh.a.l0(obj);
                flowCollector2 = flowCollector3;
                objD = obj;
                it = m.R0((ArrayList) objD, new com.honeyspace.ui.common.widget.c(3, new n8.b(8, fVar))).iterator();
                while (it.hasNext()) {
                    outcomeLoading = Outcome.Companion.loading((WidgetListData) it.next());
                    this.f8830i = flowCollector2;
                    this.f8828e = it;
                    this.f8829h = 3;
                    if (flowCollector2.emit(outcomeLoading, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                outcomeSuccess$default = Outcome.Companion.success$default(Outcome.Companion, null, 1, null);
                this.f8830i = null;
                this.f8828e = null;
                this.f8829h = 4;
                if (flowCollector2.emit(outcomeSuccess$default, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else if (i6 == 3) {
                it = (Iterator) this.f8828e;
                flowCollector2 = (FlowCollector) this.f8830i;
                uh.a.l0(obj);
                while (it.hasNext()) {
                    outcomeLoading = Outcome.Companion.loading((WidgetListData) it.next());
                    this.f8830i = flowCollector2;
                    this.f8828e = it;
                    this.f8829h = 3;
                    if (flowCollector2.emit(outcomeLoading, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                outcomeSuccess$default = Outcome.Companion.success$default(Outcome.Companion, null, 1, null);
                this.f8830i = null;
                this.f8828e = null;
                this.f8829h = 4;
                if (flowCollector2.emit(outcomeSuccess$default, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
        uh.a.l0(obj);
        flowCollector = (FlowCollector) this.f8830i;
        fVar.f8866p.clear();
        arrayList = new ArrayList();
        Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
        this.f8830i = flowCollector;
        this.f8828e = arrayList;
        this.f8829h = 1;
        if (flowCollector.emit(outcomeStart$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        FlowCollector flowCollector4 = flowCollector;
        ArrayList arrayList2 = arrayList;
        String str = this.f8832k;
        if (str != null) {
            Map<ComponentKey, List<AppWidgetProviderInfo>> widgetMap2 = fVar.f8857e.getPackageSource().getWidgetMap();
            widgetMap = new LinkedHashMap();
            for (Map.Entry<ComponentKey, List<AppWidgetProviderInfo>> entry : widgetMap2.entrySet()) {
                if (k.d(entry.getKey().getPackageName(), str) && k.d(entry.getKey().getUser(), this.f8835n)) {
                    widgetMap.put(entry.getKey(), entry.getValue());
                }
            }
        } else {
            widgetMap = fVar.f8857e.getPackageSource().getWidgetMap();
        }
        LinkedHashMap linkedHashMapB0 = u.B0(widgetMap);
        if (str == null && (Rune.Companion.getSUPPORT_EASY_MODE_WIDGET() || fVar.f8863m.isEasySpace())) {
            fVar.getClass();
            try {
                Method declaredMethod = Class.forName("android.appwidget.AppWidgetManager").getDeclaredMethod("getInstalledProvidersForProfile", (Class[]) Arrays.copyOf(new Class[]{Integer.TYPE, UserHandle.class, String.class}, 3));
                declaredMethod.setAccessible(true);
                AppWidgetManager appWidgetManager = (AppWidgetManager) fVar.f8859i.getSystemService(AppWidgetManager.class);
                Object[] objArr = new Object[3];
                objArr[0] = Integer.valueOf(fVar.f8863m.isEasySpace() ? 768 : AppTransitionParams.TransitionParams.FLAG_ALPHA);
                objArr[1] = Process.myUserHandle();
                objArr[2] = null;
                Object objInvoke = declaredMethod.invoke(appWidgetManager, objArr);
                k.k(objInvoke, "null cannot be cast to non-null type kotlin.collections.List<android.appwidget.AppWidgetProviderInfo>");
                iterable = (List) objInvoke;
            } catch (Exception e3) {
                LogTagBuildersKt.errorInfo(fVar, "Cannot get easy mode widgets " + e3);
                iterable = o.f18313e;
            }
            for (AppWidgetProviderInfo appWidgetProviderInfo : iterable) {
                ComponentName componentName = new ComponentName(appWidgetProviderInfo.provider.getPackageName(), com.honeyspace.ui.common.parser.a.j(appWidgetProviderInfo.provider.getPackageName(), "."));
                UserHandle userHandleMyUserHandle = Process.myUserHandle();
                k.l(userHandleMyUserHandle, "myUserHandle()");
                ComponentKey componentKey = new ComponentKey(componentName, userHandleMyUserHandle);
                if (linkedHashMapB0.get(componentKey) == null) {
                    linkedHashMapB0.put(componentKey, new ArrayList());
                }
                List list = (List) linkedHashMapB0.get(componentKey);
                if (list != null) {
                    Boxing.boxBoolean(list.add(appWidgetProviderInfo));
                }
            }
        }
        if (this.f8833l) {
            UserHandle userHandleMyUserHandle2 = Process.myUserHandle();
            if (str != null) {
                Map<ComponentKey, List<LauncherActivityInfo>> shortCutMap = fVar.f8857e.getPackageSource().getShortCutMap();
                LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                for (Map.Entry<ComponentKey, List<LauncherActivityInfo>> entry2 : shortCutMap.entrySet()) {
                    if (k.d(entry2.getKey().getPackageName(), str) && k.d(entry2.getKey().getUser(), userHandleMyUserHandle2)) {
                        linkedHashMap2.put(entry2.getKey(), entry2.getValue());
                    }
                }
                linkedHashMap = u.B0(linkedHashMap2);
            } else {
                Map<ComponentKey, List<LauncherActivityInfo>> shortCutMap2 = fVar.f8857e.getPackageSource().getShortCutMap();
                LinkedHashMap linkedHashMap3 = new LinkedHashMap();
                for (Map.Entry<ComponentKey, List<LauncherActivityInfo>> entry3 : shortCutMap2.entrySet()) {
                    if (k.d(entry3.getKey().getUser(), userHandleMyUserHandle2)) {
                        linkedHashMap3.put(entry3.getKey(), entry3.getValue());
                    }
                }
                linkedHashMap = u.B0(linkedHashMap3);
            }
        } else {
            linkedHashMap = new LinkedHashMap();
        }
        Iterator<T> it2 = fVar.f8858h.getHiddenAppList().iterator();
        while (it2.hasNext()) {
            String str2 = (String) dn.n.D0(String.valueOf(((ItemData) it2.next()).getComponent()), new String[]{"/"}).get(0);
            ComponentName componentName2 = new ComponentName(str2, com.honeyspace.ui.common.parser.a.j(str2, "."));
            UserHandle userHandleMyUserHandle3 = Process.myUserHandle();
            k.l(userHandleMyUserHandle3, "myUserHandle()");
            ComponentKey componentKey2 = new ComponentKey(componentName2, userHandleMyUserHandle3);
            linkedHashMapB0.remove(componentKey2);
            linkedHashMap.remove(componentKey2);
        }
        int[] iArr = this.f8834m;
        if (iArr != null) {
            LinkedHashMap linkedHashMap4 = new LinkedHashMap();
            PreferenceDataSource preferenceDataSource = fVar.f8862l;
            int iIntValue = preferenceDataSource.getWorkspaceCellX().getValue().intValue();
            int iIntValue2 = preferenceDataSource.getWorkspaceCellY().getValue().intValue();
            Iterator it3 = linkedHashMapB0.entrySet().iterator();
            while (it3.hasNext()) {
                Map.Entry entry4 = (Map.Entry) it3.next();
                ComponentKey componentKey3 = (ComponentKey) entry4.getKey();
                Iterator it4 = ((List) entry4.getValue()).iterator();
                while (it4.hasNext()) {
                    AppWidgetProviderInfo appWidgetProviderInfo2 = (AppWidgetProviderInfo) it4.next();
                    SamsungWidgetSupportedSpans samsungWidgetSupportedSpansK = fVar.k();
                    Point point = new Point(iIntValue, iIntValue2);
                    Iterator it5 = it3;
                    Context context = fVar.f8859i;
                    samsungWidgetSupportedSpansK.loadSupportedSpans(context, appWidgetProviderInfo2, point);
                    int[] maximumSpan = fVar.k().getMaximumSpan();
                    k.m(maximumSpan, "<this>");
                    Iterator it6 = it4;
                    Object obj3 = coroutine_suspended;
                    if (maximumSpan.length == 0) {
                        throw new NoSuchElementException("Array is empty.");
                    }
                    int i10 = maximumSpan[0];
                    int[] maximumSpan2 = fVar.k().getMaximumSpan();
                    k.m(maximumSpan2, "<this>");
                    if (maximumSpan2.length == 0) {
                        throw new NoSuchElementException("Array is empty.");
                    }
                    if (!WidgetSpanUtil.INSTANCE.isSupportedResizeSpan(fVar.f8859i, iArr, new Point(iIntValue, iIntValue2), appWidgetProviderInfo2, i10, maximumSpan2[maximumSpan2.length - 1], fVar.k().getSamsungSupportedSpans().size() != 0)) {
                        fVar.k().loadSupportedSpans(context, appWidgetProviderInfo2, new Point(iIntValue, iIntValue2));
                        z2 = fVar.k().isContainSpan(iArr[0], iArr[1]);
                    }
                    if (z2) {
                        if (linkedHashMap4.get(componentKey3) == null) {
                            linkedHashMap4.put(componentKey3, new ArrayList());
                        }
                        List list2 = (List) linkedHashMap4.get(componentKey3);
                        if (list2 != null) {
                            list2.add(appWidgetProviderInfo2);
                        }
                    }
                    it3 = it5;
                    it4 = it6;
                    coroutine_suspended = obj3;
                }
            }
            obj2 = coroutine_suspended;
            uh.a.e(linkedHashMap4);
            linkedHashMapB0 = linkedHashMap4;
        } else {
            obj2 = coroutine_suspended;
        }
        this.f8830i = flowCollector4;
        this.f8828e = null;
        this.f8829h = 2;
        objD = f.d(fVar, linkedHashMapB0, linkedHashMap, arrayList2, this);
        coroutine_suspended = obj2;
        if (objD == coroutine_suspended) {
            return coroutine_suspended;
        }
        flowCollector2 = flowCollector4;
        it = m.R0((ArrayList) objD, new com.honeyspace.ui.common.widget.c(3, new n8.b(8, fVar))).iterator();
        while (it.hasNext()) {
            outcomeLoading = Outcome.Companion.loading((WidgetListData) it.next());
            this.f8830i = flowCollector2;
            this.f8828e = it;
            this.f8829h = 3;
            if (flowCollector2.emit(outcomeLoading, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        outcomeSuccess$default = Outcome.Companion.success$default(Outcome.Companion, null, 1, null);
        this.f8830i = null;
        this.f8828e = null;
        this.f8829h = 4;
        if (flowCollector2.emit(outcomeSuccess$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return n.f17980a;
    }
}
