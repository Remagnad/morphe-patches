package ka;

import androidx.lifecycle.ViewModelStore;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.entity.HoneyUIComponent;

/* JADX INFO: loaded from: classes2.dex */
public final class r1 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16358e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HoneyPot f16359h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ r1(HoneyPot honeyPot, int i6) {
        super(0);
        this.f16358e = i6;
        this.f16359h = honeyPot;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f16358e) {
            case 0:
                break;
            case 1:
                break;
            case 2:
                break;
            case 3:
                break;
            case 4:
                break;
            case 5:
                break;
            case 6:
                break;
            default:
                break;
        }
        return mo181invoke();
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final ViewModelStore mo181invoke() {
        HoneyUIComponent honeyUIComponent;
        ViewModelStore viewModelStore;
        ViewModelStore viewModelStore2;
        ViewModelStore viewModelStore3;
        ViewModelStore viewModelStore4;
        ViewModelStore viewModelStore5;
        int i6 = this.f16358e;
        HoneyPot honeyPot = this.f16359h;
        switch (i6) {
            case 0:
                Object root = honeyPot.getRoot();
                honeyUIComponent = root instanceof HoneyUIComponent ? (HoneyUIComponent) root : null;
                return (honeyUIComponent == null || (viewModelStore = honeyUIComponent.getViewModelStore()) == null) ? honeyPot.getSpaceViewModelStoreOwner().getViewModelStore() : viewModelStore;
            case 1:
                Object root2 = honeyPot.getRoot();
                honeyUIComponent = root2 instanceof HoneyUIComponent ? (HoneyUIComponent) root2 : null;
                return (honeyUIComponent == null || (viewModelStore2 = honeyUIComponent.getViewModelStore()) == null) ? honeyPot.getSpaceViewModelStoreOwner().getViewModelStore() : viewModelStore2;
            case 2:
                return honeyPot.getSpaceViewModelStoreOwner().getViewModelStore();
            case 3:
                Object root3 = honeyPot.getRoot();
                honeyUIComponent = root3 instanceof HoneyUIComponent ? (HoneyUIComponent) root3 : null;
                return (honeyUIComponent == null || (viewModelStore3 = honeyUIComponent.getViewModelStore()) == null) ? honeyPot.getSpaceViewModelStoreOwner().getViewModelStore() : viewModelStore3;
            case 4:
                Object root4 = honeyPot.getRoot();
                honeyUIComponent = root4 instanceof HoneyUIComponent ? (HoneyUIComponent) root4 : null;
                return (honeyUIComponent == null || (viewModelStore4 = honeyUIComponent.getViewModelStore()) == null) ? honeyPot.getSpaceViewModelStoreOwner().getViewModelStore() : viewModelStore4;
            case 5:
                return honeyPot.getSpaceViewModelStoreOwner().getViewModelStore();
            case 6:
                Object root5 = honeyPot.getRoot();
                honeyUIComponent = root5 instanceof HoneyUIComponent ? (HoneyUIComponent) root5 : null;
                return (honeyUIComponent == null || (viewModelStore5 = honeyUIComponent.getViewModelStore()) == null) ? honeyPot.getSpaceViewModelStoreOwner().getViewModelStore() : viewModelStore5;
            default:
                return honeyPot.getSpaceViewModelStoreOwner().getViewModelStore();
        }
    }
}
