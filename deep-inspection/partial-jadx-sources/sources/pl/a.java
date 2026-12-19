package pl;

import com.honeyspace.common.di.CoroutineModule_ProvideMainDispatcherFactory;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.sdk.BackgroundManager;
import com.samsung.android.app.SemUiSupportService;
import com.sec.android.app.launcher.overlayapps.OverlayAppsService;
import com.sec.android.app.launcher.search.dex.SearchService;
import dagger.hilt.android.internal.managers.ServiceComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;
import dagger.hilt.internal.UnsafeCasts;
import gl.r;
import gl.t;
import h8.y2;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends SemUiSupportService implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20406e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public volatile ServiceComponentManager f20407h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f20408i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f20409j;

    public a(int i6) {
        this.f20406e = i6;
        if (i6 != 1) {
            this.f20408i = new Object();
            this.f20409j = false;
        } else {
            this.f20408i = new Object();
            this.f20409j = false;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final ServiceComponentManager a() {
        ServiceComponentManager serviceComponentManager;
        ServiceComponentManager serviceComponentManager2;
        switch (this.f20406e) {
            case 0:
                if (this.f20407h == null) {
                    synchronized (this.f20408i) {
                        if (this.f20407h == null) {
                            switch (this.f20406e) {
                                case 0:
                                    serviceComponentManager2 = new ServiceComponentManager(this);
                                    break;
                                default:
                                    serviceComponentManager2 = new ServiceComponentManager(this);
                                    break;
                            }
                            this.f20407h = serviceComponentManager2;
                        }
                        break;
                    }
                }
                return this.f20407h;
            default:
                if (this.f20407h == null) {
                    synchronized (this.f20408i) {
                        if (this.f20407h == null) {
                            switch (this.f20406e) {
                                case 0:
                                    serviceComponentManager = new ServiceComponentManager(this);
                                    break;
                                default:
                                    serviceComponentManager = new ServiceComponentManager(this);
                                    break;
                            }
                            this.f20407h = serviceComponentManager;
                        }
                        break;
                    }
                }
                return this.f20407h;
        }
    }

    public final void b() {
        switch (this.f20406e) {
            case 0:
                if (!this.f20409j) {
                    this.f20409j = true;
                    g gVar = (g) generatedComponent();
                    OverlayAppsService overlayAppsService = (OverlayAppsService) UnsafeCasts.unsafeCast(this);
                    t tVar = ((r) gVar).f12449a;
                    overlayAppsService.generatedComponentManager = (HoneyGeneratedComponentManager) tVar.f12537v.get();
                    overlayAppsService.honeySpaceManagerContainer = (y2) tVar.P.get();
                    overlayAppsService.dispatcher = CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c);
                }
                break;
            default:
                if (!this.f20409j) {
                    this.f20409j = true;
                    tl.e eVar = (tl.e) generatedComponent();
                    SearchService searchService = (SearchService) UnsafeCasts.unsafeCast(this);
                    t tVar2 = ((r) eVar).f12449a;
                    searchService.honeySpaceManagerContainer = (y2) tVar2.P.get();
                    searchService.backgroundManager = (BackgroundManager) tVar2.h1.get();
                    searchService.searchHoneyPotManager = (e9.d) tVar2.f12517p2.get();
                    searchService.dispatcher = CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar2.f12461c);
                }
                break;
        }
    }

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final /* bridge */ /* synthetic */ GeneratedComponentManager componentManager() {
        switch (this.f20406e) {
            case 0:
                break;
            default:
                break;
        }
        return a();
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        switch (this.f20406e) {
            case 0:
                break;
            default:
                break;
        }
        return a().generatedComponent();
    }

    public void onCreate() {
        switch (this.f20406e) {
            case 0:
                b();
                super.onCreate();
                break;
            default:
                b();
                super.onCreate();
                break;
        }
    }
}
