package md;

import android.content.ComponentName;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.entity.IconData;
import com.honeyspace.sdk.source.IconSource;
import java.time.Duration;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Date;
import java.util.HashSet;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Deferred;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.SharingStarted;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends l {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final long f17789r = Duration.ofHours(12).toMillis();

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final /* synthetic */ int f17790s = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CoroutineScope f17791k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final um.e f17792l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f17793m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final HashSet f17794n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList f17795o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f17796p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final SharedPreferences f17797q;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(Context context, v vVar, CoroutineScope coroutineScope, x xVar) {
        super(context, vVar);
        gi.k.m(context, "context");
        gi.k.m(vVar, "itemMaker");
        gi.k.m(coroutineScope, "scope");
        this.f17791k = coroutineScope;
        this.f17792l = xVar;
        this.f17793m = "SuggestedAppsProvider[InstalledItems]";
        this.f17794n = new HashSet();
        this.f17795o = new ArrayList();
        SharedPreferences sharedPreferences = context.getSharedPreferences(BnrUtils.RECENTS_SHARED_PREF_KEY, 0);
        gi.k.l(sharedPreferences, "context.getSharedPrefere…ontext.MODE_PRIVATE\n    )");
        this.f17797q = sharedPreferences;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v2, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r1v3, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r1v4 */
    public static final Object e(k kVar, Continuation continuation) {
        e eVar;
        kVar.getClass();
        if (continuation instanceof e) {
            eVar = (e) continuation;
            int i6 = eVar.f17769k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                eVar.f17769k = i6 - Integer.MIN_VALUE;
            } else {
                eVar = new e(kVar, continuation);
            }
        } else {
            eVar = new e(kVar, continuation);
        }
        Object obj = eVar.f17767i;
        ?? coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = eVar.f17769k;
        if (i10 == 0) {
            uh.a.l0(obj);
            ArrayList arrayList = new ArrayList();
            IconSource iconSource = kVar.f17801j.getIconSource();
            long jCurrentTimeMillis = System.currentTimeMillis() - f17789r;
            int i11 = kVar.f17800i + 5;
            eVar.f17765e = kVar;
            eVar.f17766h = arrayList;
            eVar.f17769k = 1;
            Object recentlyInstalledItem = iconSource.getRecentlyInstalledItem(jCurrentTimeMillis, i11, eVar);
            if (recentlyInstalledItem != coroutine_suspended) {
                coroutine_suspended = arrayList;
                obj = recentlyInstalledItem;
            }
            return coroutine_suspended;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ArrayList arrayList2 = eVar.f17766h;
        k kVar2 = eVar.f17765e;
        uh.a.l0(obj);
        coroutine_suspended = arrayList2;
        kVar = kVar2;
        List<IconData> list = (List) obj;
        if (!list.isEmpty()) {
            for (IconData iconData : list) {
                ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(iconData.getComponentName());
                UserHandle userHandle = UserHandleWrapper.INSTANCE.getUserHandle(iconData.getProfileId());
                if (componentNameUnflattenFromString != null) {
                    Context context = kVar.f17798e;
                    String packageName = componentNameUnflattenFromString.getPackageName();
                    gi.k.l(packageName, "cn.packageName");
                    gi.k.m(context, "context");
                    gi.k.m(userHandle, "user");
                    Object systemService = context.getApplicationContext().getSystemService("launcherapps");
                    gi.k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
                    List<LauncherActivityInfo> activityList = ((LauncherApps) systemService).getActivityList(packageName, userHandle);
                    gi.k.l(activityList, "launcherApps.getActivityList(packageName, user)");
                    coroutine_suspended.addAll(activityList);
                    if (coroutine_suspended.size() >= kVar.f17800i + 5) {
                        break;
                    }
                }
            }
        }
        return coroutine_suspended;
    }

    /* JADX WARN: Code duplicated, block: B:48:0x018f  */
    /* JADX WARN: Code duplicated, block: B:50:0x01a5  */
    /* JADX WARN: Code duplicated, block: B:61:0x01ed A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:62:0x01ee A[EDGE_INSN: B:62:0x01ee->B:63:0x01f1 BREAK  A[LOOP:0: B:46:0x0188->B:69:0x0188]] */
    /* JADX WARN: Code duplicated, block: B:66:0x01c6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:67:0x01fc A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:70:0x0188 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:62:0x01ee -> B:63:0x01f1). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:48:0x018f
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // md.l
    public final java.lang.Object a(java.util.Set r20, java.util.Set r21, java.util.Set r22, kotlin.coroutines.Continuation r23) {
        /*
            Method dump skipped, instruction units count: 527
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: md.k.a(java.util.Set, java.util.Set, java.util.Set, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // md.l
    public final Object d(Continuation continuation) {
        f fVar;
        ArrayList arrayList;
        if (continuation instanceof f) {
            fVar = (f) continuation;
            int i6 = fVar.f17776j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                fVar.f17776j = i6 - Integer.MIN_VALUE;
            } else {
                fVar = new f(this, continuation);
            }
        } else {
            fVar = new f(this, continuation);
        }
        Object objAwait = fVar.f17774h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = fVar.f17776j;
        if (i10 == 0) {
            uh.a.l0(objAwait);
            FlowKt.shareIn(FlowKt.m227catch(FlowKt.callbackFlow(new i(this, null)), new j(this, null)), this.f17791k, SharingStarted.Companion.getEagerly(), 0);
            SharedPreferences sharedPreferences = this.f17797q;
            this.f17796p = sharedPreferences.getLong("KEY_INIT_TIME", 0L);
            long jCurrentTimeMillis = System.currentTimeMillis();
            long j10 = this.f17796p;
            if (j10 == 0 || j10 > jCurrentTimeMillis) {
                this.f17796p = jCurrentTimeMillis;
                sharedPreferences.edit().putLong("KEY_INIT_TIME", this.f17796p).apply();
            }
            LogTagBuildersKt.info(this, "Initialized time=" + new Date(this.f17796p));
            this.f17794n.clear();
            Deferred deferredAsync$default = BuildersKt__Builders_commonKt.async$default(this.f17791k, null, null, new g(this, null), 3, null);
            arrayList = this.f17795o;
            fVar.f17773e = arrayList;
            fVar.f17776j = 1;
            objAwait = deferredAsync$default.await(fVar);
            if (objAwait == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            arrayList = fVar.f17773e;
            uh.a.l0(objAwait);
        }
        arrayList.addAll((Collection) objAwait);
        return mm.n.f17980a;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17793m;
    }
}
