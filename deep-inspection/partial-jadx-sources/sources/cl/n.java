package cl;

import android.content.res.Configuration;
import android.os.Bundle;
import android.view.View;
import com.samsung.android.cocktailbar.AbsCocktailLoadablePanel;
import com.samsung.android.cocktailbar.SemAbsCocktailLoadablePanel;

/* JADX INFO: loaded from: classes2.dex */
public final class n implements g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f4686e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f4687h;

    public /* synthetic */ n(int i6, Object obj) {
        this.f4686e = i6;
        this.f4687h = obj;
    }

    private Object d() {
        return (AbsCocktailLoadablePanel) this.f4687h;
    }

    private View e() {
        return ((AbsCocktailLoadablePanel) this.f4687h).getView();
    }

    private void f(Configuration configuration) {
        ((AbsCocktailLoadablePanel) this.f4687h).onOrientationChanged(configuration.orientation);
    }

    private void g() {
        ((AbsCocktailLoadablePanel) this.f4687h).onClosePanel();
    }

    private void h() {
        ((AbsCocktailLoadablePanel) this.f4687h).onPanelVisibilityChanged(1);
    }

    private void i() {
        ((AbsCocktailLoadablePanel) this.f4687h).onPanelVisibilityChanged(0);
    }

    private void j(Bundle bundle) {
        ((AbsCocktailLoadablePanel) this.f4687h).setData(bundle);
    }

    @Override // cl.g
    public final void a(Configuration configuration, Bundle bundle) {
        switch (this.f4686e) {
            case 0:
                f(configuration);
                break;
            default:
                ((SemAbsCocktailLoadablePanel) this.f4687h).onConfigurationChanged(configuration, bundle);
                break;
        }
    }

    @Override // cl.g
    public final void b() {
        switch (this.f4686e) {
            case 0:
                h();
                break;
            default:
                ((SemAbsCocktailLoadablePanel) this.f4687h).onPause();
                break;
        }
    }

    @Override // cl.g
    public final void c() {
        switch (this.f4686e) {
            case 0:
                i();
                break;
            default:
                ((SemAbsCocktailLoadablePanel) this.f4687h).onPostResume();
                break;
        }
    }

    @Override // cl.g
    public final Object getObject() {
        switch (this.f4686e) {
            case 0:
                return d();
            default:
                return (SemAbsCocktailLoadablePanel) this.f4687h;
        }
    }

    @Override // cl.g
    public final View getView() {
        switch (this.f4686e) {
            case 0:
                return e();
            default:
                return ((SemAbsCocktailLoadablePanel) this.f4687h).getView();
        }
    }

    @Override // cl.g
    public final void onCreate() {
        switch (this.f4686e) {
            case 0:
                break;
            default:
                ((SemAbsCocktailLoadablePanel) this.f4687h).onCreate();
                break;
        }
    }

    @Override // cl.g
    public final void onDestroy() {
        switch (this.f4686e) {
            case 0:
                g();
                break;
            default:
                ((SemAbsCocktailLoadablePanel) this.f4687h).onDestroy();
                break;
        }
    }

    @Override // cl.g
    public final void onResume() {
        switch (this.f4686e) {
            case 0:
                break;
            default:
                ((SemAbsCocktailLoadablePanel) this.f4687h).onResume();
                break;
        }
    }

    @Override // cl.g
    public final void setData(Bundle bundle) {
        switch (this.f4686e) {
            case 0:
                j(bundle);
                break;
            default:
                ((SemAbsCocktailLoadablePanel) this.f4687h).onReceiveContentInfo(bundle);
                break;
        }
    }
}
