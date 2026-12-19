package bi;

import androidx.lifecycle.ViewModelProvider;
import androidx.lifecycle.ViewModelStore;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3834e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ androidx.activity.i f3835h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ j(androidx.activity.i iVar, int i6) {
        super(0);
        this.f3834e = i6;
        this.f3835h = iVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f3834e;
        androidx.activity.i iVar = this.f3835h;
        switch (i6) {
            case 0:
                ViewModelProvider.Factory defaultViewModelProviderFactory = iVar.getDefaultViewModelProviderFactory();
                gi.k.l(defaultViewModelProviderFactory, "defaultViewModelProviderFactory");
                return defaultViewModelProviderFactory;
            default:
                ViewModelStore viewModelStore = iVar.getViewModelStore();
                gi.k.l(viewModelStore, "viewModelStore");
                return viewModelStore;
        }
    }
}
