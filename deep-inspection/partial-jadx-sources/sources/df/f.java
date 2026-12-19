package df;

import android.app.prediction.AppTarget;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.LauncherActivityInfo;
import android.graphics.drawable.Drawable;
import android.os.UserHandle;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.widget.SamsungWidgetSupportedSpans;
import com.honeyspace.ui.common.widget.ShortcutData;
import com.honeyspace.ui.common.widget.WidgetData;
import com.honeyspace.ui.common.widget.WidgetProviderUtils;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import dn.n;
import gi.k;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import nm.m;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements ff.e, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySystemSource f8857e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyDataSource f8858h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Context f8859i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final CoroutineScope f8860j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CoroutineDispatcher f8861k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final PreferenceDataSource f8862l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HoneySpaceInfo f8863m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final WidgetProviderUtils f8864n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f8865o;

    @Inject
    public SamsungWidgetSupportedSpans oneUiSpanSupporter;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList f8866p;

    @Inject
    public f(HoneySystemSource honeySystemSource, HoneyDataSource honeyDataSource, @ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, PreferenceDataSource preferenceDataSource, HoneySpaceInfo honeySpaceInfo, WidgetProviderUtils widgetProviderUtils) {
        k.m(honeySystemSource, "honeySystemSource");
        k.m(honeyDataSource, "honeyDataSource");
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "dispatcher");
        k.m(preferenceDataSource, "preferenceSettings");
        k.m(honeySpaceInfo, "honeySpaceInfo");
        k.m(widgetProviderUtils, "widgetProviderUtils");
        this.f8857e = honeySystemSource;
        this.f8858h = honeyDataSource;
        this.f8859i = context;
        this.f8860j = coroutineScope;
        this.f8861k = coroutineDispatcher;
        this.f8862l = preferenceDataSource;
        this.f8863m = honeySpaceInfo;
        this.f8864n = widgetProviderUtils;
        this.f8865o = "WidgetListRepositoryImpl";
        this.f8866p = new ArrayList();
    }

    public static final /* synthetic */ ArrayList a(f fVar, ArrayList arrayList) {
        fVar.getClass();
        return h(arrayList);
    }

    public static final Drawable c(f fVar) {
        Context context = fVar.f8859i;
        Drawable drawableSemGetDrawableForIconTray = context.getPackageManager().semGetDrawableForIconTray(context.getResources().getDrawable(R.drawable.suggestion, null), 48);
        k.l(drawableSemGetDrawableForIconTray, "context.packageManager.s…N_MASK_SQUIRCLE\n        )");
        return drawableSemGetDrawableForIconTray;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x011d  */
    /* JADX WARN: Code duplicated, block: B:31:0x0149  */
    /* JADX WARN: Code duplicated, block: B:35:0x017e  */
    /* JADX WARN: Code duplicated, block: B:72:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:35:0x017e -> B:36:0x018a). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:59:0x0255 -> B:15:0x005a). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object d(df.f r23, java.util.Map r24, java.util.LinkedHashMap r25, java.util.ArrayList r26, kotlin.coroutines.Continuation r27) {
        /*
            Method dump skipped, instruction units count: 643
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: df.f.d(df.f, java.util.Map, java.util.LinkedHashMap, java.util.ArrayList, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public static boolean e(AppTarget appTarget) {
        return !Rune.Companion.getSUPPORT_EASY_MODE_WIDGET() && k.d(new ComponentName(appTarget.getPackageName(), com.honeyspace.ui.common.parser.a.j(appTarget.getPackageName(), ".")), new ComponentName(WidgetSearchProvider.LAUNCHER_PACKAGE, "com.sec.android.app.launcher."));
    }

    public static boolean f(AppTarget appTarget, Map map, ItemData itemData) {
        ComponentName componentName = new ComponentName(appTarget.getPackageName(), com.honeyspace.ui.common.parser.a.j(appTarget.getPackageName(), "."));
        UserHandle user = appTarget.getUser();
        k.l(user, "item.user");
        List list = (List) map.get(new ComponentKey(componentName, user));
        if (list == null) {
            return false;
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            String className = ((AppWidgetProviderInfo) it.next()).provider.getClassName();
            k.l(className, "widgetItem.provider.className");
            if (n.h0(className, (CharSequence) n.D0(String.valueOf(itemData.getComponent()), new String[]{"/"}).get(1), false)) {
                return true;
            }
        }
        return false;
    }

    public static ArrayList g(List list) {
        ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
        Iterator it = list.iterator();
        while (it.hasNext()) {
            LauncherActivityInfo launcherActivityInfo = (LauncherActivityInfo) it.next();
            CharSequence label = launcherActivityInfo.getLabel();
            k.l(label, "it.label");
            arrayList.add(new ShortcutData(launcherActivityInfo, label, null, 4, null));
        }
        return new ArrayList(arrayList);
    }

    public static ArrayList h(List list) {
        ArrayList arrayListG0 = m.G0(list);
        ArrayList arrayList = new ArrayList(cn.n.u0(arrayListG0, 10));
        Iterator it = arrayListG0.iterator();
        while (it.hasNext()) {
            arrayList.add(new WidgetData((AppWidgetProviderInfo) it.next()));
        }
        return new ArrayList(arrayList);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8865o;
    }

    public final List i(Map map) {
        boolean z2;
        List<AppTarget> predictionData = this.f8857e.getPredictionDataSource().getPredictionData(1);
        HashSet hashSet = new HashSet();
        ArrayList arrayList = new ArrayList();
        for (Object obj : predictionData) {
            if (hashSet.add(((AppTarget) obj).getPackageName())) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : arrayList) {
            AppTarget appTarget = (AppTarget) obj2;
            boolean z3 = false;
            if (appTarget.getPackageName() != null && !k.d(appTarget.getClassName(), "@instantapp")) {
                ComponentName componentName = new ComponentName(appTarget.getPackageName(), com.honeyspace.ui.common.parser.a.j(appTarget.getPackageName(), "."));
                UserHandle user = appTarget.getUser();
                k.l(user, "it.user");
                if (map.containsKey(new ComponentKey(componentName, user))) {
                    List<ItemData> honeyData = this.f8858h.getHoneyData(ItemType.WIDGET);
                    if (!(honeyData instanceof Collection) || !honeyData.isEmpty()) {
                        Iterator<T> it = honeyData.iterator();
                        while (true) {
                            if (!it.hasNext()) {
                                z2 = false;
                                break;
                            }
                            if (f(appTarget, map, (ItemData) it.next())) {
                                z2 = true;
                                break;
                            }
                        }
                    } else {
                        z2 = false;
                        break;
                    }
                    if (!z2 && !e(appTarget)) {
                        z3 = true;
                    }
                }
            }
            if (z3) {
                arrayList2.add(obj2);
            }
        }
        return m.S0(arrayList2, ModelFeature.Companion.isTabletModel() ? 3 : 2);
    }

    public final Context j() {
        return this.f8859i;
    }

    public final SamsungWidgetSupportedSpans k() {
        SamsungWidgetSupportedSpans samsungWidgetSupportedSpans = this.oneUiSpanSupporter;
        if (samsungWidgetSupportedSpans != null) {
            return samsungWidgetSupportedSpans;
        }
        k.Z("oneUiSpanSupporter");
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object l(ComponentKey componentKey, Continuation continuation) {
        e eVar;
        Object next;
        CharSequence label;
        CharSequence label2;
        if (continuation instanceof e) {
            eVar = (e) continuation;
            int i6 = eVar.f8856i;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                eVar.f8856i = i6 - Integer.MIN_VALUE;
            } else {
                eVar = new e(this, continuation);
            }
        } else {
            eVar = new e(this, continuation);
        }
        Object appIconAndLabel = eVar.f8854e;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = eVar.f8856i;
        if (i10 != 0) {
            if (i10 == 1) {
                uh.a.l0(appIconAndLabel);
                IconAndLabel iconAndLabel = (IconAndLabel) appIconAndLabel;
                return (iconAndLabel == null || (label = iconAndLabel.getLabel()) == null) ? "" : label;
            }
            if (i10 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(appIconAndLabel);
            IconAndLabel iconAndLabel2 = (IconAndLabel) appIconAndLabel;
            return (iconAndLabel2 == null || (label2 = iconAndLabel2.getLabel()) == null) ? "" : label2;
        }
        uh.a.l0(appIconAndLabel);
        Iterator it = this.f8866p.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!k.d(((WidgetProviderUtils.ConvertWidgetListData) next).getComponent(), componentKey.getPackageName()));
        WidgetProviderUtils.ConvertWidgetListData convertWidgetListData = (WidgetProviderUtils.ConvertWidgetListData) next;
        if (convertWidgetListData != null) {
            return convertWidgetListData.getLabel();
        }
        HoneySystemSource honeySystemSource = this.f8857e;
        ComponentKey packageKey = honeySystemSource.getIconSource().getPackageKey(componentKey.getPackageName(), componentKey.getUser());
        Iterator<T> it2 = honeySystemSource.getPackageSource().getActivityList().iterator();
        while (true) {
            if (!it2.hasNext()) {
                IconSource iconSource = honeySystemSource.getIconSource();
                eVar.f8856i = 2;
                appIconAndLabel = iconSource.getAppIconAndLabel(packageKey, true, eVar);
                if (appIconAndLabel == coroutine_suspended) {
                    return coroutine_suspended;
                }
                IconAndLabel iconAndLabel3 = (IconAndLabel) appIconAndLabel;
                if (iconAndLabel3 == null) {
                    return "";
                }
            }
            ComponentKey componentKey2 = (ComponentKey) it2.next();
            if (k.d(componentKey2.getPackageName(), componentKey.getPackageName())) {
                IconSource iconSource2 = honeySystemSource.getIconSource();
                eVar.f8856i = 1;
                appIconAndLabel = iconSource2.getAppIconAndLabel(componentKey2, false, eVar);
                if (appIconAndLabel == coroutine_suspended) {
                    return coroutine_suspended;
                }
                IconAndLabel iconAndLabel4 = (IconAndLabel) appIconAndLabel;
                if (iconAndLabel4 == null) {
                    return "";
                }
            }
        }
    }
}
