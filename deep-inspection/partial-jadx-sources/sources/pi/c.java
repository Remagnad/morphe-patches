package pi;

import android.content.ComponentName;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.ModelFeature;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.ItemKt;
import dn.n;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final c f20382e = new c();

    public static String a() {
        if (ModelFeature.Companion.isFoldModel()) {
            boolean z2 = ki.c.f16551a;
            if (ki.b.a()) {
                return "EG_201_S1";
            }
        }
        return "EG_201";
    }

    public static String b(String str) {
        if (str == null) {
            return "";
        }
        List listD0 = n.D0(str, new String[]{";"});
        ArrayList arrayList = new ArrayList();
        for (Object obj : listD0) {
            if (((String) obj).length() > 0) {
                arrayList.add(obj);
            }
        }
        int i6 = Integer.parseInt((String) arrayList.get(PairAppsItem.PairInfo.COUNT.getType()));
        StringBuilder sb2 = new StringBuilder();
        ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString((String) arrayList.get(PairAppsItem.PairInfo.COMPONENT1.getType()));
        sb2.append(componentNameUnflattenFromString != null ? componentNameUnflattenFromString.getPackageName() : null);
        sb2.append(ItemKt.OLD_DELIMITER_USER_ID);
        ComponentName componentNameUnflattenFromString2 = ComponentName.unflattenFromString((String) arrayList.get(PairAppsItem.PairInfo.COMPONENT2.getType()));
        sb2.append(componentNameUnflattenFromString2 != null ? componentNameUnflattenFromString2.getPackageName() : null);
        if (i6 == 3) {
            sb2.append(ItemKt.OLD_DELIMITER_USER_ID);
            ComponentName componentNameUnflattenFromString3 = ComponentName.unflattenFromString((String) arrayList.get(PairAppsItem.PairInfo.COMPONENT3.getType()));
            sb2.append(componentNameUnflattenFromString3 != null ? componentNameUnflattenFromString3.getPackageName() : null);
        }
        String string = sb2.toString();
        gi.k.l(string, "builder.toString()");
        return string;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "AppsEdge.AppsEdgeSAUtils";
    }
}
