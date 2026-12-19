package gl;

import com.honeyspace.gesture.utils.Vibrator;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import dagger.hilt.android.components.ServiceComponent;
import dagger.hilt.android.internal.modules.ApplicationContextModule_ProvideContextFactory;
import dagger.hilt.internal.GeneratedComponent;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class r implements w4.c, bi.a, ll.v, pl.g, tl.e, ServiceComponent, GeneratedComponent {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final t f12449a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public j f12450b;

    public r(t tVar) {
        this.f12449a = tVar;
        this.f12450b = new j(tVar, this, 0, 2);
    }

    public final Vibrator a() {
        t tVar = this.f12449a;
        return new Vibrator(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get(), (GlobalSettingsDataSource) tVar.f12522r.get());
    }
}
