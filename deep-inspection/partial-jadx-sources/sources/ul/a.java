package ul;

import com.sec.android.app.launcher.taskbar.RemovePairAppsActivity;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24137e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RemovePairAppsActivity f24138h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(RemovePairAppsActivity removePairAppsActivity, int i6) {
        super(0);
        this.f24137e = i6;
        this.f24138h = removePairAppsActivity;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        n nVar = n.f17980a;
        RemovePairAppsActivity removePairAppsActivity = this.f24138h;
        int i6 = this.f24137e;
        switch (i6) {
            case 0:
                switch (i6) {
                    case 0:
                        removePairAppsActivity.finish();
                        break;
                    default:
                        removePairAppsActivity.finish();
                        break;
                }
                break;
            default:
                switch (i6) {
                    case 0:
                        removePairAppsActivity.finish();
                        break;
                    default:
                        removePairAppsActivity.finish();
                        break;
                }
                break;
        }
        return nVar;
    }
}
