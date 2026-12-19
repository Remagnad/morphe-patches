package wb;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.ui.honeypots.homescreen.pageedit.HomeSettingButton;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HomeSettingButton f24996e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(HomeSettingButton homeSettingButton) {
        super(0);
        this.f24996e = homeSettingButton;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        return (b) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(this.f24996e.getComponentManager(), 0, 1, null), b.class);
    }
}
