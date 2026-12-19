package y3;

import android.content.Context;
import androidx.window.extensions.embedding.SplitInfo;
import com.samsung.android.desktopmode.SemDesktopModeManager;
import com.samsung.android.desktopmode.SemDesktopModeState;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f25919a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f25920b;

    public c(Context context) {
        gi.k.m(context, "context");
        this.f25919a = context;
        this.f25920b = (SemDesktopModeManager) context.getSystemService("desktopmode");
    }

    public static t a(SplitInfo splitInfo) {
        gi.k.m(splitInfo, "splitInfo");
        p pVar = new p();
        s sVar = s.f25953c;
        pVar.c(oc.a.k(splitInfo.getSplitRatio()));
        pVar.b(q.f25946b);
        return pVar.a();
    }

    public static v f(SplitInfo splitInfo) {
        gi.k.m(splitInfo, "splitInfo");
        List activities = splitInfo.getPrimaryActivityStack().getActivities();
        gi.k.l(activities, "splitInfo.primaryActivityStack.activities");
        b bVar = new b(activities, splitInfo.getPrimaryActivityStack().isEmpty());
        List activities2 = splitInfo.getSecondaryActivityStack().getActivities();
        gi.k.l(activities2, "splitInfo.secondaryActivityStack.activities");
        return new v(bVar, new b(activities2, splitInfo.getSecondaryActivityStack().isEmpty()), a(splitInfo));
    }

    public final boolean b() {
        try {
            SemDesktopModeManager semDesktopModeManager = (SemDesktopModeManager) this.f25920b;
            SemDesktopModeState desktopModeState = semDesktopModeManager != null ? semDesktopModeManager.getDesktopModeState() : null;
            return desktopModeState != null && desktopModeState.getDisplayType() == 102;
        } catch (Exception unused) {
            return false;
        }
    }

    public final boolean c() {
        return ((Context) this.f25919a).getResources().getConfiguration().semDesktopModeEnabled == 1;
    }

    public final boolean d() {
        if (hi.a.P() >= 90500) {
            try {
                SemDesktopModeManager semDesktopModeManager = (SemDesktopModeManager) this.f25920b;
                SemDesktopModeState desktopModeState = semDesktopModeManager != null ? semDesktopModeManager.getDesktopModeState() : null;
                if (desktopModeState != null && desktopModeState.getDisplayType() == 101) {
                    return true;
                }
            } catch (Exception unused) {
            }
        }
        return false;
    }

    public final void e(tl.b bVar) {
        gi.k.m(bVar, "listener");
        SemDesktopModeManager semDesktopModeManager = (SemDesktopModeManager) this.f25920b;
        if (semDesktopModeManager != null) {
            semDesktopModeManager.registerListener(bVar);
        }
    }

    public final void g(tl.b bVar) {
        gi.k.m(bVar, "listener");
        SemDesktopModeManager semDesktopModeManager = (SemDesktopModeManager) this.f25920b;
        if (semDesktopModeManager != null) {
            semDesktopModeManager.unregisterListener(bVar);
        }
    }

    public c(e eVar, j4.c cVar) {
        this.f25920b = eVar;
        this.f25919a = cVar;
    }
}
