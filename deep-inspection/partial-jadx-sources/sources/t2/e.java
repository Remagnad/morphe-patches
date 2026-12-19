package t2;

import android.content.Context;
import android.os.Bundle;
import com.samsung.app.honeyspace.edge.settings.CocktailBarUiControllerProvider;
import com.samsung.app.honeyspace.edge.ui.view.SecurityPanelBrReceiver;
import hk.i;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22727e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Context f22728h;

    public /* synthetic */ e(Context context, int i6) {
        this.f22727e = i6;
        this.f22728h = context;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f22727e;
        int i10 = 1;
        Context context = this.f22728h;
        switch (i6) {
            case 0:
                new ThreadPoolExecutor(0, 1, 0L, TimeUnit.MILLISECONDS, new LinkedBlockingQueue()).execute(new e(context, i10));
                break;
            case 1:
                uh.a.r0(context, new c(1), uh.a.f24095n);
                break;
            case 2:
                boolean z2 = i.f13886a;
                oc.a aVarR = oc.a.r();
                String str = "changeHandlerDefault handleSize : " + k9.c.I(context);
                aVarR.getClass();
                oc.a.D(context, "Edge.CocktailSettingHelper", str);
                break;
            default:
                int i11 = SecurityPanelBrReceiver.f8098a;
                context.getContentResolver().call(CocktailBarUiControllerProvider.f8063i, "openCocktailPanel", (String) null, (Bundle) null);
                break;
        }
    }
}
