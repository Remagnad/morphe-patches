package com.honeyspace.core.repository;

import android.content.ContentProvider;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Process;
import android.os.UserHandle;
import android.os.UserManager;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.omc.OpenMarketCustomizationOperator;
import com.honeyspace.sdk.source.BadgeData;
import com.honeyspace.sdk.source.BadgeDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.PackageKey;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.lang.reflect.InvocationTargetException;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.channels.BufferOverflow;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class e implements BadgeDataSource, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f5901e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f5902h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoroutineDispatcher f5903i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f5904j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Uri f5905k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String[] f5906l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ConcurrentHashMap f5907m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ConcurrentHashMap f5908n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ConcurrentHashMap f5909o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final MutableSharedFlow f5910p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final SharedFlow f5911q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final d1.a f5912r;

    @Inject
    public e(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(coroutineDispatcher, "defaultDispatcher");
        this.f5901e = context;
        this.f5902h = coroutineScope;
        this.f5903i = coroutineDispatcher;
        this.f5904j = "BadgeDataSourceImpl";
        this.f5905k = Uri.parse("content://com.sec.badge/apps");
        this.f5906l = new String[]{OpenMarketCustomizationOperator.OMC_COLS_PACKAGE, "class", "badgecount"};
        this.f5907m = new ConcurrentHashMap();
        this.f5908n = new ConcurrentHashMap();
        this.f5909o = new ConcurrentHashMap();
        MutableSharedFlow MutableSharedFlow = SharedFlowKt.MutableSharedFlow(0, 64, BufferOverflow.DROP_OLDEST);
        this.f5910p = MutableSharedFlow;
        this.f5911q = FlowKt.asSharedFlow(MutableSharedFlow);
        this.f5912r = new d1.a(this, 2);
    }

    public static final void a(e eVar) {
        Cursor cursorQuery;
        synchronized (eVar) {
            try {
                List<UserHandle> userProfiles = ((UserManager) eVar.f5901e.getSystemService(UserManager.class)).getUserProfiles();
                gi.k.l(userProfiles, "context.getSystemService…:class.java).userProfiles");
                Iterator<T> it = userProfiles.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        return;
                    }
                    UserHandle userHandle = (UserHandle) it.next();
                    Uri uriB = userHandle.equals(Process.myUserHandle()) ? eVar.f5905k : eVar.b(userHandle);
                    if (uriB != null) {
                        try {
                            cursorQuery = eVar.f5901e.getContentResolver().query(uriB, eVar.f5906l, null, null, null);
                            if (cursorQuery == null) {
                                break;
                            }
                            try {
                                if (cursorQuery.getCount() <= 0) {
                                    break;
                                }
                                while (cursorQuery.moveToNext()) {
                                    String string = cursorQuery.getString(0);
                                    gi.k.l(string, "c.getString(0)");
                                    int i6 = cursorQuery.getInt(2);
                                    PackageKey packageKey = new PackageKey(string, userHandle);
                                    Integer num = (Integer) eVar.f5907m.get(packageKey);
                                    if (num == null || num.intValue() != i6) {
                                        LogTagBuildersKt.info(eVar, "Badge Provider update. " + packageKey + ": " + eVar.f5907m.get(packageKey) + " -> " + i6);
                                        eVar.f5907m.put(packageKey, Integer.valueOf(i6));
                                        eVar.notify(packageKey);
                                    }
                                }
                                k9.c.l(cursorQuery, null);
                            } catch (Throwable th2) {
                                try {
                                    throw th2;
                                } catch (Throwable th3) {
                                    k9.c.l(cursorQuery, th2);
                                    throw th3;
                                }
                            }
                        } catch (SecurityException unused) {
                            LogTagBuildersKt.errorInfo(eVar, "Security Exception: updateBadgeCountFromProvider");
                        }
                    }
                }
                LogTagBuildersKt.info(eVar, "Cursor is null");
                k9.c.l(cursorQuery, null);
            } catch (Throwable th4) {
                throw th4;
            }
        }
    }

    public final Uri b(UserHandle userHandle) {
        Uri uri;
        Uri.Builder builderBuildUpon;
        Uri.Builder builderAppendQueryParameter;
        try {
            Object objInvoke = ContentProvider.class.getMethod("maybeAddUserId", Uri.class, Integer.TYPE).invoke(null, this.f5905k, Integer.valueOf(userHandle.hashCode()));
            gi.k.k(objInvoke, "null cannot be cast to non-null type android.net.Uri");
            uri = (Uri) objInvoke;
        } catch (IllegalAccessException e3) {
            LogTagBuildersKt.errorInfo(this, "Failed to invoke : " + e3.getMessage());
            uri = null;
        } catch (NoSuchMethodException e10) {
            LogTagBuildersKt.errorInfo(this, "Failed to invoke : " + e10.getMessage());
            uri = null;
        } catch (InvocationTargetException e11) {
            LogTagBuildersKt.errorInfo(this, "Failed to invoke : " + e11.getMessage());
            uri = null;
        }
        if (uri == null || (builderBuildUpon = uri.buildUpon()) == null || (builderAppendQueryParameter = builderBuildUpon.appendQueryParameter("noMultiUser", ParserConstants.VALUE_TRUE)) == null) {
            return null;
        }
        return builderAppendQueryParameter.build();
    }

    @Override // com.honeyspace.sdk.source.BadgeDataSource
    public final void clear() {
        ConcurrentHashMap concurrentHashMap = this.f5908n;
        Set setKeySet = concurrentHashMap.keySet();
        gi.k.l(setKeySet, "countMap.keys");
        concurrentHashMap.clear();
        this.f5909o.clear();
        for (Object obj : nm.m.a1(setKeySet)) {
            gi.k.l(obj, "iterator.next()");
            notify((PackageKey) obj);
        }
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0059  */
    @Override // com.honeyspace.sdk.source.BadgeDataSource
    public final int get(PackageKey packageKey) {
        int iIntValue;
        gi.k.m(packageKey, "packageKey");
        Integer num = (Integer) this.f5907m.get(packageKey);
        int i6 = 0;
        if (num == null) {
            num = 0;
        }
        int iIntValue2 = num.intValue();
        ConcurrentHashMap concurrentHashMap = (ConcurrentHashMap) this.f5908n.get(packageKey);
        if (concurrentHashMap != null) {
            Iterator it = concurrentHashMap.entrySet().iterator();
            iIntValue = 0;
            while (it.hasNext()) {
                iIntValue += ((Number) ((Map.Entry) it.next()).getValue()).intValue();
            }
        } else {
            iIntValue = 0;
        }
        ConcurrentHashMap concurrentHashMap2 = this.f5909o;
        if (gi.k.d(concurrentHashMap2.get(packageKey), Boolean.TRUE)) {
            if (iIntValue2 > 0) {
                i6 = iIntValue2;
            }
        } else if (iIntValue <= 0 || iIntValue2 <= 0) {
            i6 = iIntValue;
        } else {
            i6 = iIntValue2;
        }
        if (i6 > 0) {
            LogTagBuildersKt.info(this, "Get notification count. " + packageKey + " - forceBadgeCount: " + concurrentHashMap2.get(packageKey) + ", notification listener: " + iIntValue + ", badge provider: " + iIntValue2);
        }
        return i6;
    }

    @Override // com.honeyspace.sdk.source.BadgeDataSource
    public final Flow getCounter() {
        return this.f5911q;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f5904j;
    }

    @Override // com.honeyspace.sdk.source.BadgeDataSource
    public final synchronized void notify(PackageKey packageKey) {
        gi.k.m(packageKey, "packageKey");
        this.f5910p.tryEmit(new BadgeData(packageKey, get(packageKey)));
    }

    @Override // com.honeyspace.sdk.source.BadgeDataSource
    public final void notifyAllPackages() {
        Iterator it = this.f5908n.entrySet().iterator();
        while (it.hasNext()) {
            notify((PackageKey) ((Map.Entry) it.next()).getKey());
        }
    }

    @Override // com.honeyspace.sdk.source.BadgeDataSource
    public final void registerBadgeObserver() {
        BuildersKt__Builders_commonKt.launch$default(this.f5902h, this.f5903i, null, new d(this, null), 2, null);
    }

    @Override // com.honeyspace.sdk.source.BadgeDataSource
    public final void remove(PackageKey packageKey, String str, int i6) {
        gi.k.m(packageKey, "packageKey");
        gi.k.m(str, "notificationKey");
        ConcurrentHashMap concurrentHashMap = this.f5908n;
        ConcurrentHashMap concurrentHashMap2 = (ConcurrentHashMap) concurrentHashMap.get(packageKey);
        if (concurrentHashMap2 != null) {
        }
        ConcurrentHashMap concurrentHashMap3 = (ConcurrentHashMap) concurrentHashMap.get(packageKey);
        boolean z2 = false;
        if (concurrentHashMap3 != null && concurrentHashMap3.size() == 0) {
            z2 = true;
        }
        if (z2) {
            this.f5909o.remove(packageKey);
            concurrentHashMap.remove(packageKey);
        }
        notify(packageKey);
    }

    @Override // com.honeyspace.sdk.source.BadgeDataSource
    public final void unregisterBadgeObserver() {
        this.f5901e.getContentResolver().unregisterContentObserver(this.f5912r);
    }

    @Override // com.honeyspace.sdk.source.BadgeDataSource
    public final void update(PackageKey packageKey, String str, int i6, boolean z2, boolean z3) {
        gi.k.m(packageKey, "packageKey");
        gi.k.m(str, "notificationKey");
        ConcurrentHashMap concurrentHashMap = this.f5908n;
        ConcurrentHashMap concurrentHashMap2 = (ConcurrentHashMap) concurrentHashMap.get(packageKey);
        if (concurrentHashMap2 == null) {
            concurrentHashMap2 = new ConcurrentHashMap();
        }
        concurrentHashMap.put(packageKey, concurrentHashMap2);
        ConcurrentHashMap concurrentHashMap3 = (ConcurrentHashMap) concurrentHashMap.get(packageKey);
        if (concurrentHashMap3 != null) {
            concurrentHashMap3.put(str, Integer.valueOf(i6));
        }
        this.f5909o.put(packageKey, Boolean.valueOf(z2));
        if (z3) {
            notify(packageKey);
        }
    }

    @Override // com.honeyspace.sdk.source.BadgeDataSource
    public final int get(ComponentKey componentKey) {
        gi.k.m(componentKey, "component");
        return get(new PackageKey(componentKey.getPackageName(), componentKey.getUser()));
    }
}
