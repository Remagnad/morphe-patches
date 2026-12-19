package gl;

import android.content.Context;
import androidx.lifecycle.Lifecycle;
import com.honeyspace.common.di.HoneyComponent;
import com.honeyspace.common.di.HoneyCoroutineModule;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyInfo;
import dagger.internal.Preconditions;

/* JADX INFO: loaded from: classes2.dex */
public final class m implements HoneyComponent.Builder {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final t f12298a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final q f12299b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Context f12300c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Lifecycle f12301d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HoneyInfo f12302e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public HoneyData f12303f;

    public m(t tVar, q qVar) {
        this.f12298a = tVar;
        this.f12299b = qVar;
    }

    @Override // com.honeyspace.common.di.HoneyComponent.Builder
    public final HoneyComponent build() {
        Preconditions.checkBuilderRequirement(this.f12300c, Context.class);
        Preconditions.checkBuilderRequirement(this.f12302e, HoneyInfo.class);
        Preconditions.checkBuilderRequirement(this.f12303f, HoneyData.class);
        return new o(this.f12298a, this.f12299b, new HoneyCoroutineModule(), this.f12300c, this.f12301d, this.f12302e, this.f12303f);
    }

    @Override // com.honeyspace.common.di.HoneyComponent.Builder
    public final HoneyComponent.Builder setContext(Context context) {
        this.f12300c = (Context) Preconditions.checkNotNull(context);
        return this;
    }

    @Override // com.honeyspace.common.di.HoneyComponent.Builder
    public final HoneyComponent.Builder setHoneyData(HoneyData honeyData) {
        this.f12303f = (HoneyData) Preconditions.checkNotNull(honeyData);
        return this;
    }

    @Override // com.honeyspace.common.di.HoneyComponent.Builder
    public final HoneyComponent.Builder setHoneyInfo(HoneyInfo honeyInfo) {
        this.f12302e = (HoneyInfo) Preconditions.checkNotNull(honeyInfo);
        return this;
    }

    @Override // com.honeyspace.common.di.HoneyComponent.Builder
    public final HoneyComponent.Builder setLifeCycle(Lifecycle lifecycle) {
        this.f12301d = lifecycle;
        return this;
    }
}
