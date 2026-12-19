package gl;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import com.sec.android.app.launcher.Launcher;

/* JADX INFO: loaded from: classes2.dex */
public final class e0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Launcher f12280e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(Launcher launcher) {
        super(0);
        this.f12280e = launcher;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        LogTagBuildersKt.info(this.f12280e, "clear LiveIconSupplier cache");
        LiveIconSupplier.Companion.clearIconMap();
        return mm.n.f17980a;
    }
}
