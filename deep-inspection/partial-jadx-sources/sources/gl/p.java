package gl;

import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceCoroutineModule;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.sdk.source.PreferenceDataSource;
import dagger.internal.Preconditions;

/* JADX INFO: loaded from: classes2.dex */
public final class p implements HoneySpaceComponent.Builder {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final t f12334a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public HoneySpaceInfo f12335b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public PreferenceDataSource f12336c;

    public p(t tVar) {
        this.f12334a = tVar;
    }

    @Override // com.honeyspace.common.di.HoneySpaceComponent.Builder
    public final HoneySpaceComponent build() {
        Preconditions.checkBuilderRequirement(this.f12335b, HoneySpaceInfo.class);
        Preconditions.checkBuilderRequirement(this.f12336c, PreferenceDataSource.class);
        return new q(this.f12334a, new HoneySpaceCoroutineModule(), new qh.a(), new oc.a(), this.f12335b, this.f12336c);
    }

    @Override // com.honeyspace.common.di.HoneySpaceComponent.Builder
    public final HoneySpaceComponent.Builder setSpaceInfo(HoneySpaceInfo honeySpaceInfo) {
        this.f12335b = (HoneySpaceInfo) Preconditions.checkNotNull(honeySpaceInfo);
        return this;
    }

    @Override // com.honeyspace.common.di.HoneySpaceComponent.Builder
    public final HoneySpaceComponent.Builder setSpacePreferences(PreferenceDataSource preferenceDataSource) {
        this.f12336c = (PreferenceDataSource) Preconditions.checkNotNull(preferenceDataSource);
        return this;
    }
}
