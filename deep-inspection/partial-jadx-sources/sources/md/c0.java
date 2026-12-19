package md;

import android.app.usage.UsageStatsManager;
import android.content.Context;
import com.honeyspace.common.log.LogTag;
import java.util.HashSet;

/* JADX INFO: loaded from: classes2.dex */
public final class c0 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f17750e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f17751h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final UsageStatsManager f17752i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HashSet f17753j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f17754k;

    public c0(Context context) {
        gi.k.m(context, "context");
        this.f17750e = context;
        this.f17751h = "UsageStatsManagerHelper";
        Object systemService = context.getSystemService("usagestats");
        gi.k.k(systemService, "null cannot be cast to non-null type android.app.usage.UsageStatsManager");
        this.f17752i = (UsageStatsManager) systemService;
        this.f17753j = new HashSet();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17751h;
    }
}
