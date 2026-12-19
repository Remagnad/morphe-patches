package ma;

import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17635e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17636h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ m(ApplistViewModel applistViewModel, int i6) {
        super(2);
        this.f17635e = i6;
        this.f17636h = applistViewModel;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        mm.n nVar = mm.n.f17980a;
        ApplistViewModel applistViewModel = this.f17636h;
        int i6 = this.f17635e;
        switch (i6) {
            case 0:
                int iIntValue = ((Number) obj).intValue();
                IconItem iconItem = (IconItem) obj2;
                switch (i6) {
                    case 0:
                        applistViewModel.q0(iIntValue, iconItem);
                        break;
                    default:
                        applistViewModel.q0(iIntValue, iconItem);
                        break;
                }
                break;
            default:
                int iIntValue2 = ((Number) obj).intValue();
                IconItem iconItem2 = (IconItem) obj2;
                switch (i6) {
                    case 0:
                        applistViewModel.q0(iIntValue2, iconItem2);
                        break;
                    default:
                        applistViewModel.q0(iIntValue2, iconItem2);
                        break;
                }
                break;
        }
        return nVar;
    }
}
