package r9;

import androidx.lifecycle.HasDefaultViewModelProviderFactory;
import androidx.lifecycle.ViewModelProvider;

/* JADX INFO: loaded from: classes.dex */
public final class m extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HasDefaultViewModelProviderFactory f21409e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(HasDefaultViewModelProviderFactory hasDefaultViewModelProviderFactory) {
        super(0);
        this.f21409e = hasDefaultViewModelProviderFactory;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        ViewModelProvider.Factory defaultViewModelProviderFactory = this.f21409e.getDefaultViewModelProviderFactory();
        gi.k.l(defaultViewModelProviderFactory, "defaultViewModelProviderFactory");
        return defaultViewModelProviderFactory;
    }
}
