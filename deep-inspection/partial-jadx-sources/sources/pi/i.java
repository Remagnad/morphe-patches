package pi;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.os.UserHandle;
import android.os.UserManager;
import android.util.Log;
import com.honeyspace.common.utils.MultiWindowUtils;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.samsung.android.knox.SemPersonaManager;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f20387a;

    static {
        HashMap map = new HashMap();
        f20387a = map;
        map.put(new ComponentName("com.samsung.android.visionintelligence", "com.samsung.android.visionintelligence.viPreviewActivity"), Boolean.TRUE);
    }

    public static ArrayList a(Context context, boolean z2) {
        boolean z3;
        gi.k.m(context, "context");
        ArrayList arrayList = new ArrayList();
        for (Map.Entry entry : f20387a.entrySet()) {
            ApplicationInfo applicationInfo = null;
            boolean z9 = false;
            if ((entry != null ? (ComponentName) entry.getKey() : null) != null && entry.getValue() != null && (!z2 || gi.k.d(entry.getValue(), Boolean.FALSE))) {
                Object key = entry.getKey();
                gi.k.j(key);
                String packageName = ((ComponentName) key).getPackageName();
                PackageManager packageManager = context.getPackageManager();
                try {
                    gi.k.j(packageName);
                    applicationInfo = packageManager.getApplicationInfo(packageName, 0);
                    z3 = true;
                } catch (PackageManager.NameNotFoundException unused) {
                    z3 = false;
                }
                if (applicationInfo == null || !applicationInfo.enabled) {
                    z3 = false;
                }
                if (z3) {
                    z9 = true;
                }
            }
            if (z9) {
                Object key2 = entry.getKey();
                gi.k.l(key2, "entry.key");
                UserHandle userHandleSemOf = UserHandle.semOf(hi.a.F0());
                gi.k.l(userHandleSemOf, "semOf(SemWrapper.semGetCurrentUser())");
                arrayList.add(new ComponentKey((ComponentName) key2, userHandleSemOf));
            }
        }
        return arrayList;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v2, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r3v3, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r3v4, types: [java.util.List] */
    public static ArrayList b(Context context, GlobalSettingsDataSource globalSettingsDataSource) {
        gi.k.m(context, "context");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        ArrayList arrayList = new ArrayList();
        Intent intent = new Intent("android.intent.action.MAIN");
        intent.addCategory("android.intent.category.LAUNCHER");
        ?? arrayList2 = new ArrayList();
        try {
            Object systemService = context.getSystemService("user");
            gi.k.k(systemService, "null cannot be cast to non-null type android.os.UserManager");
            UserManager userManager = (UserManager) systemService;
            int iF0 = hi.a.F0();
            ArrayList<UserHandle> arrayList3 = new ArrayList();
            if (iF0 != 0) {
                arrayList3.add(UserHandle.semOf(iF0));
            } else {
                List<UserHandle> userProfiles = userManager.getUserProfiles();
                gi.k.l(userProfiles, "userManager.userProfiles");
                arrayList3.addAll(d(context, userProfiles, iF0, globalSettingsDataSource));
            }
            for (UserHandle userHandle : arrayList3) {
                gi.k.l(userHandle, "user");
                PackageManager packageManager = context.getPackageManager();
                gi.k.l(packageManager, "context.packageManager");
                arrayList2.addAll(hi.a.R0(packageManager, intent, hi.a.H0(userHandle)));
            }
        } catch (Exception e3) {
            Log.i("AppsEdge.PackageManagerHelper", "getAppInfoList fail " + e3);
            arrayList2 = Collections.emptyList();
            gi.k.l(arrayList2, "emptyList()");
        }
        for (ResolveInfo resolveInfo : arrayList2) {
            if (MultiWindowUtils.INSTANCE.isSupportMultiWindow(resolveInfo)) {
                gi.k.m(resolveInfo, "resolveInfo");
                ActivityInfo activityInfo = resolveInfo.activityInfo;
                ComponentName componentName = new ComponentName(activityInfo.packageName, activityInfo.name);
                ActivityInfo activityInfo2 = resolveInfo.activityInfo;
                UserHandle userHandleSemOf = UserHandle.semOf((activityInfo2 != null ? activityInfo2.applicationInfo : null) != null ? UserHandle.semGetUserId(activityInfo2.applicationInfo.uid) : hi.a.I0());
                gi.k.l(userHandleSemOf, "semOf(getUserId(resolveInfo))");
                ComponentKey componentKey = new ComponentKey(componentName, userHandleSemOf);
                ActivityInfo activityInfo3 = resolveInfo.activityInfo;
                gi.k.l(activityInfo3, "resolveInfo.activityInfo");
                ComponentName componentName2 = new ComponentName(activityInfo3.packageName, activityInfo3.name);
                if (!(gi.k.d("com.samsung.android.appseparation", componentName2.getPackageName()) || gi.k.d(ii.a.f14555a, componentName2) || gi.k.d("com.samsung.android.visionintelligence", componentName2.getPackageName()))) {
                    arrayList.add(componentKey);
                }
            }
        }
        return arrayList;
    }

    public static boolean c(String str) {
        if (str != null) {
            Set setEntrySet = f20387a.entrySet();
            gi.k.l(setEntrySet, "sComponentMapWithoutCategoryLauncher.entries");
            Iterator it = setEntrySet.iterator();
            while (it.hasNext()) {
                if (gi.k.d(((ComponentName) ((Map.Entry) it.next()).getKey()).getPackageName(), str)) {
                    return true;
                }
            }
        }
        return false;
    }

    public static ArrayList d(Context context, List list, int i6, GlobalSettingsDataSource globalSettingsDataSource) {
        ArrayList arrayList = new ArrayList();
        boolean zC0 = hi.a.c0();
        Integer num = (Integer) globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getMINIMAL_BATTERY_USE()).getValue();
        boolean z2 = num != null && num.intValue() == 1;
        int size = list.size();
        for (int i10 = 0; i10 < size; i10++) {
            UserHandle userHandle = (UserHandle) list.get(i10);
            if (hi.a.H0(userHandle) == i6) {
                arrayList.add(userHandle);
            } else if (!z2) {
                int iH0 = hi.a.H0(userHandle);
                if (SemPersonaManager.isSecureFolderId(iH0)) {
                    boolean zA = new mi.e().a(context).a(iH0);
                    Log.i("AppsEdge.PackageManagerHelper", "Exclude secure folder user, id=" + hi.a.H0(userHandle) + ", isDeviceLockForSecureFolder=" + zA);
                } else if (hi.a.p0(iH0, zC0)) {
                    android.support.v4.media.e.x("Exclude app separation mode user, id = ", iH0, "AppsEdge.PackageManagerHelper");
                } else {
                    arrayList.add(userHandle);
                }
            }
        }
        return arrayList;
    }
}
