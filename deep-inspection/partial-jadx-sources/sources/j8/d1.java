package j8;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.ItemType;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes.dex */
public final class d1 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f14913e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f14914h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SpaceDB f14915i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final SpaceDB f14916j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final List f14917k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f14918l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final g0 f14919m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final k f14920n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final f1 f14921o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final w8.h0 f14922p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final String f14923q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final CoroutineScope f14924r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public mm.f f14925s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public String f14926t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public String f14927u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public String f14928v;
    public List w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f14929x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final mm.j f14930y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public HoneySpaceInfo f14931z;

    public d1(Context context) {
        String path;
        gi.k.m(context, "context");
        this.f14913e = context;
        this.f14914h = "SmartSwitchManager";
        f3.b0 b0VarR = k9.c.r(context, SpaceDB.class, "OneUI.db");
        b0VarR.b();
        SpaceDB spaceDB = (SpaceDB) b0VarR.a();
        this.f14915i = spaceDB;
        f3.b0 b0VarR2 = k9.c.r(context, SpaceDB.class, "HomeOnly.db");
        b0VarR2.b();
        SpaceDB spaceDB2 = (SpaceDB) b0VarR2.a();
        this.f14916j = spaceDB2;
        this.f14917k = uh.a.P(spaceDB, spaceDB2);
        this.f14919m = new g0();
        this.f14920n = new k();
        this.f14921o = new f1();
        this.f14922p = new w8.h0(context);
        File externalFilesDir = context.getApplicationContext().getExternalFilesDir(BnrUtils.SMART_SWITCH_BNR);
        this.f14923q = (externalFilesDir == null || (path = externalFilesDir.getPath()) == null) ? context.getDataDir().getPath() : path;
        this.f14924r = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO());
        this.f14926t = "";
        this.f14927u = "";
        this.f14928v = "";
        this.w = nm.o.f18313e;
        this.f14930y = gi.k.G(new g1.y(19, this));
    }

    public static int d(SpaceDB spaceDB, ItemType itemType, DisplayType displayType) throws Throwable {
        boolean z2;
        boolean z3;
        ArrayList arrayListJ = spaceDB.r().j(spaceDB.r().f(HoneyType.WORKSPACE.getType(), displayType), displayType);
        int iF = spaceDB.r().f(HoneyType.HOTSEAT.getType(), displayType);
        ArrayList arrayListD = spaceDB.r().d();
        ArrayList<ItemData> arrayList = new ArrayList();
        Iterator it = arrayListD.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((ItemData) next).getType() == itemType) {
                arrayList.add(next);
            }
        }
        int i6 = 0;
        for (ItemData itemData : arrayList) {
            int containerId = itemData.getContainerId();
            if (itemData.getContainerType() == ContainerType.FOLDER) {
                ItemData itemDataH = spaceDB.r().h(itemData.getContainerId());
                if (itemDataH.getType() == ItemType.FOLDER) {
                    if (arrayListJ.isEmpty()) {
                        z3 = false;
                        break;
                    }
                    Iterator it2 = arrayListJ.iterator();
                    while (true) {
                        if (!it2.hasNext()) {
                            z3 = false;
                            break;
                        }
                        if (((ItemGroupData) it2.next()).getId() == itemDataH.getContainerId()) {
                            z3 = true;
                            break;
                        }
                    }
                    if (z3) {
                        i6++;
                    }
                    if (iF == itemDataH.getContainerId()) {
                        i6++;
                    }
                }
            }
            if (itemData.getContainerType() == ContainerType.ITEM_GROUP) {
                if (arrayListJ.isEmpty()) {
                    z2 = false;
                    break;
                }
                Iterator it3 = arrayListJ.iterator();
                while (true) {
                    if (!it3.hasNext()) {
                        z2 = false;
                        break;
                    }
                    if (((ItemGroupData) it3.next()).getId() == containerId) {
                        z2 = true;
                        break;
                    }
                }
                if (z2) {
                    i6++;
                }
                if (containerId == iF) {
                    i6++;
                }
            }
        }
        return i6;
    }

    public final void a(boolean z2, Intent intent, DisplayType displayType) {
        BnrUtils bnrUtils = BnrUtils.INSTANCE;
        bnrUtils.onPrepared();
        DisplayType displayType2 = DisplayType.MAIN;
        f1 f1Var = this.f14921o;
        String str = this.f14923q;
        if (displayType == displayType2) {
            f1Var.a(new File(str));
        }
        gi.k.l(str, "path");
        String str2 = this.f14928v;
        Context context = this.f14913e;
        boolean z3 = false;
        BnrUtils.BnrResult bnrResultB = new h(context, str, str2).b(displayType, new c1(this, 0));
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && displayType == displayType2) {
            LogTagBuildersKt.info(this, "backupComplete result : " + bnrResultB.getResult() + ", errorCode : " + bnrResultB.getErrorCode());
            bnrUtils.onCompleted();
            return;
        }
        if (gi.k.d(this.f14928v, "SmartSwitch")) {
            LogTagBuildersKt.info(this, "backup pathUris : " + this.w);
            List list = this.w;
            f1Var.getClass();
            if (f1.d(list).size() >= 1) {
                try {
                    File[] fileArrListFiles = new File(str).listFiles();
                    if (fileArrListFiles != null) {
                        for (File file : fileArrListFiles) {
                            w8.h0 h0Var = this.f14922p;
                            ArrayList arrayListT = h0Var.t(intent);
                            if (arrayListT.isEmpty()) {
                                throw new IllegalArgumentException("copy can not find dstUri");
                            }
                            h0Var.j((Uri) arrayListT.get(0), file);
                        }
                    }
                    z3 = true;
                } catch (Exception e3) {
                    LogTagBuildersKt.warn(this, "Fail to copy backup file to [$], intent[" + intent + "], " + e3);
                }
            }
            if (!z3) {
                bnrResultB.setResult(1);
                bnrResultB.setErrorCode(6);
            }
        }
        Intent intentPutExtra = b(bnrResultB, true, z2).putExtra("EXPORT_SESSION_TIME", this.f14927u);
        gi.k.l(intentPutExtra, "createBroadcastIntent(re…    sessionTime\n        )");
        context.sendBroadcast(intentPutExtra, "com.wssnps.permission.COM_WSSNPS");
        if (!this.f14918l) {
            f1Var.b(str);
        }
        LogTagBuildersKt.info(this, "backupComplete result : " + bnrResultB.getResult() + ", errorCode : " + bnrResultB.getErrorCode());
        BnrUtils.INSTANCE.onCompleted();
    }

    public final Intent b(BnrUtils.BnrResult bnrResult, boolean z2, boolean z3) {
        String str;
        if (z2) {
            str = z3 ? BnrUtils.RESPONSE_BACKUP_HOMESCREEN_FOR_SECURE_FOLDER : BnrUtils.RESPONSE_BACKUP_HOMESCREEN;
        } else {
            if (z2) {
                throw new androidx.fragment.app.y();
            }
            str = z3 ? BnrUtils.RESPONSE_RESTORE_HOMESCREEN_FOR_SECURE_FOLDER : BnrUtils.RESPONSE_RESTORE_HOMESCREEN;
        }
        Intent intentPutExtra = new Intent(str).putExtra("RESULT", bnrResult.getResult()).putExtra("ERR_CODE", bnrResult.getErrorCode()).putExtra("REQ_SIZE", bnrResult.getFileLength()).putExtra("SOURCE", this.f14928v);
        gi.k.l(intentPutExtra, "Intent(\n            when…utExtra(\"SOURCE\", source)");
        return intentPutExtra;
    }

    public final int c(ItemType itemType, DisplayType displayType) throws Throwable {
        boolean z2;
        boolean z3;
        SpaceDB spaceDB = this.f14915i;
        ArrayList arrayListJ = spaceDB.r().j(spaceDB.r().f(HoneyType.APPLIST.getType(), displayType), displayType);
        ArrayList arrayListD = spaceDB.r().d();
        ArrayList<ItemData> arrayList = new ArrayList();
        Iterator it = arrayListD.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((ItemData) next).getType() == itemType) {
                arrayList.add(next);
            }
        }
        int i6 = 0;
        for (ItemData itemData : arrayList) {
            int containerId = itemData.getContainerId();
            if (itemData.getContainerType() == ContainerType.FOLDER) {
                ItemData itemDataH = spaceDB.r().h(itemData.getContainerId());
                if (itemDataH.getType() == ItemType.FOLDER) {
                    if (arrayListJ.isEmpty()) {
                        z3 = false;
                        break;
                    }
                    Iterator it2 = arrayListJ.iterator();
                    while (true) {
                        if (!it2.hasNext()) {
                            z3 = false;
                            break;
                        }
                        if (((ItemGroupData) it2.next()).getId() == itemDataH.getContainerId()) {
                            z3 = true;
                            break;
                        }
                    }
                    if (z3) {
                        i6++;
                    }
                }
            }
            if (itemData.getContainerType() == ContainerType.ITEM_GROUP) {
                if (arrayListJ.isEmpty()) {
                    z2 = false;
                    break;
                }
                Iterator it3 = arrayListJ.iterator();
                while (true) {
                    if (!it3.hasNext()) {
                        z2 = false;
                        break;
                    }
                    if (((ItemGroupData) it3.next()).getId() == containerId) {
                        z2 = true;
                        break;
                    }
                }
                if (z2) {
                    i6++;
                }
            }
        }
        return i6;
    }

    public final SALogging e() {
        return (SALogging) this.f14930y.getValue();
    }

    public final void f(Context context, DisplayType displayType) {
        int iC = c(ItemType.APP, displayType);
        int iC2 = c(ItemType.FOLDER, displayType);
        SALogging.insertStatusLog$default(e(), context, SALogging.Constants.Status.RESTORED_APP_ICON_ON_APPS, iC, null, false, 24, null);
        SALogging.insertStatusLog$default(e(), context, SALogging.Constants.Status.RESTORED_FOLDER_ON_APPS, iC2, null, false, 24, null);
    }

    public final void g(boolean z2, Context context, DisplayType displayType) {
        SpaceDB spaceDB = z2 ? this.f14916j : this.f14915i;
        int iD = d(spaceDB, ItemType.APP, displayType);
        int iD2 = d(spaceDB, ItemType.SHORTCUT, displayType);
        int iD3 = d(spaceDB, ItemType.DEEP_SHORTCUT, displayType);
        int iD4 = d(spaceDB, ItemType.FOLDER, displayType);
        int iD5 = d(spaceDB, ItemType.WIDGET, displayType);
        SALogging.insertStatusLog$default(e(), context, z2 ? SALogging.Constants.Status.RESTORED_APP_ICON_ON_HOME_ONLY : SALogging.Constants.Status.RESTORED_APP_ICON_ON_HOME, iD, null, false, 24, null);
        SALogging.insertStatusLog$default(e(), context, z2 ? SALogging.Constants.Status.RESTORED_SHORTCUTS_ON_HOME_ONLY : SALogging.Constants.Status.RESTORED_SHORTCUTS_ON_HOME, iD2 + iD3, null, false, 24, null);
        SALogging.insertStatusLog$default(e(), context, z2 ? SALogging.Constants.Status.RESTORED_FOLDER_ON_HOME_ONLY : SALogging.Constants.Status.RESTORED_FOLDER_ON_HOME, iD4, null, false, 24, null);
        SALogging.insertStatusLog$default(e(), context, z2 ? SALogging.Constants.Status.RESTORED_WIDGET_ON_HOME_ONLY : SALogging.Constants.Status.RESTORED_WIDGET_ON_HOME, iD5, null, false, 24, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14914h;
    }
}
