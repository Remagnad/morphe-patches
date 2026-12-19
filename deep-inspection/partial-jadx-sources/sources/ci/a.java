package ci;

import android.graphics.Insets;
import android.view.View;
import android.view.WindowInsets;
import com.samsung.app.honeyspace.edge.controller.CocktailBarUiController;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements View.OnApplyWindowInsetsListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4607a;

    public /* synthetic */ a(int i6) {
        this.f4607a = i6;
    }

    @Override // android.view.View.OnApplyWindowInsetsListener
    public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
        switch (this.f4607a) {
            case 0:
                k.m(windowInsets, "windowInsets");
                return new WindowInsets.Builder(windowInsets).setStableInsets(Insets.of(windowInsets.getStableInsetLeft(), 0, windowInsets.getStableInsetRight(), windowInsets.getStableInsetBottom())).build();
            default:
                return CocktailBarUiController.lambda$setWindow$0(view, windowInsets);
        }
    }
}
