package i9;

import com.samsung.context.sdk.samsunganalytics.LogBuilders;
import gi.k;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14203e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ String f14204h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f14205i;

    public /* synthetic */ a(String str, int i6, String str2) {
        this.f14203e = i6;
        this.f14204h = str;
        this.f14205i = str2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f14203e;
        String str = this.f14205i;
        String str2 = this.f14204h;
        switch (i6) {
            case 0:
                k.m(str2, "$screenId");
                k.m(str, "$detail");
                LogBuilders.ScreenViewBuilder screenView = new LogBuilders.ScreenViewBuilder().setScreenView("FD_".concat(str2));
                HashMap map = new HashMap();
                map.put("det", str);
                Map<String, String> mapBuild = screenView.setDimension(map).build();
                k.l(mapBuild, "ScreenViewBuilder()\n    …                 .build()");
                c.f14208e.getClass();
                c.h(mapBuild);
                break;
            default:
                k.m(str2, "$eventId");
                k.m(str, "$detail");
                LogBuilders.EventBuilder eventId = new LogBuilders.EventBuilder().setEventId("FD_".concat(str2));
                HashMap map2 = new HashMap();
                map2.put("det", str);
                Map<String, String> mapBuild2 = eventId.setDimension(map2).build();
                k.l(mapBuild2, "EventBuilder()\n         …                 .build()");
                c.f14208e.getClass();
                c.h(mapBuild2);
                break;
        }
    }
}
