package com.samsung.app.honeyspace.edge.cocktailsettings;

import android.content.res.Configuration;
import android.os.Bundle;
import android.util.LruCache;
import android.view.MenuItem;
import androidx.appcompat.app.a;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.RoundedCornerRelativeLayout;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.sec.android.app.launcher.R;
import f.b;
import f.l;
import gi.k;
import hk.y;
import java.util.ArrayList;
import k9.c;
import tj.d;

/* JADX INFO: loaded from: classes2.dex */
public class ReorderPanels extends a {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f7913k = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public RecyclerView f7914e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public d f7915h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public l f7916i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final qj.l f7917j = new qj.l(this);

    @Override // androidx.appcompat.app.a, androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        hi.a.a0(this);
        hi.a.f(this, getWindow());
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.f7916i = new l(this);
        b supportActionBar = getSupportActionBar();
        if (supportActionBar != null) {
            supportActionBar.n(true);
        }
        setContentView(R.layout.settings_panels_reorder);
        this.f7915h = new d(this, this.f7917j);
        this.f7914e = (RecyclerView) findViewById(R.id.list);
        LinearLayoutManager linearLayoutManager = new LinearLayoutManager();
        linearLayoutManager.l1(0);
        linearLayoutManager.m1(y.m(this));
        this.f7914e.setLayoutManager(linearLayoutManager);
        this.f7914e.setAdapter(this.f7915h);
        this.f7914e.setFocusable(false);
        this.f7915h.f23247k.j(this.f7914e);
        RoundedCornerRelativeLayout.a(getApplicationContext(), findViewById(R.id.chunk_container));
        hi.a.a0(this);
        hi.a.f(this, getWindow());
    }

    @Override // androidx.appcompat.app.a, androidx.fragment.app.d0, android.app.Activity
    public final void onDestroy() {
        RecyclerView recyclerView = this.f7914e;
        if (recyclerView != null) {
            recyclerView.removeAllViewsInLayout();
        }
        ((LruCache) this.f7915h.f23245i.f21244h).evictAll();
        super.onDestroy();
    }

    @Override // android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() != 16908332) {
            return true;
        }
        k.O(getBaseContext(), SALoggingId.EdgePanelsReorder.SCREEN_ID, SALoggingId.Common.NAVIGATE_UP);
        finish();
        return true;
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onPause() {
        tm.a.v0(getBaseContext(), this.f7915h.f23243e);
        c.w0(getBaseContext(), this.f7915h.f23243e);
        super.onPause();
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onResume() {
        super.onResume();
        if (y.i(this)) {
            finish();
            return;
        }
        this.f7914e.removeAllViewsInLayout();
        tm.a.k0(getBaseContext());
        ArrayList arrayListI = tm.a.I(getBaseContext(), 2);
        d dVar = this.f7915h;
        dVar.f23243e = arrayListI;
        dVar.notifyDataSetChanged();
        k.R(getBaseContext(), SALoggingId.EdgePanelsReorder.SCREEN_ID);
    }
}
