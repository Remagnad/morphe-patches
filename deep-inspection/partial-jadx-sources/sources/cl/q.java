package cl;

import android.content.Context;
import com.samsung.android.cocktailbar.Cocktail;
import com.samsung.android.cocktailbar.SemAbsCocktailLoadablePanel;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends e {
    public q(Context context, Cocktail cocktail, Object obj) {
        super(context, cocktail);
        this.f4666e = new n(1, (SemAbsCocktailLoadablePanel) obj);
        uh.a.G().e(obj, new o().f15879c);
        uh.a.G().g(obj, new p(this).f15879c);
        this.f4666e.onCreate();
    }

    public q(Context context, Cocktail cocktail, g gVar) {
        super(context, cocktail);
        this.f4666e = gVar;
        uh.a.G().e(gVar.getObject(), new o().f15879c);
        uh.a.G().g(gVar.getObject(), new p(this).f15879c);
    }
}
