package t4;

import com.android.launcher3.LauncherFacadeProviderID;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import dagger.hilt.EntryPoints;
import gl.q;
import kotlin.jvm.internal.k;
import u4.w0;

/* JADX INFO: loaded from: classes.dex */
public final class e extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ LauncherFacadeProviderID f22749e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(LauncherFacadeProviderID launcherFacadeProviderID) {
        super(0);
        this.f22749e = launcherFacadeProviderID;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        return ((q) ((w0) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default((HoneyGeneratedComponentManager) this.f22749e.f4814h.getValue(), 0, 1, null), w0.class))).getHoneyDataSource();
    }
}
