package qj;

import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.util.Log;
import com.samsung.app.honeyspace.edge.cocktailsettings.OpenSourceLicenseList;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class g implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20946e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ OpenSourceLicenseList f20947h;

    public /* synthetic */ g(OpenSourceLicenseList openSourceLicenseList, int i6) {
        this.f20946e = i6;
        this.f20947h = openSourceLicenseList;
    }

    @Override // java.lang.Runnable
    public final void run() {
        ApplicationInfo applicationInfo;
        Bundle bundle;
        String string;
        int i6 = this.f20946e;
        OpenSourceLicenseList openSourceLicenseList = this.f20947h;
        switch (i6) {
            case 0:
                ArrayList arrayList = openSourceLicenseList.f7909e;
                arrayList.clear();
                arrayList.add(new k(openSourceLicenseList.getString(openSourceLicenseList.getApplicationInfo().labelRes), "apache_v2"));
                HashMap map = new HashMap();
                int i10 = 1;
                for (yj.b bVar : tm.a.I(openSourceLicenseList.getBaseContext(), 1)) {
                    if (bVar.f() != null && map.get(bVar.f()) == null) {
                        try {
                            applicationInfo = openSourceLicenseList.getBaseContext().getPackageManager().getApplicationInfo(bVar.f(), 128);
                        } catch (PackageManager.NameNotFoundException e3) {
                            Log.e("Edge.PackageUtils", e3.getMessage(), e3);
                            applicationInfo = null;
                        }
                        if (applicationInfo != null && (bundle = applicationInfo.metaData) != null && (string = bundle.getString("com.samsung.android.cocktail.uses_opensources")) != null) {
                            map.put(bVar.f(), 0);
                            arrayList.add(new k(tm.a.y(openSourceLicenseList.getBaseContext(), bVar.f(), bVar.f()), string));
                        }
                        break;
                    }
                }
                openSourceLicenseList.runOnUiThread(new g(openSourceLicenseList, i10));
                break;
            default:
                openSourceLicenseList.f7912j.setVisibility(8);
                openSourceLicenseList.f7910h.setVisibility(0);
                break;
        }
    }
}
