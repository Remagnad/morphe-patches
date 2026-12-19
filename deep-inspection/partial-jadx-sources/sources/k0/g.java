package k0;

import android.R;
import android.content.res.Configuration;
import android.graphics.drawable.VectorDrawable;
import android.os.Build;
import android.util.Log;
import android.view.ViewTreeObserver;
import android.widget.ImageView;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.preference.Preference;
import androidx.preference.PreferenceFragment;
import androidx.preference.PreferenceFragmentCompat;
import androidx.preference.SwitchPreference;
import androidx.preference.SwitchPreferenceCompat;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k1;
import com.google.android.material.appbar.SeslImmersiveScrollBehavior;
import com.google.android.setupcompat.internal.TemplateLayout;
import s3.m;

/* JADX INFO: loaded from: classes.dex */
public final class g implements ViewTreeObserver.OnPreDrawListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16015e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f16016h;

    public /* synthetic */ g(int i6, Object obj) {
        this.f16015e = i6;
        this.f16016h = obj;
    }

    @Override // android.view.ViewTreeObserver.OnPreDrawListener
    public final boolean onPreDraw() {
        int i6 = this.f16015e;
        int i10 = 2;
        Object obj = this.f16016h;
        boolean z2 = true;
        switch (i6) {
            case 0:
                ((CoordinatorLayout) obj).q(0);
                return true;
            case 1:
                PreferenceFragment preferenceFragment = (PreferenceFragment) obj;
                RecyclerView recyclerView = preferenceFragment.f3009i;
                if (recyclerView != null) {
                    k1 adapter = recyclerView.getAdapter();
                    Configuration configuration = preferenceFragment.getResources().getConfiguration();
                    int i11 = configuration.screenWidthDp;
                    if ((i11 <= 320 && configuration.fontScale >= 1.1f) || (i11 < 411 && configuration.fontScale >= 1.3f)) {
                        i10 = 1;
                    }
                    if (adapter instanceof androidx.preference.b) {
                        androidx.preference.b bVar = (androidx.preference.b) adapter;
                        if (i10 == preferenceFragment.f3018r && (i10 != 1 || (preferenceFragment.f3019s == i11 && bVar.f3087r != 0))) {
                            z2 = false;
                        }
                        if (z2) {
                            preferenceFragment.f3018r = i10;
                            for (int i12 = 0; i12 < bVar.getItemCount(); i12++) {
                                Preference preferenceC = bVar.c(i12);
                                if (preferenceC != null && androidx.preference.b.f(preferenceC) && ((preferenceC instanceof SwitchPreferenceCompat) || (preferenceC instanceof SwitchPreference))) {
                                    adapter.notifyItemChanged(i12);
                                }
                            }
                        }
                    }
                    preferenceFragment.f3019s = configuration.screenWidthDp;
                    preferenceFragment.f3009i.getViewTreeObserver().removeOnPreDrawListener(this);
                    preferenceFragment.f3017q = null;
                }
                return false;
            case 2:
                PreferenceFragmentCompat preferenceFragmentCompat = (PreferenceFragmentCompat) obj;
                RecyclerView recyclerView2 = preferenceFragmentCompat.f3025i;
                if (recyclerView2 != null) {
                    k1 adapter2 = recyclerView2.getAdapter();
                    Configuration configuration2 = preferenceFragmentCompat.getResources().getConfiguration();
                    int i13 = configuration2.screenWidthDp;
                    if ((i13 <= 320 && configuration2.fontScale >= 1.1f) || (i13 < 411 && configuration2.fontScale >= 1.3f)) {
                        i10 = 1;
                    }
                    if (adapter2 instanceof androidx.preference.b) {
                        androidx.preference.b bVar2 = (androidx.preference.b) adapter2;
                        if (i10 == preferenceFragmentCompat.f3036t && (i10 != 1 || (preferenceFragmentCompat.f3035s == i13 && bVar2.f3087r != 0))) {
                            z2 = false;
                        }
                        if (z2) {
                            preferenceFragmentCompat.f3036t = i10;
                            for (int i14 = 0; i14 < bVar2.getItemCount(); i14++) {
                                Preference preferenceC2 = bVar2.c(i14);
                                if (preferenceC2 != null && androidx.preference.b.f(preferenceC2) && (preferenceC2 instanceof SwitchPreferenceCompat)) {
                                    adapter2.notifyItemChanged(i14);
                                }
                            }
                        }
                    }
                    preferenceFragmentCompat.f3035s = configuration2.screenWidthDp;
                    preferenceFragmentCompat.f3025i.getViewTreeObserver().removeOnPreDrawListener(this);
                    preferenceFragmentCompat.f3034r = null;
                }
                return false;
            case 3:
                SeslImmersiveScrollBehavior seslImmersiveScrollBehavior = (SeslImmersiveScrollBehavior) obj;
                seslImmersiveScrollBehavior.H.getViewTreeObserver().removeOnPreDrawListener(this);
                seslImmersiveScrollBehavior.J = seslImmersiveScrollBehavior.H.findViewById(R.id.statusBarBackground);
                seslImmersiveScrollBehavior.K = seslImmersiveScrollBehavior.H.findViewById(R.id.navigationBarBackground);
                return false;
            case 4:
                q6.j jVar = (q6.j) obj;
                float rotation = jVar.f20691s.getRotation();
                if (jVar.f20687o != rotation) {
                    jVar.f20687o = rotation;
                    jVar.p();
                }
                return true;
            case 5:
                TemplateLayout templateLayout = (TemplateLayout) obj;
                templateLayout.getViewTreeObserver().removeOnPreDrawListener(templateLayout.f5457j);
                templateLayout.setXFraction(templateLayout.f5456i);
                return true;
            default:
                ImageView imageView = (ImageView) obj;
                imageView.getViewTreeObserver().removeOnPreDrawListener(this);
                if (imageView.getDrawable() != null && !(imageView.getDrawable() instanceof VectorDrawable) && !(imageView.getDrawable() instanceof m)) {
                    String str = Build.TYPE;
                    if (str.equals("userdebug") || str.equals("eng")) {
                        Log.w("HeaderAreaStyler", "To achieve scaling icon in SetupDesign lib, should use vector drawable icon from " + imageView.getContext().getPackageName());
                    }
                }
                return true;
        }
    }
}
