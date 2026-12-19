package ie;

import android.content.Context;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskChangerLayout.RecentStylerEntryPoint;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class a1 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14314e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Context f14315h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a1(Context context, int i6) {
        super(0);
        this.f14314e = i6;
        this.f14315h = context;
    }

    public final MinusOnePageUtils a() {
        int i6 = this.f14314e;
        Context context = this.f14315h;
        switch (i6) {
            case 11:
                break;
            default:
                break;
        }
        return (MinusOnePageUtils) ((gl.t) ((of.p) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), of.p.class))).N0.get();
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final RecentStyler mo181invoke() {
        int i6 = this.f14314e;
        Context context = this.f14315h;
        switch (i6) {
            case 0:
                break;
            case 1:
            default:
                break;
            case 2:
                break;
        }
        return ((RecentStylerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), RecentStylerEntryPoint.class)).getRecentStyler();
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowBounds mo181invoke() {
        int i6 = this.f14314e;
        Context context = this.f14315h;
        switch (i6) {
            case 1:
                break;
            case 16:
                break;
            default:
                break;
        }
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(context);
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final CommonSettingsDataSource mo181invoke() {
        int i6 = this.f14314e;
        Context context = this.f14315h;
        switch (i6) {
            case 5:
                break;
            case 8:
                break;
            case 10:
                break;
            default:
                break;
        }
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getCommonSettingsDataSource();
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SALogging mo181invoke() {
        int i6 = this.f14314e;
        Context context = this.f14315h;
        switch (i6) {
            case 4:
                break;
            case 5:
            default:
                break;
            case 6:
                break;
        }
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getSALoggingHelper();
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        switch (this.f14314e) {
            case 0:
                return mo181invoke();
            case 1:
                return mo181invoke();
            case 2:
                return mo181invoke();
            case 3:
                return mo181invoke();
            case 4:
                return mo181invoke();
            case 5:
                return mo181invoke();
            case 6:
                return mo181invoke();
            case 7:
                return mo181invoke();
            case 8:
                return mo181invoke();
            case 9:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.f14315h), SingletonEntryPoint.class)).getHoneySpaceUtility();
            case 10:
                return mo181invoke();
            case 11:
                return a();
            case 12:
                return mo181invoke();
            case 13:
                return a();
            case 14:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.f14315h), SingletonEntryPoint.class)).getAccessibilityUtils();
            case 15:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.f14315h), SingletonEntryPoint.class)).getBackgroundUtils();
            case 16:
                return mo181invoke();
            case 17:
                return mo181invoke();
            case 18:
                Context applicationContext = this.f14315h.getApplicationContext();
                gi.k.l(applicationContext, "context.applicationContext");
                return new bg.b(new zf.b(applicationContext));
            case 19:
                Context applicationContext2 = this.f14315h.getApplicationContext();
                gi.k.l(applicationContext2, "context.applicationContext");
                if (cg.b.f4602c == null) {
                    synchronized (kotlin.jvm.internal.a0.a(cg.b.class)) {
                        cg.b.f4602c = new cg.b(new zf.b(applicationContext2));
                    }
                }
                return cg.b.f4602c;
            case 20:
                Context context = this.f14315h;
                Context applicationContext3 = context.getApplicationContext();
                gi.k.l(applicationContext3, "context.applicationContext");
                zf.b bVar = new zf.b(applicationContext3);
                Context applicationContext4 = context.getApplicationContext();
                gi.k.l(applicationContext4, "context.applicationContext");
                return new qh.a(bVar, new zf.c(applicationContext4));
            case 21:
                Context context2 = this.f14315h;
                Context applicationContext5 = context2.getApplicationContext();
                gi.k.l(applicationContext5, "context.applicationContext");
                Context applicationContext6 = context2.getApplicationContext();
                gi.k.l(applicationContext6, "context.applicationContext");
                zf.b bVar2 = new zf.b(applicationContext6);
                Context applicationContext7 = context2.getApplicationContext();
                gi.k.l(applicationContext7, "context.applicationContext");
                return new qh.a(applicationContext5, bVar2, new zf.c(applicationContext7));
            case 22:
                Context applicationContext8 = this.f14315h.getApplicationContext();
                gi.k.l(applicationContext8, "context.applicationContext");
                return new t5.e(applicationContext8, 3);
            case 23:
                Context context3 = this.f14315h;
                Context applicationContext9 = context3.getApplicationContext();
                gi.k.l(applicationContext9, "context.applicationContext");
                zf.b bVar3 = new zf.b(applicationContext9);
                Context applicationContext10 = context3.getApplicationContext();
                gi.k.l(applicationContext10, "context.applicationContext");
                return new qh.a(bVar3, new zf.c(applicationContext10));
            default:
                Context context4 = this.f14315h;
                Context applicationContext11 = context4.getApplicationContext();
                gi.k.l(applicationContext11, "context.applicationContext");
                zf.b bVar4 = new zf.b(applicationContext11);
                Context applicationContext12 = context4.getApplicationContext();
                gi.k.l(applicationContext12, "context.applicationContext");
                return new gg.b(bVar4, new zf.c(applicationContext12));
        }
    }
}
