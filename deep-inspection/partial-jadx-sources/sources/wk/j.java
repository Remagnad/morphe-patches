package wk;

import android.util.Log;
import com.samsung.android.cocktailbar.Cocktail;
import com.samsung.app.honeyspace.edge.ui.panelcontainer.CocktailBarPanelContainer;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class j implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f25101a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public cl.d f25102b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f25103c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f25104d = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25105e = 2;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final HashMap f25106f = new HashMap();

    public final void a(cl.d dVar) {
        if (dVar == null || dVar.getCocktail() == null) {
            return;
        }
        this.f25106f.put(dVar, Integer.valueOf(dVar.getCocktail().getCocktailId()));
        dVar.o(4);
    }

    public final int b() {
        return this.f25103c;
    }

    public final cl.d c() {
        return this.f25102b;
    }

    public final void d(StringBuilder sb2, int i6) {
        Cocktail cocktail = this.f25102b.getCocktail();
        int cocktailId = cocktail == null ? 0 : cocktail.getCocktailId();
        if (cocktailId == 0 || i6 == cocktailId) {
            return;
        }
        this.f25102b.setPanelVisibility(2);
        this.f25102b.setTouchEnabled(false);
        sb2.append(" -hide: ");
        sb2.append(cocktailId);
    }

    public final void e() {
        Iterator it = this.f25104d.iterator();
        while (it.hasNext()) {
            CocktailBarPanelContainer cocktailBarPanelContainer = ((dl.a) it.next()).f9091a;
            if (cocktailBarPanelContainer.f8086e != null) {
                for (int i6 = 0; i6 < cocktailBarPanelContainer.f8086e.f9093h.size(); i6++) {
                    ((cl.d) cocktailBarPanelContainer.f8086e.f9093h.get(i6)).n();
                }
            }
        }
    }

    public final void f(int i6) {
        if (this.f25105e != i6) {
            this.f25105e = i6;
            android.support.v4.media.e.x("setCocktailBarVisibilityState: ", i6, "Edge.CocktailBarPanelVisibilityManager");
            h(this.f25102b);
        }
    }

    public final void g(boolean z2) {
        this.f25101a = z2;
        h(this.f25102b);
    }

    public final void h(cl.d dVar) {
        if (dVar == null) {
            Log.e("Edge.CocktailBarPanelVisibilityManager", "updateActivePanelView: invalid null panel");
            return;
        }
        boolean z2 = this.f25105e == 1;
        boolean z3 = z2 && !this.f25101a;
        StringBuilder sb2 = new StringBuilder("updateActivePanelView: ");
        sb2.append(" vis=");
        sb2.append(z2);
        sb2.append(" onTransit=");
        sb2.append(this.f25101a);
        Cocktail cocktail = dVar.getCocktail();
        int cocktailId = cocktail == null ? 0 : cocktail.getCocktailId();
        if (this.f25102b == null) {
            this.f25102b = dVar;
            this.f25103c = cocktailId;
            sb2.append(" null --> ");
            sb2.append(cocktailId);
            Log.i("Edge.CocktailBarPanelVisibilityManager", sb2.toString());
            return;
        }
        d(sb2, cocktailId);
        if (z3) {
            i(dVar, cocktailId, sb2);
        } else if (this.f25101a) {
            dVar.setPanelVisibility(4);
            dVar.setTouchEnabled(false);
            sb2.append(" -ontransit: ");
            sb2.append(cocktailId);
            a(dVar);
        } else {
            dVar.setPanelVisibility(2);
            dVar.setTouchEnabled(false);
            sb2.append(" -hide: ");
            sb2.append(cocktailId);
        }
        this.f25102b = dVar;
        this.f25103c = cocktailId;
        sb2.append(" current Active: ");
        sb2.append(cocktailId);
        Log.i("Edge.CocktailBarPanelVisibilityManager", sb2.toString());
    }

    public final void i(cl.d dVar, int i6, StringBuilder sb2) {
        dVar.setPanelVisibility(1);
        dVar.setTouchEnabled(true);
        sb2.append(" +show: ");
        sb2.append(i6);
        HashMap map = this.f25106f;
        map.remove(dVar);
        if (map.isEmpty()) {
            return;
        }
        for (cl.d dVar2 : map.keySet()) {
            dVar2.o(2);
            int cocktailId = 0;
            dVar2.setTouchEnabled(false);
            if (dVar2.getCocktail() != null) {
                cocktailId = dVar2.getCocktail().getCocktailId();
            }
            sb2.append(" -hide: ");
            sb2.append(cocktailId);
        }
        map.clear();
    }
}
