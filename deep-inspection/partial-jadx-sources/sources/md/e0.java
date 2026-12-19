package md;

import android.app.AppOpsManager;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.content.pm.ResolveInfo;
import android.os.Process;
import com.android.systemui.shared.system.PackageManagerWrapper;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.time.Duration;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import kotlin.coroutines.Continuation;

/* JADX INFO: loaded from: classes2.dex */
public final class e0 extends l {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final long f17770m = Duration.ofHours(3).toMillis();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f17771k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final c0 f17772l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(Context context, v vVar) {
        super(context, vVar);
        gi.k.m(context, "context");
        gi.k.m(vVar, "itemMaker");
        this.f17771k = "SuggestedAppsProvider[UsedCountItems]";
        this.f17772l = new c0(context);
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0126  */
    /* JADX WARN: Code duplicated, block: B:30:0x015b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:31:0x015c  */
    /* JADX WARN: Code duplicated, block: B:38:0x0137 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:40:? A[LOOP:0: B:23:0x0120->B:40:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:31:0x015c -> B:32:0x0161). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // md.l
    public final java.lang.Object a(java.util.Set r12, java.util.Set r13, java.util.Set r14, kotlin.coroutines.Continuation r15) {
        /*
            Method dump skipped, instruction units count: 368
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: md.e0.a(java.util.Set, java.util.Set, java.util.Set, kotlin.coroutines.Continuation):java.lang.Object");
    }

    @Override // md.l
    public final void b(int i6) {
        c0 c0Var = this.f17772l;
        Context context = c0Var.f17750e;
        Object systemService = context.getSystemService("appops");
        AppOpsManager appOpsManager = systemService instanceof AppOpsManager ? (AppOpsManager) systemService : null;
        boolean z2 = false;
        if (appOpsManager != null) {
            int iCheckOpNoThrow = appOpsManager.checkOpNoThrow("android:get_usage_stats", Process.myUid(), context.getPackageName());
            if (iCheckOpNoThrow != 3 ? iCheckOpNoThrow == 0 : context.checkCallingOrSelfPermission("android.permission.PACKAGE_USAGE_STATS") == 0) {
                z2 = true;
            }
            c0Var.f17754k = z2;
        } else {
            LogTagBuildersKt.warn(c0Var, "Fail to get AppOpsManager to checkPermission");
            c0Var.f17754k = false;
        }
        if (c0Var.f17754k) {
            this.f17800i = i6;
        } else {
            LogTagBuildersKt.info(this, "UsageStats is disabled");
        }
    }

    @Override // md.l
    public final Object d(Continuation continuation) {
        c0 c0Var = this.f17772l;
        HashSet hashSet = c0Var.f17753j;
        hashSet.clear();
        String packageName = c0Var.f17750e.getPackageName();
        gi.k.l(packageName, "context.packageName");
        hashSet.add(packageName);
        ArrayList arrayList = new ArrayList(3);
        PackageManagerWrapper.getInstance().getHomeActivities(arrayList);
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ActivityInfo activityInfo = ((ResolveInfo) it.next()).activityInfo;
            if (activityInfo != null) {
                String str = activityInfo.packageName;
                gi.k.l(str, "info.activityInfo.packageName");
                hashSet.add(str);
            }
        }
        hashSet.remove("com.android.settings");
        hashSet.add("android");
        hashSet.add("com.android.systemui");
        hashSet.add("com.google.android.packageinstaller");
        hashSet.add("com.samsung.android.mobileservice");
        hashSet.add("com.samsung.android.MtpApplication");
        hashSet.add("com.sec.android.daemonapp");
        return mm.n.f17980a;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17771k;
    }
}
