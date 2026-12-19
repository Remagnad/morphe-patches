package ba;

import aa.p;
import android.content.Context;
import android.content.DialogInterface;
import com.samsung.app.honeyspace.edge.CocktailBarPermissionActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class k implements DialogInterface.OnCancelListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3674e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f3675h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f3676i;

    public /* synthetic */ k(int i6, Object obj, Object obj2) {
        this.f3674e = i6;
        this.f3675h = obj;
        this.f3676i = obj2;
    }

    @Override // android.content.DialogInterface.OnCancelListener
    public final void onCancel(DialogInterface dialogInterface) {
        int i6 = this.f3674e;
        Object obj = this.f3675h;
        switch (i6) {
            case 0:
                um.a aVar = (um.a) obj;
                Context context = (Context) this.f3676i;
                gi.k.m(aVar, "$onCanceledCallback");
                gi.k.m(context, "$context");
                aVar.mo181invoke();
                context.getSharedPreferences("pref_search_locations", 0).edit().putBoolean("WEB_SEARCH", false).apply();
                p.f296e = null;
                break;
            default:
                w6.f fVar = (w6.f) obj;
                int i10 = CocktailBarPermissionActivity.f7670j;
                if (fVar != null) {
                    ((CocktailBarPermissionActivity) fVar.f24683h).a();
                }
                break;
        }
    }
}
