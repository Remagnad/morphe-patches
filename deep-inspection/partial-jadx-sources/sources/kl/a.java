package kl;

import com.honeyspace.common.di.HoneyComponent;
import com.honeyspace.common.log.LogTag;
import gi.k;
import javax.inject.Inject;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Provider f16568e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f16569h;

    @Inject
    public a(Provider<HoneyComponent.Builder> provider) {
        k.m(provider, "componentBuilder");
        this.f16568e = provider;
        this.f16569h = "DefaultHoneyFactory";
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16569h;
    }
}
