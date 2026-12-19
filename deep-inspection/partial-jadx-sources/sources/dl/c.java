package dl;

import android.content.ComponentName;
import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import cl.d;
import com.samsung.android.cocktailbar.Cocktail;
import i4.e;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends BaseAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f9092e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ArrayList f9093h = new ArrayList();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f9094i = 0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ArrayList f9095j = new ArrayList();

    public c(Context context) {
        this.f9092e = context;
    }

    public final int a(int i6) {
        if (i6 >= getCount()) {
            return 0;
        }
        return i6 < 0 ? getCount() - 1 : i6;
    }

    public final d b() {
        return g(this.f9094i);
    }

    public final ArrayList c() {
        return this.f9093h;
    }

    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public final d getItem(int i6) {
        if (i(i6)) {
            return null;
        }
        return (d) this.f9093h.get(i6);
    }

    public final int e() {
        return this.f9092e.getSharedPreferences("cocktailbar_shared_prefs", 0).getInt("last_cocktail_id", 0);
    }

    public final int f(d dVar) {
        if (dVar == null) {
            return -1;
        }
        for (int i6 = 0; i6 < getCount(); i6++) {
            if (dVar.equals(getItem(i6))) {
                return i6;
            }
        }
        return -1;
    }

    public final d g(int i6) {
        if (i(i6)) {
            return null;
        }
        return (d) this.f9093h.get(i6);
    }

    @Override // android.widget.Adapter
    public final int getCount() {
        return this.f9093h.size();
    }

    @Override // android.widget.Adapter
    public final long getItemId(int i6) {
        if (i(i6)) {
            return -1L;
        }
        return ((d) this.f9093h.get(i6)).getCocktail().getCocktailId();
    }

    @Override // android.widget.Adapter
    public final /* bridge */ /* synthetic */ View getView(int i6, View view, ViewGroup viewGroup) {
        return g(i6);
    }

    public final boolean h(d dVar) {
        d dVarB;
        Cocktail cocktail;
        Cocktail cocktail2;
        return (dVar == null || (dVarB = b()) == null || (cocktail = dVar.getCocktail()) == null || (cocktail2 = dVarB.getCocktail()) == null || cocktail2.getCocktailId() != cocktail.getCocktailId()) ? false : true;
    }

    public final boolean i(int i6) {
        return this.f9093h.isEmpty() || i6 >= getCount() || i6 < 0;
    }

    public final void j() {
        Iterator it = this.f9095j.iterator();
        while (it.hasNext()) {
            ((b) it.next()).onStartPanelRevolving();
        }
    }

    public final void k(int i6) {
        int iA = a(i6);
        this.f9094i = iA;
        if (!i(iA)) {
            d dVar = (d) this.f9093h.get(iA);
            if (!dVar.getComposable()) {
                dVar.setComposable(true);
                dVar.d();
            }
        }
        int i10 = this.f9094i;
        d dVarB = b();
        Iterator it = this.f9095j.iterator();
        while (it.hasNext()) {
            ((b) it.next()).onViewChanged(i10, dVarB);
        }
    }

    public final void l(ArrayList arrayList) {
        d dVarB = b();
        this.f9093h = arrayList;
        int iIndexOf = arrayList.indexOf(dVarB);
        if (iIndexOf >= 0) {
            k(iIndexOf);
        } else {
            this.f9094i = a(this.f9094i);
        }
        int i6 = this.f9094i;
        if (dVarB != null) {
            Cocktail cocktail = dVarB.getCocktail();
            if (cocktail == null) {
                Log.i("Edge.RevolvablePanelAdapter", "setData currentItem " + dVarB + " at " + i6);
                return;
            }
            ComponentName provider = cocktail.getProvider();
            StringBuilder sb2 = new StringBuilder("setData currentItem ");
            e.u(sb2, cocktail.getCocktailId(), " at ", i6, " - ");
            sb2.append(provider == null ? "" : provider.getPackageName());
            Log.i("Edge.RevolvablePanelAdapter", sb2.toString());
        }
    }

    public final void m(int i6) {
        int cocktailId = 0;
        SharedPreferences.Editor editorEdit = this.f9092e.getSharedPreferences("cocktailbar_shared_prefs", 0).edit();
        if (!this.f9093h.isEmpty() && this.f9093h.size() > i6 && i6 >= 0) {
            cocktailId = ((d) this.f9093h.get(i6)).getCocktail().getCocktailId();
        }
        Log.i("Edge.RevolvablePanelAdapter", "lastCocktailId : " + cocktailId);
        editorEdit.putInt("last_cocktail_id", cocktailId);
        editorEdit.apply();
    }
}
