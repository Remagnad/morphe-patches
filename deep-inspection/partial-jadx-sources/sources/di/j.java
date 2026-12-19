package di;

import android.content.ComponentName;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.ItemKt;
import java.util.ArrayList;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineDispatcher;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class j implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final w f8914e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final GlobalSettingsDataSource f8915h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoroutineDispatcher f8916i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final gi.l f8917j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f8918k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f8919l;

    @Inject
    public j(w wVar, GlobalSettingsDataSource globalSettingsDataSource, CoroutineDispatcher coroutineDispatcher, gi.l lVar) {
        gi.k.m(wVar, "dbHelper");
        gi.k.m(globalSettingsDataSource, "settingDataSource");
        gi.k.m(coroutineDispatcher, "ioDispatcher");
        gi.k.m(lVar, "logger");
        this.f8914e = wVar;
        this.f8915h = globalSettingsDataSource;
        this.f8916i = coroutineDispatcher;
        this.f8917j = lVar;
        this.f8918k = "AppsEdge.AppsEdgeLegacyRestoreHelper";
        boolean z2 = ki.d.f16552a;
        this.f8919l = ki.d.f16557f;
    }

    public final void a(int i6, String str, ArrayList arrayList) {
        String strFlattenToShortString;
        LogTagBuildersKt.info(this, "addAppItem pos:" + i6 + " info:" + str);
        List listD0 = dn.n.D0(str, new String[]{ItemKt.OLD_DELIMITER_USER_ID});
        int iI0 = listD0.size() == 1 ? hi.a.I0() : Integer.parseInt((String) listD0.get(1));
        ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString((String) listD0.get(0));
        if (componentNameUnflattenFromString == null || (strFlattenToShortString = componentNameUnflattenFromString.flattenToShortString()) == null) {
            strFlattenToShortString = "";
        }
        arrayList.add(new ui.i(0, 0, i6, strFlattenToShortString, iI0, (String) null, 0, 0, (String) null, 963));
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v0, types: [com.honeyspace.common.log.LogTag, di.j] */
    /* JADX WARN: Type inference failed for: r11v1, types: [com.honeyspace.common.log.LogTag] */
    /* JADX WARN: Type inference failed for: r11v2, types: [com.honeyspace.common.log.LogTag] */
    /* JADX WARN: Type inference failed for: r11v5, types: [int] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:14:0x0080 -> B:15:0x0082). Please report as a decompilation issue!!! */
    public final void b(int i6, String str, ArrayList arrayList) {
        String strC;
        LogTagBuildersKt.info((LogTag) this, "addPairItem pos:" + i6 + " info:" + str);
        try {
            List listD0 = dn.n.D0(str, new String[]{";"});
            if (listD0.size() >= 6) {
                strC = c(str);
            } else if (listD0.size() == 4) {
                strC = dn.n.y0("2;3;0.0;0.0;" + listD0.get(2) + ";" + listD0.get(3), ":0&", PairAppsItem.DELIMITER_USER_ID);
            } else {
                strC = "";
            }
        } catch (ArrayIndexOutOfBoundsException e3) {
            LogTagBuildersKt.errorInfo((LogTag) this, "migration error " + e3);
        } catch (NumberFormatException e10) {
            LogTagBuildersKt.errorInfo((LogTag) this, "migration error " + e10);
        }
        String str2 = strC;
        this = str2.length();
        if (this == 0) {
            return;
        }
        arrayList.add(new ui.i(0, 4, i6, (String) null, 0, (String) null, 0, 0, str2, 499));
    }

    public final String c(String str) {
        ArrayList arrayListX0 = nm.m.X0(dn.n.D0(dn.n.y0(str, ":0&", PairAppsItem.DELIMITER_USER_ID), new String[]{";"}));
        PairAppsItem.PairInfo pairInfo = PairAppsItem.PairInfo.COUNT;
        boolean zD = gi.k.d(arrayListX0.get(pairInfo.getType()), "3");
        boolean z2 = this.f8919l;
        if (zD) {
            if (!z2) {
                return "";
            }
            PairAppsItem.PairInfo pairInfo2 = PairAppsItem.PairInfo.COMPONENT1;
            String str2 = (String) arrayListX0.get(pairInfo2.getType());
            int type = pairInfo2.getType();
            PairAppsItem.PairInfo pairInfo3 = PairAppsItem.PairInfo.COMPONENT2;
            arrayListX0.set(type, arrayListX0.get(pairInfo3.getType()));
            arrayListX0.set(pairInfo3.getType(), str2);
        } else if (!gi.k.d(arrayListX0.get(pairInfo.getType()), "13")) {
            PairAppsItem.PairInfo pairInfo4 = PairAppsItem.PairInfo.ORIENTATION;
            String str3 = (String) arrayListX0.get(pairInfo4.getType());
            if (gi.k.d(str3, "1")) {
                arrayListX0.set(pairInfo4.getType(), "3");
            } else if (gi.k.d(str3, "0")) {
                arrayListX0.set(pairInfo4.getType(), "2");
            }
        } else {
            if (!z2) {
                return "";
            }
            arrayListX0.set(pairInfo.getType(), "3");
        }
        return nm.m.M0(arrayListX0, ";", null, null, null, 62);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8918k;
    }
}
