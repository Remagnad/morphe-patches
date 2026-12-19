package ai;

import android.database.ContentObserver;
import android.os.Handler;
import com.samsung.app.honeyspace.edge.CocktailBarService;
import f.l;
import hk.j;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends ContentObserver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f447a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ CocktailBarService f448b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c(CocktailBarService cocktailBarService, Handler handler, int i6) {
        super(handler);
        this.f447a = i6;
        this.f448b = cocktailBarService;
    }

    @Override // android.database.ContentObserver
    public final void onChange(boolean z2) {
        int i6 = this.f447a;
        CocktailBarService cocktailBarService = this.f448b;
        switch (i6) {
            case 0:
                super.onChange(z2);
                j.f13894g = zn.a.u(cocktailBarService.getContext()) == 1;
                l lVar = cocktailBarService.f7681m;
                if (lVar != null) {
                    if (lVar.hasMessages(1)) {
                        cocktailBarService.f7681m.removeMessages(1);
                    }
                    l lVar2 = cocktailBarService.f7681m;
                    lVar2.sendMessageDelayed(lVar2.obtainMessage(1), 200L);
                    uh.a.W(cocktailBarService.getContext());
                    break;
                }
                break;
            case 1:
                super.onChange(z2);
                j.f13893f = zn.a.H(cocktailBarService.getContext());
                break;
            case 2:
                super.onChange(z2);
                j.s(cocktailBarService.getContext(), zn.a.L(cocktailBarService.getContext()));
                break;
            default:
                super.onChange(z2);
                j.f13897j = zn.a.M(cocktailBarService.getContext());
                break;
        }
    }
}
