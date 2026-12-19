package xd;

import android.content.Context;
import android.view.Display;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import javax.inject.Inject;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f25536a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SystemUiProxy f25537b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f25538c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f25539d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f25540e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f25541f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f25542g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f25543h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Job f25544i;

    @Inject
    public m(Context context, SystemUiProxy systemUiProxy) {
        gi.k.m(context, "context");
        gi.k.m(systemUiProxy, "systemUiProxy");
        this.f25536a = context;
        this.f25537b = systemUiProxy;
        this.f25538c = 200L;
        this.f25539d = 300L;
        this.f25540e = 5;
    }

    public final void a(int i6) {
        SystemUiProxy systemUiProxy = this.f25537b;
        if (i6 == 8) {
            systemUiProxy.onImeSwitcherPressed();
            return;
        }
        if (i6 == 16) {
            Display display = this.f25536a.getDisplay();
            systemUiProxy.notifyAccessibilityButtonClicked(display != null ? display.getDisplayId() : 0);
        } else {
            if (i6 != 4096) {
                return;
            }
            systemUiProxy.notifyTaskbarSPluginButtonClicked();
        }
    }

    public final void b() {
        this.f25537b.notifyTaskbarNavigationBarInitialized();
    }
}
