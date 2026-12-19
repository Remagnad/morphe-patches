package h8;

import android.os.SemSystemProperties;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneyType;
import java.util.ArrayList;
import java.util.HashMap;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class c implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f12813e = "HoneyInfoMapper";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HashMap f12814h = new HashMap();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList f12815i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f12816j;

    @Inject
    public c() {
        ArrayList arrayList = new ArrayList();
        this.f12815i = arrayList;
        this.f12816j = SemSystemProperties.get("persist.debug.homestar.honeyplugin", "");
        arrayList.add(HoneyType.APPLIST.getType());
    }

    public final HoneyInfo a(HoneyInfo honeyInfo) {
        String str;
        gi.k.m(honeyInfo, "honeyInfo");
        String str2 = this.f12816j;
        gi.k.l(str2, "testReferencePackage");
        if ((str2.length() > 0) && !str2.equals("null") && this.f12815i.contains(honeyInfo.getType())) {
            return HoneyInfo.copy$default(honeyInfo, null, this.f12816j, null, 5, null);
        }
        HashMap map = this.f12814h;
        return (!map.containsKey(honeyInfo.getType()) || (str = (String) map.get(honeyInfo.getType())) == null) ? honeyInfo : HoneyInfo.copy$default(honeyInfo, null, str, null, 5, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f12813e;
    }
}
