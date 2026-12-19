package gi;

import com.honeyspace.sdk.source.entity.PairAppsItem;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public abstract class q {
    public static String a(List list) {
        return list.get(PairAppsItem.PairInfo.ORIENTATION.getType()) + list.get(PairAppsItem.PairInfo.COMPONENT1.getType()) + list.get(PairAppsItem.PairInfo.COMPONENT2.getType()) + (k.d(list.get(PairAppsItem.PairInfo.COUNT.getType()), "3") ? (String) list.get(PairAppsItem.PairInfo.COMPONENT3.getType()) : "");
    }
}
