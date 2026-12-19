package nb;

import androidx.lifecycle.HasDefaultViewModelProviderFactory;
import androidx.lifecycle.ViewModelProvider;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HasDefaultViewModelProviderFactory f18157e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(HasDefaultViewModelProviderFactory hasDefaultViewModelProviderFactory) {
        super(0);
        this.f18157e = hasDefaultViewModelProviderFactory;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        ViewModelProvider.Factory defaultViewModelProviderFactory = this.f18157e.getDefaultViewModelProviderFactory();
        gi.k.l(defaultViewModelProviderFactory, "defaultViewModelProviderFactory");
        return defaultViewModelProviderFactory;
    }
}
