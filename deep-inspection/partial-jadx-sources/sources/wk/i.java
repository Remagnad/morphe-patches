package wk;

import android.content.ComponentName;
import android.content.Context;
import android.content.SharedPreferences;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Log;
import android.widget.RemoteViews;
import com.samsung.android.cocktailbar.Cocktail;
import com.samsung.app.honeyspace.edge.controller.blur.CocktailBlurManager;
import hb.a0;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class i implements f {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final boolean f25089l = hi.a.P0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f25090a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Context f25091b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public dl.c f25093d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public e f25095f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public g f25096g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public o f25097h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public q f25098i;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f25092c = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public h f25094e = null;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f25099j = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f25100k = false;

    public i(Context context) {
        this.f25090a = context;
    }

    public static boolean l(cl.d dVar) {
        return dVar.getCocktail().getProviderInfo() == null || (dVar.getCocktail().getProviderInfo().category & 256) == 0;
    }

    public static boolean n(cl.d dVar) {
        if (dVar != null) {
            return (dVar.getCocktail().getCocktailInfo().getDisplayPolicy() & 1) != 0;
        }
        Log.e("Edge.CocktailBarPanelManager", "isSuitableDisplayPolicy panel info is null");
        return false;
    }

    public final void A(cl.d dVar, RemoteViews remoteViews) {
        dVar.w(remoteViews);
        if (!l(dVar)) {
            Log.e("Edge.CocktailBarPanelManager", "updateContainedPanel panel not matched WakeUpPolicy: " + dVar.getCocktail().getCocktailId());
        } else {
            q(dVar);
            h hVar = this.f25094e;
            if (hVar != null) {
                hVar.onAddItem(dVar);
            }
        }
    }

    public final void B(Cocktail cocktail) {
        cl.d dVarD = d(cocktail.getCocktailId());
        if (dVarD == null) {
            Log.i("Edge.CocktailBarPanelManager", "updatePanelItem: makeNewPanel - " + cocktail.getCocktailId());
            p(cocktail);
            int cocktailId = cocktail.getCocktailId();
            int i6 = this.f25099j;
            if (cocktailId == i6) {
                x(i6);
                k9.a.z();
                this.f25099j = 0;
                return;
            }
            return;
        }
        if (dVarD.i()) {
            Log.i("Edge.CocktailBarPanelManager", "updatePanelItem: isDensityChanged - " + cocktail.getCocktailId());
            v(cocktail.getCocktailId());
            p(cocktail);
            return;
        }
        Log.i("Edge.CocktailBarPanelManager", "updatePanelItem: updateContainedPanel - " + cocktail.getCocktailId());
        dVarD.v(cocktail);
        q(dVarD);
    }

    public final void C(ArrayList arrayList) {
        if (uh.a.f24092k == null) {
            uh.a.f24092k = this.f25090a.getSharedPreferences("security_panel_shared_prefs", 0);
        }
        SharedPreferences.Editor editorEdit = uh.a.f24092k.edit();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            yj.b bVar = (yj.b) it.next();
            editorEdit.putBoolean(bVar.f(), bVar.f26160r);
            cl.d dVarD = d(bVar.f26149e);
            if (dVarD != null) {
                dVarD.f4651n = bVar.f26160r;
            }
        }
        editorEdit.apply();
    }

    public final void a() {
        ComponentName provider;
        Context context = this.f25090a;
        String string = Settings.System.getString(context.getContentResolver(), "bind_remoteview_service_failed_list");
        Settings.System.putString(context.getContentResolver(), "bind_remoteview_service_failed_list", null);
        if (string == null || TextUtils.isEmpty(string)) {
            return;
        }
        Log.i("Edge.CocktailBarPanelManager", "checkBindFailedPanel ".concat(string));
        String[] strArrSplit = string.split(";");
        ArrayList arrayList = new ArrayList();
        for (String str : strArrSplit) {
            for (cl.d dVar : this.f25092c) {
                if (dVar.getCocktail() != null && (provider = dVar.getCocktail().getProvider()) != null && TextUtils.equals(provider.getClassName(), str)) {
                    dVar.p();
                    arrayList.add(dVar.getCocktail());
                    break;
                }
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            B((Cocktail) it.next());
        }
    }

    public final void b() {
        hk.j.q();
        StringBuilder sb2 = new StringBuilder();
        for (cl.d dVar : this.f25092c) {
            int cocktailId = dVar.getCocktail() == null ? 0 : dVar.getCocktail().getCocktailId();
            if (dVar.getComposable()) {
                sb2.append(cocktailId);
                sb2.append(", ");
            } else {
                Log.e("Edge.CocktailBarPanelManager", "composeView " + cocktailId);
                dVar.setComposable(true);
                dVar.d();
            }
        }
        Log.i("Edge.CocktailBarPanelManager", "Composable panel " + ((Object) sb2));
    }

    public final int c() {
        cl.d dVarB = this.f25093d.b();
        if (dVarB == null || dVarB.getCocktail() == null) {
            return 0;
        }
        return dVarB.getCocktail().getCocktailId();
    }

    public final cl.d d(int i6) {
        for (cl.d dVar : this.f25092c) {
            if (dVar.getCocktail() != null && dVar.getCocktail().getCocktailId() == i6) {
                return dVar;
            }
        }
        return null;
    }

    public final cl.d e(String str) {
        ComponentName provider;
        for (cl.d dVar : this.f25092c) {
            if (dVar.getCocktail() != null && (provider = dVar.getCocktail().getProvider()) != null && provider.getClassName().equals(str)) {
                return dVar;
            }
        }
        return null;
    }

    public final cl.d f(String str) {
        ComponentName provider;
        for (cl.d dVar : this.f25092c) {
            if (dVar.getCocktail() != null && (provider = dVar.getCocktail().getProvider()) != null && provider.getPackageName().equals(str)) {
                return dVar;
            }
        }
        return null;
    }

    public final dl.c g() {
        return this.f25093d;
    }

    public final cl.d h() {
        dl.c cVar = this.f25093d;
        if (cVar == null) {
            return null;
        }
        return cVar.b();
    }

    public final int i(int i6) {
        ArrayList arrayListD = this.f25096g.d(2);
        int size = arrayListD.size();
        for (int i10 = 0; i10 < size; i10++) {
            if (((yj.b) arrayListD.get(i10)).f26149e == i6) {
                return i10;
            }
        }
        return -1;
    }

    public final ArrayList j() {
        ArrayList arrayList = new ArrayList();
        for (cl.d dVar : this.f25092c) {
            if (n(dVar) && dVar.getPanelOrder() != -2.1474836E9f && l(dVar)) {
                arrayList.add(dVar);
            }
        }
        return arrayList;
    }

    public final boolean k() {
        dl.c cVar = this.f25093d;
        if (cVar == null) {
            return false;
        }
        cl.d dVarB = cVar.b();
        if (dVarB != null) {
            return dVarB.k();
        }
        ArrayList arrayListC = this.f25096g.c(2);
        return (arrayListC.isEmpty() || ((yj.b) arrayListC.get(0)).f26162t) ? false : true;
    }

    public final boolean m(int i6) {
        dl.c cVar = this.f25093d;
        if (cVar == null || cVar.e() != i6) {
            return false;
        }
        Log.i("Edge.CocktailBarPanelManager", "Last cocktail id : " + this.f25093d.e());
        this.f25093d.m(-1);
        return true;
    }

    public final void o() {
        StringBuilder sb2 = new StringBuilder("logPanelOrder: ");
        for (cl.d dVar : this.f25092c) {
            Cocktail cocktail = dVar.getCocktail();
            if (cocktail == null) {
                sb2.append("null,");
            } else {
                sb2.append(cocktail.getCocktailId());
                sb2.append("(");
                sb2.append(dVar.getPanelOrder());
                sb2.append("),");
            }
        }
        Log.i("Edge.CocktailBarPanelManager", sb2.toString());
    }

    public final void p(Cocktail cocktail) {
        cl.d dVarB;
        int iE;
        cl.h hVarY0 = hi.a.y0(this.f25091b, cocktail);
        CocktailBlurManager.getInstance(hVarY0.getContext()).initPartialBlurView(hVarY0);
        if (hk.j.d()) {
            int cocktailId = cocktail.getCocktailId();
            dl.c cVar = this.f25093d;
            boolean z2 = cVar != null && ((iE = cVar.e()) == cocktailId || (iE == 0 && i(cocktailId) == 0));
            Log.i("Edge.CocktailBarPanelManager", "isComposablePanel " + cocktail.getCocktailId() + " " + z2);
            hVarY0.setComposable(z2);
        }
        hVarY0.g();
        if (cocktail.getProvider() != null) {
            hVarY0.z(uh.a.M(this.f25090a, cocktail.getProvider().getPackageName()));
        }
        this.f25092c.add(hVarY0);
        q(hVarY0);
        if (f25089l) {
            o();
        }
        if (!this.f25095f.a()) {
            Log.e("Edge.CocktailBarPanelManager", "Device not provisioned yet: " + cocktail.getCocktailId());
            return;
        }
        if (!l(hVarY0)) {
            Log.e("Edge.CocktailBarPanelManager", "makeNewPanel panel not matched WakeUpPolicy: " + cocktail.getCocktailId());
            return;
        }
        h hVar = this.f25094e;
        if (hVar != null) {
            hVar.onAddItem(hVarY0);
        }
        if (this.f25100k) {
            w(true);
            dl.c cVar2 = this.f25093d;
            if (cVar2 != null && (dVarB = cVar2.b()) != null) {
                CocktailBlurManager.getInstance(dVarB.getContext()).setPartialBlurAlpha(dVarB, 1.0f);
            }
            this.f25100k = false;
            k9.a.s0(0);
        }
    }

    public final void q(cl.d dVar) {
        int cocktailId = dVar.getCocktail().getCocktailId();
        int i6 = i(cocktailId);
        if (i6 == -1) {
            i6 = 100000000;
        }
        Log.i("Edge.CocktailBarPanelManager", "notifyOrderedPanelInfo: " + cocktailId + " order: " + i6);
        dVar.setPanelOrder((float) i6);
        y();
        z();
    }

    public final void r(ArrayList arrayList) {
        Iterator it = this.f25092c.iterator();
        while (it.hasNext()) {
            ((cl.d) it.next()).setPanelOrder(-2.1474836E9f);
        }
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            cl.d dVarD = d(((yj.b) arrayList.get(i6)).f26149e);
            if (dVarD != null) {
                dVarD.setPanelOrder(i6);
            }
        }
        y();
        z();
        h hVar = this.f25094e;
        if (hVar != null) {
            hVar.onDataSetChanged();
        }
    }

    public final void s() {
        o oVar = this.f25097h;
        if (oVar != null) {
            oVar.removeCallbacksAndMessages(null);
            this.f25097h = null;
        }
        q qVar = this.f25098i;
        if (qVar != null) {
            qVar.removeCallbacksAndMessages(null);
            this.f25098i = null;
        }
        ArrayList arrayList = this.f25092c;
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            cl.h hVar = (cl.h) ((cl.d) it.next());
            cl.f fVar = hVar.A;
            if (fVar != null) {
                fVar.e();
            }
            hVar.f4644e = null;
        }
        dl.c cVar = this.f25093d;
        if (cVar != null) {
            cVar.f9093h.clear();
            cVar.f9094i = 0;
            SharedPreferences.Editor editorEdit = cVar.f9092e.getSharedPreferences("cocktailbar_shared_prefs", 0).edit();
            editorEdit.putInt("last_cocktail_id", 0);
            editorEdit.apply();
            this.f25093d = null;
        }
        arrayList.clear();
        this.f25091b = null;
    }

    public final void t(int i6) {
        android.support.v4.media.e.x("removeComposeView composableCocktailId : ", i6, "Edge.CocktailBarPanelManager");
        for (cl.d dVar : this.f25092c) {
            if (dVar.getCocktail() == null || dVar.getCocktail().getCocktailId() == i6) {
                Log.i("Edge.CocktailBarPanelManager", "removeComposeView composable true : " + i6);
                dVar.setComposable(true);
            } else {
                Log.i("Edge.CocktailBarPanelManager", "removeComposeView composable false : " + dVar.getCocktail().getCocktailId());
                dVar.setComposable(false);
                dVar.q();
            }
        }
    }

    public final void u(boolean z2) {
        dl.c cVar = this.f25093d;
        if (cVar == null) {
            return;
        }
        for (cl.d dVar : cVar.f9093h) {
            if (!z2 || !cVar.h(dVar)) {
                CocktailBlurManager.getInstance(cVar.f9092e).setPartialBlurBg(dVar, false);
            }
        }
    }

    public final void v(int i6) {
        cl.d dVarD = d(i6);
        if (dVarD == null) {
            Log.w("Edge.CocktailBarPanelManager", "removePanelItem: no contained panel item with ID " + i6);
            return;
        }
        this.f25092c.remove(dVarD);
        h hVar = this.f25094e;
        if (hVar != null ? hVar.onRemoveItem(dVarD) : false) {
            return;
        }
        z();
        cl.h hVar2 = (cl.h) dVarD;
        cl.f fVar = hVar2.A;
        if (fVar != null) {
            fVar.e();
        }
        hVar2.f4644e = null;
    }

    public final void w(boolean z2) {
        dl.c cVar = this.f25093d;
        if (cVar == null) {
            return;
        }
        cl.d dVarB = cVar.b();
        if (dVarB != null) {
            CocktailBlurManager.getInstance(dVarB.getContext()).setPartialBlurBg(dVarB, z2);
        } else if (z2) {
            this.f25100k = true;
        }
    }

    public final void x(int i6) {
        cl.d dVarD = d(i6);
        if (dVarD == null) {
            Log.e("Edge.CocktailBarPanelManager", "showPanelItem: no contained item with id " + i6);
        } else {
            if (!l(dVarD)) {
                android.support.v4.media.e.x("showPanelItem: not matched wakeup policy ", i6, "Edge.CocktailBarPanelManager");
                return;
            }
            dVarD.u();
            y();
            Log.i("Edge.CocktailBarPanelManager", "showPanelItem: " + i6);
            h hVar = this.f25094e;
            if (hVar != null) {
                hVar.onShowItem(dVarD);
            }
        }
    }

    public final void y() {
        synchronized (this.f25092c) {
            this.f25092c.sort(new a0());
        }
    }

    public final void z() {
        dl.c cVar = this.f25093d;
        if (cVar == null) {
            return;
        }
        cVar.l(j());
    }
}
