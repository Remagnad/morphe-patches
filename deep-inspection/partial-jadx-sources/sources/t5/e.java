package t5;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.Signature;
import android.util.Log;
import android.view.View;
import androidx.emoji2.text.l;
import cb.n;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import eb.b2;
import java.util.concurrent.LinkedBlockingDeque;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class e implements androidx.emoji2.text.i, fb.e {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static e f22761h;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f22762e;

    public /* synthetic */ e(Context context, int i6) {
        if (i6 == 1) {
            this.f22762e = context.getApplicationContext();
            return;
        }
        if (i6 == 2) {
            this.f22762e = context;
        } else if (i6 != 3) {
            this.f22762e = context.getApplicationContext();
        } else {
            gi.k.m(context, "context");
            this.f22762e = context;
        }
    }

    public static g e(PackageInfo packageInfo, g... gVarArr) {
        Signature[] signatureArr = packageInfo.signatures;
        if (signatureArr == null) {
            return null;
        }
        if (signatureArr.length != 1) {
            Log.w("GoogleSignatureVerifier", "Package has more than one signature.");
            return null;
        }
        h hVar = new h(packageInfo.signatures[0].toByteArray());
        for (int i6 = 0; i6 < gVarArr.length; i6++) {
            if (gVarArr[i6].equals(hVar)) {
                return gVarArr[i6];
            }
        }
        return null;
    }

    public static boolean f(PackageInfo packageInfo) {
        return (packageInfo == null || packageInfo.signatures == null || e(packageInfo, j.f22775a) == null) ? false : true;
    }

    @Override // fb.e
    public void a(View view, n nVar) {
        gi.k.m(view, "view");
        gi.k.m(nVar, "iconItem");
        IconItem iconItemD = nVar.d();
        AppItem appItem = iconItemD instanceof AppItem ? (AppItem) iconItemD : null;
        if (appItem != null) {
            OverlayAppsHelper.INSTANCE.executeAppItem(this.f22762e, view, appItem, 2);
        }
    }

    @Override // androidx.emoji2.text.i
    public void b(uh.a aVar) {
        ThreadPoolExecutor threadPoolExecutor = new ThreadPoolExecutor(0, 1, 15L, TimeUnit.SECONDS, new LinkedBlockingDeque(), new androidx.emoji2.text.a("EmojiCompatInitializer", 0));
        threadPoolExecutor.allowCoreThreadTimeOut(true);
        threadPoolExecutor.execute(new l(this, aVar, 0, threadPoolExecutor));
    }

    @Override // fb.e
    public void c(View view, n nVar, la.f fVar) {
        gi.k.m(view, "view");
        gi.k.m(nVar, "iconItem");
        OverlayAppsHelper overlayAppsHelper = OverlayAppsHelper.INSTANCE;
        IconItem iconItemD = nVar.d();
        gi.k.k(iconItemD, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem");
        overlayAppsHelper.executePairAppsItem(fVar, view, (PairAppsItem) iconItemD);
    }

    @Override // fb.e
    public void d(View view, n nVar, b2 b2Var) {
        gi.k.m(view, "view");
        gi.k.m(nVar, "iconItem");
        OverlayAppsHelper overlayAppsHelper = OverlayAppsHelper.INSTANCE;
        IconItem iconItemD = nVar.d();
        gi.k.k(iconItemD, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.ShortcutItem");
        overlayAppsHelper.executeShortcutItem(b2Var, view, (ShortcutItem) iconItemD, nVar.e());
    }

    public e(Context context) {
        gi.k.m(context, "context");
        this.f22762e = context;
    }
}
