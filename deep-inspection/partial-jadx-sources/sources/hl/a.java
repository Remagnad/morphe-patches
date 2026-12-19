package hl;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.sec.android.app.launcher.apppicker.AppPickerActivity;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ AppPickerActivity f13930e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(AppPickerActivity appPickerActivity) {
        super(0);
        this.f13930e = appPickerActivity;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.f13930e.generatedComponentManager;
        if (honeyGeneratedComponentManager != null) {
            return (g) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(honeyGeneratedComponentManager, 0, 1, null), g.class);
        }
        gi.k.Z("generatedComponentManager");
        throw null;
    }
}
