package com.samsung.app.honeyspace.edge.cocktailsettings;

import android.content.Context;
import android.content.res.Configuration;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Log;
import android.view.ContextThemeWrapper;
import android.view.MenuItem;
import androidx.appcompat.app.a;
import androidx.fragment.app.x0;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.HideContentOnLockScreenFragment;
import com.samsung.app.honeyspace.edge.settings.PanelManagerProvider;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import rj.d;
import yj.b;

/* JADX INFO: loaded from: classes2.dex */
public class HideContentOnLockScreen extends a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f7904e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public HideContentOnLockScreenFragment f7905h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ArrayList f7906i;

    @Override // androidx.appcompat.app.a, androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        hi.a.a0(this);
        hi.a.f(this, getWindow());
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.settings_hide_content_on_lock_screen_layout);
        hi.a.a0(this);
        this.f7905h = new HideContentOnLockScreenFragment();
        x0 supportFragmentManager = getSupportFragmentManager();
        supportFragmentManager.getClass();
        androidx.fragment.app.a aVar = new androidx.fragment.app.a(supportFragmentManager);
        aVar.d(this.f7905h, R.id.setting_prefs_fragment_container);
        aVar.f2133f = 0;
        aVar.g();
        findViewById(R.id.fragment_root_layout).setVisibility(4);
        hi.a.f(this, getWindow());
    }

    @Override // androidx.appcompat.app.a, androidx.fragment.app.d0, android.app.Activity
    public final void onDestroy() {
        super.onDestroy();
        this.f7904e = 4;
    }

    @Override // android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() != 16908332) {
            return true;
        }
        finish();
        return true;
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onPause() {
        super.onPause();
        this.f7904e = 3;
        tm.a.v0(getBaseContext(), this.f7906i);
        Context baseContext = getBaseContext();
        ArrayList<? extends Parcelable> arrayList = this.f7906i;
        Bundle bundle = new Bundle();
        bundle.putParcelableArrayList("panelInfoList", arrayList);
        baseContext.getContentResolver().call(PanelManagerProvider.f8081e, "updateSecurityPanelEnabled", (String) null, bundle);
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onResume() {
        super.onResume();
        if (this.f7904e != 1) {
            tm.a.k0(getBaseContext());
        }
        ArrayList arrayListI = tm.a.I(getBaseContext(), 2);
        Iterator it = arrayListI.iterator();
        while (true) {
            boolean z2 = false;
            if (!it.hasNext()) {
                break;
            }
            b bVar = (b) it.next();
            Context baseContext = getBaseContext();
            Bundle bundle = new Bundle();
            bundle.putParcelable("panelInfo", bVar);
            Bundle bundleCall = baseContext.getContentResolver().call(PanelManagerProvider.f8081e, "isSecurityPanelEnabled", (String) null, bundle);
            if (bundleCall != null) {
                z2 = bundleCall.getBoolean("isEnabled");
            }
            bVar.f26160r = z2;
        }
        this.f7906i = arrayListI;
        HideContentOnLockScreenFragment hideContentOnLockScreenFragment = this.f7905h;
        if (hideContentOnLockScreenFragment.getActivity() == null) {
            Log.i("Edge.HideContentOnLockScreenFragment", " updateEnabledPanelList getActivity() is null.");
        } else {
            ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(hideContentOnLockScreenFragment.getActivity(), R.style.PreferenceThemeOverlay);
            hideContentOnLockScreenFragment.f7944x.b0();
            for (int i6 = 0; i6 < arrayListI.size(); i6++) {
                b bVar2 = (b) arrayListI.get(i6);
                if (bVar2 == null) {
                    Log.e("Edge.HideContentOnLockScreenFragment", "updatePanelItemList item is null..");
                } else {
                    d dVar = new d(contextThemeWrapper);
                    dVar.S(bVar2.f26156n);
                    dVar.f21785o0 = bVar2;
                    dVar.X(bVar2.f26160r);
                    dVar.f2976k = hideContentOnLockScreenFragment.f7945y;
                    if (i6 == arrayListI.size() - 1) {
                        dVar.F(12);
                    }
                    hideContentOnLockScreenFragment.f7944x.X(dVar);
                }
            }
        }
        findViewById(R.id.fragment_root_layout).setVisibility(0);
        this.f7904e = 2;
    }
}
