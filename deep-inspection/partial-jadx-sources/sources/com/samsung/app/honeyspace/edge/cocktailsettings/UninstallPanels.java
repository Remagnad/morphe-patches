package com.samsung.app.honeyspace.edge.cocktailsettings;

import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Configuration;
import android.net.Uri;
import android.os.Bundle;
import android.os.UserHandle;
import android.util.Log;
import android.util.LruCache;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import androidx.appcompat.app.a;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.omc.OpenMarketCustomizationOperator;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.RoundedCornerRelativeLayout;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.sec.android.app.launcher.R;
import gi.k;
import hk.y;
import java.util.ArrayList;
import qj.m;
import r6.c;
import tj.f;
import yj.b;

/* JADX INFO: loaded from: classes2.dex */
public class UninstallPanels extends a implements View.OnClickListener {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final boolean f7919k = hi.a.P0();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public f f7920e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public RecyclerView f7921h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f7922i = -1;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public m f7923j = null;

    public final ArrayList h() {
        ArrayList arrayList = new ArrayList();
        tm.a.k0(getBaseContext());
        ArrayList<b> arrayListI = tm.a.I(getBaseContext(), 1);
        int iSemGetMyUserId = UserHandle.semGetMyUserId();
        for (b bVar : arrayListI) {
            if (!bVar.i() && bVar.g() == iSemGetMyUserId) {
                if (f7919k) {
                    Log.i("Edge.UninstallPanels", "updateList " + bVar.a());
                }
                arrayList.add(bVar);
            }
        }
        return arrayList;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        b bVar = (b) this.f7920e.f23255h.get(((Integer) view.getTag()).intValue());
        if (bVar == null) {
            Log.e("Edge.UninstallPanels", "Fail to delete cocktail panel because deleteItem was null.");
            return;
        }
        k.O(getBaseContext(), SALoggingId.EdgePanelsUninstall.SCREEN_ID, SALoggingId.EdgePanelsUninstall.UNINSTALL);
        this.f7922i = this.f7920e.getItemCount();
        String strF = bVar.f();
        String strA = bVar.a();
        if (strF == null || strA == null) {
            Log.i("Edge.UninstallPanels", "showUninstallConfirmDialog " + strF + " " + strA);
            return;
        }
        Intent intent = new Intent("android.intent.action.DELETE", Uri.fromParts(OpenMarketCustomizationOperator.OMC_COLS_PACKAGE, strF, strA));
        intent.putExtra("android.intent.extra.USER", 0);
        try {
            startActivity(intent);
        } catch (ActivityNotFoundException e3) {
            Log.e("Edge.UninstallPanels", e3.toString());
        }
    }

    @Override // androidx.appcompat.app.a, androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        hi.a.a0(this);
        hi.a.f(this, getWindow());
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        f.b supportActionBar = getSupportActionBar();
        if (supportActionBar != null) {
            supportActionBar.n(true);
        }
        setContentView(R.layout.settings_panels_uninstall);
        RoundedCornerRelativeLayout.a(getApplicationContext(), findViewById(R.id.chunk_container));
        f fVar = new f(this);
        this.f7920e = fVar;
        fVar.f23257j = this;
        this.f7921h = (RecyclerView) findViewById(R.id.list);
        LinearLayoutManager linearLayoutManager = new LinearLayoutManager();
        linearLayoutManager.l1(0);
        linearLayoutManager.m1(y.m(this));
        this.f7921h.setLayoutManager(linearLayoutManager);
        this.f7921h.setAdapter(this.f7920e);
        this.f7921h.setFocusable(false);
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("com.samsung.android.app.cocktailbarservice.action.COCKTAIL_BAR_COCKTAIL_UNINSTALLED");
        if (this.f7923j == null) {
            m mVar = new m(this);
            this.f7923j = mVar;
            registerReceiver(mVar, intentFilter, 2);
        }
        hi.a.a0(this);
        hi.a.f(this, getWindow());
    }

    @Override // android.app.Activity
    public final boolean onCreateOptionsMenu(Menu menu) {
        return super.onCreateOptionsMenu(menu);
    }

    @Override // androidx.appcompat.app.a, androidx.fragment.app.d0, android.app.Activity
    public final void onDestroy() {
        RecyclerView recyclerView = this.f7921h;
        if (recyclerView != null) {
            recyclerView.removeAllViewsInLayout();
        }
        m mVar = this.f7923j;
        if (mVar != null) {
            unregisterReceiver(mVar);
            this.f7923j = null;
        }
        c cVar = this.f7920e.f23256i;
        if (cVar != null) {
            ((LruCache) cVar.f21244h).evictAll();
        }
        super.onDestroy();
    }

    @Override // android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() != 16908332) {
            return true;
        }
        k.O(getBaseContext(), SALoggingId.EdgePanelsUninstall.SCREEN_ID, SALoggingId.Common.NAVIGATE_UP);
        finish();
        return true;
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onPause() {
        super.onPause();
        this.f7922i = this.f7920e.getItemCount();
    }

    @Override // android.app.Activity
    public final boolean onPrepareOptionsMenu(Menu menu) {
        return super.onPrepareOptionsMenu(menu);
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onResume() {
        f fVar;
        super.onResume();
        if (y.i(this)) {
            finish();
            return;
        }
        ArrayList arrayListH = h();
        if (this.f7922i != arrayListH.size() && (fVar = this.f7920e) != null && this.f7921h != null) {
            fVar.f23255h.clear();
            this.f7921h.removeAllViewsInLayout();
            f fVar2 = this.f7920e;
            fVar2.f23255h = arrayListH;
            fVar2.notifyDataSetChanged();
        }
        f fVar3 = this.f7920e;
        if (fVar3 != null && fVar3.getItemCount() == 0) {
            finish();
        }
        k.R(getBaseContext(), SALoggingId.EdgePanelsUninstall.SCREEN_ID);
    }
}
