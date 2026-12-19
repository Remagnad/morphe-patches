package p8;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.os.UserHandle;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.database.field.DisplayType;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.model.BackupLayout;
import dagger.hilt.EntryPoints;
import java.util.List;
import java.util.function.Consumer;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g implements Consumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f19775a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f19776b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f19777c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f19778d;

    public /* synthetic */ g(Object obj, Object obj2, int i6, Object obj3) {
        this.f19775a = i6;
        this.f19776b = obj;
        this.f19777c = obj2;
        this.f19778d = obj3;
    }

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        int i6 = this.f19775a;
        Object obj2 = this.f19778d;
        Object obj3 = this.f19777c;
        Object obj4 = this.f19776b;
        switch (i6) {
            case 0:
                j jVar = (j) obj4;
                HoneyGeneratedComponentManager honeyGeneratedComponentManager = (HoneyGeneratedComponentManager) obj3;
                q8.g gVar = (q8.g) obj2;
                BackupLayout.RestoreLayoutInfo restoreLayoutInfo = (BackupLayout.RestoreLayoutInfo) obj;
                gi.k.m(jVar, "this$0");
                gi.k.m(honeyGeneratedComponentManager, "$generatedComponentManager");
                gi.k.m(gVar, "$honeySpaceComponentManager");
                LogTagBuildersKt.info(jVar, "RestoreLayoutInfo : " + restoreLayoutInfo.mPath + ", " + restoreLayoutInfo.mFileName);
                x xVar = (x) jVar.f19794h.get(4);
                if (xVar != null) {
                    Plugin plugin = xVar.f19899b;
                    BackupLayout backupLayout = plugin instanceof BackupLayout ? (BackupLayout) plugin : null;
                    if (backupLayout != null) {
                        Context context = jVar.f19793e;
                        SharedPreferences sharedPreferences = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0);
                        gi.k.l(sharedPreferences, "context.getSharedPrefere…ATE\n                    )");
                        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
                        editorEdit.putString(BnrUtils.AUTO_BACKUP_FILE, restoreLayoutInfo.mFileName);
                        editorEdit.apply();
                        j8.i0 i0Var = new j8.i0(context);
                        DisplayType displayType = DisplayType.MAIN;
                        String str = restoreLayoutInfo.mPath;
                        gi.k.l(str, "it.mPath");
                        j8.i0.a(i0Var, displayType, str, BnrUtils.AUTO_BACKUP_SOURCE, false, j8.j0.f15013j, 8);
                        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                            DisplayType displayType2 = DisplayType.COVER;
                            String str2 = restoreLayoutInfo.mPath;
                            gi.k.l(str2, "it.mPath");
                            j8.i0.a(i0Var, displayType2, str2, BnrUtils.AUTO_BACKUP_SOURCE, false, j8.j0.f15014k, 8);
                        }
                        HoneySpaceInfo honeySpaceInfo = ((gl.q) ((j8.u) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(honeyGeneratedComponentManager, 0, 1, null), j8.u.class))).f12337a;
                        CoroutineScope coroutineScope = (CoroutineScope) jVar.f19795i.mo181invoke();
                        if (coroutineScope != null) {
                            BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new i(honeySpaceInfo, jVar, gVar, null), 3, null);
                        }
                        backupLayout.restoreComplete();
                    }
                }
                break;
            default:
                List list = (List) obj4;
                md.k kVar = (md.k) obj3;
                List list2 = (List) obj2;
                md.b bVar = (md.b) obj;
                int i10 = md.k.f17790s;
                gi.k.m(list, "$userList");
                gi.k.m(kVar, "this$0");
                gi.k.m(list2, "$items");
                gi.k.m(bVar, "key");
                UserHandle userHandle = bVar.f17739b;
                if (!list.contains(userHandle)) {
                    LogTagBuildersKt.warn(kVar, "makeAppInfoFromPendingList : wrong key state - " + bVar);
                } else {
                    Context context2 = kVar.f17798e;
                    gi.k.m(context2, "context");
                    String str3 = bVar.f17738a;
                    gi.k.m(str3, ParserConstants.ATTR_PACKAGE_NAME);
                    gi.k.m(userHandle, "user");
                    Object systemService = context2.getApplicationContext().getSystemService("launcherapps");
                    gi.k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
                    List<LauncherActivityInfo> activityList = ((LauncherApps) systemService).getActivityList(str3, userHandle);
                    gi.k.l(activityList, "launcherApps.getActivityList(packageName, user)");
                    list2.addAll(activityList);
                }
                break;
        }
    }
}
