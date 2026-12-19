package p8;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.sec.android.app.launcher.plugins.Plugin;
import dagger.hilt.EntryPoints;
import java.util.HashMap;
import javax.inject.Inject;
import kotlinx.coroutines.CompletableJob;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;

/* JADX INFO: loaded from: classes.dex */
public abstract class y {

    @Inject
    public CoroutineScope applicationScope;

    @Inject
    public CoroutineDispatcher defaultDispatcher;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneyGeneratedComponentManager f19900e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public CoroutineScope f19901h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HashMap f19902i;

    public y(HoneyGeneratedComponentManager honeyGeneratedComponentManager) {
        gi.k.m(honeyGeneratedComponentManager, "generatedComponentManager");
        this.f19900e = honeyGeneratedComponentManager;
        this.f19902i = new HashMap();
    }

    public final CoroutineScope a() {
        CoroutineScope coroutineScope = this.applicationScope;
        if (coroutineScope != null) {
            return coroutineScope;
        }
        gi.k.Z("applicationScope");
        throw null;
    }

    public final HashMap b() {
        return this.f19902i;
    }

    public final PreferenceDataSource c() {
        return ((HoneySpaceComponentEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(this.f19900e, 0, 1, null), HoneySpaceComponentEntryPoint.class)).getPreferenceDataSource();
    }

    public void d(Plugin plugin) {
        gi.k.m(plugin, "plugin");
        if (this.f19901h == null) {
            CompletableJob completableJobSupervisorJob$default = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
            CoroutineDispatcher coroutineDispatcher = this.defaultDispatcher;
            if (coroutineDispatcher != null) {
                this.f19901h = CoroutineScopeKt.CoroutineScope(completableJobSupervisorJob$default.plus(coroutineDispatcher));
            } else {
                gi.k.Z("defaultDispatcher");
                throw null;
            }
        }
    }

    public void e(Plugin plugin) {
        gi.k.m(plugin, "plugin");
        if (this.f19902i.isEmpty()) {
            CoroutineScope coroutineScope = this.f19901h;
            if (coroutineScope != null) {
                CoroutineScopeKt.cancel$default(coroutineScope, null, 1, null);
            }
            this.f19901h = null;
        }
    }
}
