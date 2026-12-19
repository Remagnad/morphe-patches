package ma;

import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17631e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17632h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ l(ApplistViewModel applistViewModel, int i6) {
        super(1);
        this.f17631e = i6;
        this.f17632h = applistViewModel;
    }

    public final void a(ha.e eVar) {
        int i6 = this.f17631e;
        ApplistViewModel applistViewModel = this.f17632h;
        switch (i6) {
            case 1:
                gi.k.m(eVar, "it");
                ((fa.q) applistViewModel.f6654h).e(eVar, "package removed");
                break;
            case 2:
                gi.k.m(eVar, "it");
                ((fa.q) applistViewModel.f6654h).e(eVar, "package removed");
                break;
            default:
                gi.k.m(eVar, "it");
                ((fa.q) applistViewModel.f6654h).e(eVar, "remove from app");
                break;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        ApplistViewModel applistViewModel = this.f17632h;
        int i6 = this.f17631e;
        switch (i6) {
            case 0:
                int iIntValue = ((Number) obj).intValue();
                switch (i6) {
                    case 0:
                        ApplistViewModel.h(applistViewModel, iIntValue);
                        break;
                    default:
                        ApplistViewModel.h(applistViewModel, iIntValue);
                        break;
                }
                break;
            case 1:
                a((ha.e) obj);
                break;
            case 2:
                a((ha.e) obj);
                break;
            case 3:
                int iIntValue2 = ((Number) obj).intValue();
                switch (i6) {
                    case 0:
                        ApplistViewModel.h(applistViewModel, iIntValue2);
                        break;
                    default:
                        ApplistViewModel.h(applistViewModel, iIntValue2);
                        break;
                }
                break;
            default:
                a((ha.e) obj);
                break;
        }
        return nVar;
    }
}
