package f9;

import android.app.SearchManager;
import android.app.SearchableInfo;
import android.content.ComponentName;
import android.util.Log;
import com.honeyspace.common.utils.OverlayAppsHelper;

/* JADX INFO: loaded from: classes.dex */
public final class o1 implements b1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p1 f10670a;

    public o1(p1 p1Var) {
        this.f10670a = p1Var;
    }

    public final boolean a(w0 w0Var) {
        gi.k.m(w0Var, "searchable");
        p1 p1Var = this.f10670a;
        Object systemService = p1Var.context.getSystemService(OverlayAppsHelper.DATA_SEARCH);
        gi.k.k(systemService, "null cannot be cast to non-null type android.app.SearchManager");
        SearchableInfo searchableInfo = ((SearchManager) systemService).getSearchableInfo(new ComponentName(w0Var.g(), w0Var.a()));
        if (searchableInfo == null) {
            android.support.v4.media.e.y("isValid: invalid package ", w0Var.g(), p1Var.getTAG());
            return false;
        }
        String suggestAuthority = searchableInfo.getSuggestAuthority();
        gi.k.l(suggestAuthority, "it.suggestAuthority");
        w0Var.j(suggestAuthority);
        w0Var.s(searchableInfo);
        w0Var.o(searchableInfo.getSearchActivity());
        w0Var.l(p1Var.context.getPackageManager().getResourcesForApplication(w0Var.g()).getString(searchableInfo.semGetLabelId()));
        boolean zAccess$isBlockedPackage = p1.access$isBlockedPackage(p1Var, w0Var.g());
        String tag = p1Var.getTAG();
        StringBuilder sbM = i4.e.m("isValid: package ", searchableInfo.getSuggestPackage(), ", authority ", searchableInfo.getSuggestAuthority(), ", blocked ");
        sbM.append(zAccess$isBlockedPackage);
        Log.i(tag, sbM.toString());
        String suggestAuthority2 = searchableInfo.getSuggestAuthority();
        if (suggestAuthority2 == null || suggestAuthority2.length() == 0) {
            return false;
        }
        String suggestPackage = searchableInfo.getSuggestPackage();
        return ((suggestPackage == null || suggestPackage.length() == 0) || zAccess$isBlockedPackage) ? false : true;
    }
}
