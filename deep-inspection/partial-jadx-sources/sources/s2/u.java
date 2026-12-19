package s2;

import android.provider.Settings;
import android.util.Log;
import androidx.preference.PreferenceHeaderFragmentCompat;

/* JADX INFO: loaded from: classes.dex */
public final class u extends androidx.activity.k implements j3.e {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final PreferenceHeaderFragmentCompat f21909d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(PreferenceHeaderFragmentCompat preferenceHeaderFragmentCompat) {
        super(true);
        gi.k.m(preferenceHeaderFragmentCompat, "caller");
        this.f21909d = preferenceHeaderFragmentCompat;
        preferenceHeaderFragmentCompat.k();
        Log.e("SeslSlidingPaneLayout", "addPanelSlideListener not work on SESL5");
    }

    @Override // androidx.activity.k
    public final void a() {
        j3.h hVarK = this.f21909d.k();
        hVarK.D = false;
        hVarK.C = true;
        hVarK.a(!(Settings.System.getInt(hVarK.getContext().getContentResolver(), "remove_animations", 0) == 1));
    }
}
