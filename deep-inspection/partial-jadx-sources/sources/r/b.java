package r;

import android.content.Context;
import android.content.pm.LauncherApps;
import android.content.pm.ShortcutInfo;
import android.view.View;
import c9.i0;
import c9.w0;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import kotlin.jvm.internal.k;
import kotlin.jvm.internal.z;
import mm.n;
import r9.j;
import s9.z0;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class b extends k implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21071e = 3;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f21072h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f21073i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f21074j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Object f21075k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b(i0 i0Var, s9.i0 i0Var2, z zVar, int i6) {
        super(2);
        this.f21073i = i0Var;
        this.f21074j = i0Var2;
        this.f21075k = zVar;
        this.f21072h = i6;
    }

    public final void a(View view, u9.c cVar) {
        z0 z0Var;
        int i6 = this.f21071e;
        int i10 = this.f21072h;
        Object obj = this.f21075k;
        Object obj2 = this.f21074j;
        Object obj3 = this.f21073i;
        switch (i6) {
            case 3:
                gi.k.m(view, "<anonymous parameter 0>");
                gi.k.m(cVar, "cardItem");
                ShortcutInfo shortcutInfo = ((c9.c) ((i0) obj3)).f4182m;
                if (shortcutInfo != null) {
                    s9.i0 i0Var = (s9.i0) obj2;
                    Context context = i0Var.f22180e;
                    s9.e eVar = i0Var.f22182i;
                    Object systemService = context.getSystemService("launcherapps");
                    gi.k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
                    try {
                        ((LauncherApps) systemService).startShortcut(shortcutInfo.getPackage(), shortcutInfo.getId(), s9.i0.a(i0Var, shortcutInfo).getSourceBounds(), null, shortcutInfo.getUserHandle());
                        if ((eVar.f22144s == 4) && (z0Var = eVar.f22145t) != null) {
                            ((j) z0Var).a();
                        }
                    } catch (Exception e3) {
                        LogTagBuildersKt.info(i0Var, "launcherApps Exception: " + e3.getMessage());
                    }
                }
                s9.i0 i0Var2 = (s9.i0) obj2;
                z zVar = (z) obj;
                i0Var2.f22182i.a(((w0) zVar.f16619e).f4269b);
                i9.c cVar2 = i9.c.f14208e;
                String str = ((w0) zVar.f16619e).f4268a;
                cVar2.getClass();
                i9.c.e(SALogging.Constants.Screen.HOME_FOLDER_QUICK_OPTIONS, i10, str);
                s9.i0.b(i0Var2, (w0) zVar.f16619e, i10);
                break;
            default:
                gi.k.m(view, "<anonymous parameter 0>");
                gi.k.m(cVar, "<anonymous parameter 1>");
                ((um.a) ((z) obj3).f16619e).mo181invoke();
                i9.c cVar3 = i9.c.f14208e;
                w0 w0Var = (w0) obj2;
                String str2 = w0Var.f4268a;
                cVar3.getClass();
                i9.c.e(SALogging.Constants.Screen.HOME_FOLDER_QUICK_OPTIONS, i10, str2);
                s9.i0.b((s9.i0) obj, w0Var, i10);
                break;
        }
    }

    @Override // um.e
    public final /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        n nVar = n.f17980a;
        switch (this.f21071e) {
            case 3:
                a((View) obj, (u9.c) obj2);
                break;
            default:
                a((View) obj, (u9.c) obj2);
                break;
        }
        return nVar;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(z zVar, w0 w0Var, int i6, s9.i0 i0Var) {
        super(2);
        this.f21073i = zVar;
        this.f21074j = w0Var;
        this.f21072h = i6;
        this.f21075k = i0Var;
    }
}
