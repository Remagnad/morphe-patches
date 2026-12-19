package yk;

import com.samsung.app.honeyspace.edge.settings.CocktailBarUiControllerProvider;
import hk.j;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f26163e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ CocktailBarUiControllerProvider f26164h;

    public /* synthetic */ a(CocktailBarUiControllerProvider cocktailBarUiControllerProvider, int i6) {
        this.f26163e = i6;
        this.f26164h = cocktailBarUiControllerProvider;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f26163e;
        CocktailBarUiControllerProvider cocktailBarUiControllerProvider = this.f26164h;
        switch (i6) {
            case 0:
                k9.a.z();
                break;
            case 1:
                k9.a.m(cocktailBarUiControllerProvider.f8064e);
                break;
            case 2:
                String str = cocktailBarUiControllerProvider.f8065h;
                zj.a aVar = k9.a.f16197m;
                if (aVar != null) {
                    aVar.hidePanelView(str);
                } else {
                    k9.a.u0("hidePanelView");
                }
                break;
            case 3:
                String str2 = cocktailBarUiControllerProvider.f8065h;
                zj.a aVar2 = k9.a.f16197m;
                if (aVar2 != null) {
                    aVar2.showPanelView(str2);
                } else {
                    k9.a.u0("showPanelView");
                }
                break;
            case 4:
                j.f13889b = true;
                String str3 = cocktailBarUiControllerProvider.f8065h;
                zj.a aVar3 = k9.a.f16197m;
                if (aVar3 != null) {
                    aVar3.setPanelViewVisible(str3);
                } else {
                    k9.a.u0("setPanelViewVisible");
                }
                break;
            case 5:
                String str4 = cocktailBarUiControllerProvider.f8065h;
                zj.a aVar4 = k9.a.f16197m;
                if (aVar4 != null) {
                    aVar4.startResizePanelViewDown(str4);
                } else {
                    k9.a.u0("startResizePanelViewDown");
                }
                break;
            default:
                String str5 = cocktailBarUiControllerProvider.f8065h;
                zj.a aVar5 = k9.a.f16197m;
                if (aVar5 != null) {
                    aVar5.stopResizePanelViewDown(str5);
                } else {
                    k9.a.u0("stopResizePanelViewDown");
                }
                break;
        }
    }
}
