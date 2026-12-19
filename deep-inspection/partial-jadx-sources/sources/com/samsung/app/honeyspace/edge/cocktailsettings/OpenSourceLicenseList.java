package com.samsung.app.honeyspace.edge.cocktailsettings;

import android.content.res.Configuration;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.MenuItem;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.ProgressBar;
import androidx.appcompat.app.a;
import androidx.appcompat.widget.Toolbar;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.RoundedCornerRelativeLayout;
import com.sec.android.app.launcher.R;
import f.b;
import hk.y;
import java.util.ArrayList;
import qj.g;
import qj.j;

/* JADX INFO: loaded from: classes2.dex */
public class OpenSourceLicenseList extends a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f7909e = new ArrayList();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ListView f7910h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public j f7911i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ProgressBar f7912j;

    @Override // androidx.appcompat.app.a, androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        hi.a.f(this, getWindow());
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.open_source_license_list);
        Toolbar toolbar = (Toolbar) findViewById(R.id.toolbar);
        setSupportActionBar(toolbar);
        toolbar.setBackgroundColor(getColor(R.color.sec_widget_round_and_bgcolor));
        b supportActionBar = getSupportActionBar();
        if (supportActionBar != null) {
            supportActionBar.n(true);
        }
        RoundedCornerRelativeLayout.a(getApplicationContext(), findViewById(R.id.chunk_container));
        this.f7910h = (ListView) findViewById(R.id.open_source_license_listview);
        this.f7912j = (ProgressBar) findViewById(R.id.progressbar);
        j jVar = new j(this, getBaseContext());
        this.f7911i = jVar;
        this.f7910h.setAdapter((ListAdapter) jVar);
        hi.a.f(this, getWindow());
    }

    @Override // android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() == 16908332) {
            finish();
        }
        return super.onOptionsItemSelected(menuItem);
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onPause() {
        super.onPause();
        this.f7909e.clear();
        this.f7911i.notifyDataSetChanged();
        this.f7910h.setVisibility(8);
        this.f7912j.setVisibility(0);
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onResume() {
        super.onResume();
        if (y.i(this)) {
            finish();
        } else {
            synchronized (this) {
                new Handler(Looper.getMainLooper()).post(new g(this, 0));
            }
        }
    }
}
