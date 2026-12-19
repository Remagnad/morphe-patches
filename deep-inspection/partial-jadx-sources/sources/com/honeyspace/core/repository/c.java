package com.honeyspace.core.repository;

import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ResolveInfo;
import android.database.Cursor;
import android.net.Uri;
import android.os.Process;
import android.os.UserHandle;
import android.text.TextUtils;
import android.util.Base64;
import com.android.systemui.flags.FlagManager;
import com.android.systemui.shared.system.PeopleProviderUtils;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconState;
import com.samsung.android.feature.SemCscFeature;
import com.samsung.android.feature.SemFloatingFeature;
import com.sec.android.app.launcher.plugins.CscFeatureTagWrapper;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.ListIterator;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.SharingStarted;

/* JADX INFO: loaded from: classes.dex */
public final class c implements AppTimerDataSource, LogTag {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final LinkedHashMap f5856p = new LinkedHashMap();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f5857e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f5858h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f5859i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f5860j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Uri f5861k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Uri f5862l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final LinkedHashSet f5863m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ArrayList f5864n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final SharedFlow f5865o;

    @Inject
    public c(@ApplicationContext Context context, CoroutineScope coroutineScope) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        this.f5857e = context;
        this.f5858h = coroutineScope;
        this.f5859i = "AppTimerDataSourceImpl";
        this.f5860j = "App Timer";
        Uri uri = Uri.parse("content://com.samsung.android.forest.db");
        this.f5861k = Uri.withAppendedPath(uri, "apptimer_table");
        this.f5862l = Uri.withAppendedPath(uri, "foundPackages");
        this.f5863m = new LinkedHashSet();
        this.f5864n = new ArrayList();
        this.f5865o = FlowKt.shareIn(FlowKt.callbackFlow(new b(this, null)), coroutineScope, SharingStarted.Companion.getEagerly(), 1);
    }

    public static final void a(c cVar) {
        ArrayList arrayList;
        LinkedHashSet linkedHashSet = cVar.f5863m;
        linkedHashSet.clear();
        ArrayList arrayList2 = new ArrayList();
        Context context = cVar.f5857e;
        Cursor cursorQuery = context.getContentResolver().query(cVar.f5861k, null, null, null, null);
        if (cursorQuery != null) {
            while (cursorQuery.moveToNext()) {
                try {
                    String string = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(PeopleProviderUtils.EXTRAS_KEY_PACKAGE_NAME));
                    gi.k.l(string, ParserConstants.ATTR_PACKAGE_NAME);
                    arrayList2.add(string);
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        k9.c.l(cursorQuery, th2);
                        throw th3;
                    }
                }
            }
            k9.c.l(cursorQuery, null);
        }
        ArrayList arrayList3 = new ArrayList();
        Iterator it = arrayList2.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            arrayList = cVar.f5864n;
            if (!zHasNext) {
                break;
            }
            Iterator it2 = dn.n.D0((String) it.next(), new String[]{","}).iterator();
            while (it2.hasNext()) {
                String string2 = dn.n.K0((String) it2.next()).toString();
                LinkedHashMap linkedHashMap = f5856p;
                if (linkedHashMap.containsKey(string2)) {
                    Integer num = (Integer) linkedHashMap.get(string2);
                    if (num != null) {
                        arrayList3.add(Integer.valueOf(num.intValue()));
                    }
                } else if (!arrayList.contains(string2)) {
                    linkedHashSet.add(string2);
                }
            }
        }
        if (arrayList3.isEmpty()) {
            return;
        }
        Cursor cursorQuery2 = context.getContentResolver().query(cVar.f5862l, null, android.support.v4.media.e.r("categoryId in (", nm.m.M0(arrayList3, ",", null, null, null, 62), ")"), null, null);
        if (cursorQuery2 != null) {
            while (cursorQuery2.moveToNext()) {
                try {
                    String string3 = cursorQuery2.getString(cursorQuery2.getColumnIndexOrThrow(FlagManager.EXTRA_NAME));
                    if (!arrayList.contains(string3)) {
                        gi.k.l(string3, "result");
                        linkedHashSet.add(string3);
                    }
                } catch (Throwable th4) {
                    try {
                        throw th4;
                    } catch (Throwable th5) {
                        k9.c.l(cursorQuery2, th4);
                        throw th5;
                    }
                }
            }
            k9.c.l(cursorQuery2, null);
        }
        ArrayList arrayList4 = new ArrayList();
        List listW0 = nm.m.W0(linkedHashSet);
        int size = listW0.size() / 500;
        if (size >= 0) {
            int i6 = 0;
            while (true) {
                String[] strArrSemGetUnsuspendablePackages = context.getPackageManager().semGetUnsuspendablePackages((String[]) listW0.subList(i6 * 500, i6 == size ? listW0.size() : (i6 + 1) * 500).toArray(new String[0]));
                gi.k.l(strArrSemGetUnsuspendablePackages, "context.packageManager.s…ablePackages(dividedList)");
                nm.l.z0(arrayList4, strArrSemGetUnsuspendablePackages);
                if (i6 == size) {
                    break;
                } else {
                    i6++;
                }
            }
        }
        if (arrayList4.isEmpty()) {
            return;
        }
        linkedHashSet.removeAll(nm.m.a1(arrayList4));
    }

    public static final void b(c cVar) {
        Collection collectionS0;
        ArrayList arrayList = cVar.f5864n;
        SemCscFeature semCscFeature = SemCscFeature.getInstance();
        byte[] bArrDecode = Base64.decode(ComponentConstants.SAMSUNG_MESSAGE_PACKAGE, 0);
        gi.k.l(bArrDecode, "decode(\"Y29tLnNhbXN1bmcu…Wdpbmc=\", Base64.DEFAULT)");
        String string = semCscFeature.getString(CscFeatureTagWrapper.TAG_CSCFEATURE_RIL_CONFIGCELLBROADCASTRECEIVERPKG, new String(bArrDecode, dn.a.f9100a));
        gi.k.l(string, "getInstance()\n          …      )\n                )");
        arrayList.add(string);
        String string2 = SemFloatingFeature.getInstance().getString("SEC_FLOATING_FEATURE_DWB_CONFIG_UNSUSPENDABLE_PACKAGE_NAME");
        gi.k.l(string2, "getInstance().getString(…ENDABLE_PACKAGE\n        )");
        if (!TextUtils.isEmpty(string2)) {
            List listA = new dn.f(";").a(string2);
            if (!listA.isEmpty()) {
                ListIterator listIterator = listA.listIterator(listA.size());
                while (true) {
                    if (!listIterator.hasPrevious()) {
                        collectionS0 = nm.o.f18313e;
                        break;
                    } else {
                        if (!(((String) listIterator.previous()).length() == 0)) {
                            collectionS0 = nm.m.S0(listA, listIterator.nextIndex() + 1);
                            break;
                        }
                    }
                }
            } else {
                collectionS0 = nm.o.f18313e;
                break;
            }
            nm.l.z0(arrayList, collectionS0.toArray(new String[0]));
        }
        Context context = cVar.f5857e;
        String[] packagesForUid = context.getPackageManager().getPackagesForUid(1000);
        if (packagesForUid != null) {
            nm.l.z0(arrayList, packagesForUid);
        }
        Intent intent = new Intent("android.intent.action.MAIN");
        intent.addCategory("android.intent.category.HOME");
        List<ResolveInfo> listQueryIntentActivities = context.getPackageManager().queryIntentActivities(intent, 65600);
        gi.k.l(listQueryIntentActivities, "context.packageManager.q…RESOLVED_FILTER\n        )");
        Iterator<T> it = listQueryIntentActivities.iterator();
        while (it.hasNext()) {
            ActivityInfo activityInfo = ((ResolveInfo) it.next()).activityInfo;
            if (activityInfo != null) {
                String str = activityInfo.packageName;
                gi.k.l(str, "info.activityInfo.packageName");
                arrayList.add(str);
            }
        }
    }

    @Override // com.honeyspace.sdk.source.AppTimerDataSource
    public final Flow getEvent() {
        return this.f5865o;
    }

    @Override // com.honeyspace.sdk.source.AppTimerDataSource
    public final IconState getIconState(ComponentKey componentKey) {
        gi.k.m(componentKey, "componentKey");
        return getIconState(componentKey.getPackageName(), componentKey.getUser(), componentKey.isSuspended());
    }

    @Override // com.honeyspace.sdk.source.AppTimerDataSource
    public final List getItems() {
        return nm.m.W0(this.f5863m);
    }

    @Override // com.honeyspace.sdk.source.AppTimerDataSource
    public final String getReason() {
        return this.f5860j;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f5859i;
    }

    @Override // com.honeyspace.sdk.source.AppTimerDataSource
    public final void updateApps(Context context, List list, String str) {
        gi.k.m(context, "context");
        gi.k.m(list, "apps");
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (gi.k.d(((AppItem) obj).getComponent().getPackageName(), str)) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            updateIconStateIfNeeded(context, (AppItem) it.next());
        }
    }

    @Override // com.honeyspace.sdk.source.AppTimerDataSource
    public final void updateIconStateIfNeeded(Context context, AppItem appItem) {
        gi.k.m(context, "context");
        gi.k.m(appItem, "appItem");
        if (this.f5863m.contains(appItem.getComponent().getPackageName())) {
            appItem.getComponent().updateSuspendState(context);
            if (gi.k.d(appItem.getComponent().getUser(), Process.myUserHandle())) {
                if (appItem.getComponent().isSuspended()) {
                    appItem.getIconState().postValue(IconState.APP_TIMER_SUSPENDED);
                } else {
                    appItem.getIconState().postValue(IconState.APP_TIMER_ENABLED);
                }
            }
        }
    }

    @Override // com.honeyspace.sdk.source.AppTimerDataSource
    public final IconState getIconState(String str, UserHandle userHandle, boolean z2) {
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        gi.k.m(userHandle, "user");
        boolean zD = gi.k.d(userHandle, Process.myUserHandle());
        if (z2) {
            return (getItems().contains(str) && zD) ? IconState.APP_TIMER_SUSPENDED : IconState.APP_SUSPENDED;
        }
        return (getItems().contains(str) && zD) ? IconState.APP_TIMER_ENABLED : IconState.NONE;
    }
}
