package cl;

import android.content.Context;
import com.samsung.android.cocktailbar.AbsCocktailLoadablePanel;
import com.samsung.android.cocktailbar.Cocktail;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends e {
    public c(Context context, Cocktail cocktail, Object obj) {
        super(context, cocktail);
        this.f4666e = new n(0, (AbsCocktailLoadablePanel) obj);
        uh.a.p().f(new Class[]{AbsCocktailLoadablePanel.CocktailLoadablePanelListener.class}, obj, new b());
        uh.a.p().h(new Class[]{AbsCocktailLoadablePanel.OnCocktailClickHandler.class}, obj, new a());
    }
}
