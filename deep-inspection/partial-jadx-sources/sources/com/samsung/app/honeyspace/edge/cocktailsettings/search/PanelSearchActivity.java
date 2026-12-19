package com.samsung.app.honeyspace.edge.cocktailsettings.search;

import android.app.SearchManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.database.Cursor;
import android.os.Bundle;
import android.os.Handler;
import android.support.v4.media.j;
import android.text.InputFilter;
import android.text.TextUtils;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AlphaAnimation;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.a;
import androidx.appcompat.widget.SearchView;
import androidx.appcompat.widget.Toolbar;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.chip.Chip;
import com.honeyspace.common.stub.ExtukManager;
import com.honeyspace.common.stub.SamsungAccountManager;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.HistoryView;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.PanelSearchActivity;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.RoundedCornerRelativeLayout;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.sec.android.app.launcher.R;
import ie.c0;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import sj.b;
import sj.e;
import sj.f;
import sj.l;
import sj.m;
import sj.o;
import sj.p;
import sj.q;
import sj.r;
import tk.h;

/* JADX INFO: loaded from: classes2.dex */
public class PanelSearchActivity extends a {
    public static final boolean L = hi.a.P0();
    public TextView B;
    public TextView C;
    public ProgressBar D;
    public ProgressBar E;
    public String F;
    public q H;
    public q I;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ViewGroup f7958h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public SearchView f7959i;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Toast f7961k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public h f7962l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public RecyclerView f7963m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public b f7964n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public RecyclerView f7965o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public l f7966p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public HistoryView f7967q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public RelativeLayout f7968r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public RelativeLayout f7969s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public ViewGroup f7970t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public ViewGroup f7971u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public ViewGroup f7972v;
    public Button w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public f.l f7973x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f7974y;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f7957e = 1;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public EditText f7960j = null;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final ArrayList f7975z = new ArrayList();
    public final ArrayList A = new ArrayList();
    public final Handler G = new Handler();
    public final m J = new m(this, 0);
    public final p K = new p(this);

    public static void h(PanelSearchActivity panelSearchActivity, View view) {
        InputMethodManager inputMethodManager = (InputMethodManager) panelSearchActivity.getSystemService("input_method");
        if (inputMethodManager.semIsInputMethodShown()) {
            inputMethodManager.hideSoftInputFromWindow(view.getWindowToken(), 0);
        }
        panelSearchActivity.startActivityForResult(new Intent("android.speech.action.RECOGNIZE_SPEECH"), 1);
    }

    @Override // android.app.Activity
    public final void finish() {
        super.finish();
        overridePendingTransition(0, 0);
    }

    public final int i() {
        Iterator it = this.f7975z.iterator();
        int i6 = 0;
        while (it.hasNext()) {
            if (((yj.b) it.next()).f26159q) {
                i6++;
            }
        }
        return i6;
    }

    public final void j(f fVar) {
        Log.i("Edge.PanelSearchActivity", "requestAddHistoryItem: " + fVar);
        this.G.post(new j(9, this, fVar));
    }

    public final void k() {
        ArrayList arrayList = new ArrayList();
        try {
            Cursor cursorQuery = getContentResolver().query(e.f22575a, null, null, null, null);
            if (cursorQuery != null) {
                try {
                    if (cursorQuery.moveToFirst()) {
                        do {
                            String string = cursorQuery.getString(cursorQuery.getColumnIndex("word"));
                            if (!TextUtils.isEmpty(string)) {
                                arrayList.add(new f(string));
                            }
                        } while (cursorQuery.moveToNext());
                    }
                } catch (Throwable th2) {
                    try {
                        cursorQuery.close();
                    } catch (Throwable th3) {
                        th2.addSuppressed(th3);
                    }
                    throw th2;
                }
            }
            if (cursorQuery != null) {
                cursorQuery.close();
            }
        } catch (Exception e3) {
            e3.printStackTrace();
        }
        boolean zIsEmpty = arrayList.isEmpty();
        ArrayList<f> arrayList2 = this.A;
        if (!(zIsEmpty && arrayList2.isEmpty()) && Arrays.equals(arrayList.toArray(), arrayList2.toArray())) {
            return;
        }
        arrayList2.clear();
        arrayList2.addAll(arrayList);
        final HistoryView historyView = this.f7967q;
        historyView.getClass();
        final int i6 = 0;
        if (arrayList2.isEmpty()) {
            historyView.f7955i.setVisibility(8);
            historyView.f7954h.setVisibility(0);
        } else {
            historyView.f7955i.setVisibility(0);
            historyView.f7954h.setVisibility(8);
        }
        historyView.f7956j.removeAllViews();
        ((HorizontalScrollView) historyView.f7956j.getParent()).scrollTo(0, 0);
        for (final f fVar : arrayList2) {
            Chip chip = (Chip) LayoutInflater.from(historyView.getContext()).inflate(R.layout.search_chip_layout, (ViewGroup) historyView.f7956j, false);
            chip.setText(fVar.f22576a);
            chip.setChipIconVisible(false);
            chip.setOnClickListener(new View.OnClickListener() { // from class: sj.g
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    int i10 = i6;
                    f fVar2 = fVar;
                    HistoryView historyView2 = historyView;
                    switch (i10) {
                        case 0:
                            h hVar = historyView2.f7953e;
                            if (hVar != null) {
                                ((o) hVar).f22600e.f7959i.u(fVar2.f22576a, true);
                                gi.k.O(historyView2.getContext(), SALoggingId.EdgeSearch.SCREEN_ID, SALoggingId.EdgeSearch.HISTORY_TEXT);
                            }
                            break;
                        default:
                            h hVar2 = historyView2.f7953e;
                            if (hVar2 != null) {
                                o oVar = (o) hVar2;
                                String str = fVar2.f22576a;
                                android.support.v4.media.e.y("requestRemoveHistoryItem: ", str, "Edge.PanelSearchActivity");
                                oVar.f22600e.G.post(new c0(5, oVar, str));
                                gi.k.O(historyView2.getContext(), SALoggingId.EdgeSearch.SCREEN_ID, SALoggingId.EdgeSearch.HISTORY_TEXT_DELETE);
                            }
                            break;
                    }
                }
            });
            final int i10 = 1;
            chip.setOnCloseIconClickListener(new View.OnClickListener() { // from class: sj.g
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    int i11 = i10;
                    f fVar2 = fVar;
                    HistoryView historyView2 = historyView;
                    switch (i11) {
                        case 0:
                            h hVar = historyView2.f7953e;
                            if (hVar != null) {
                                ((o) hVar).f22600e.f7959i.u(fVar2.f22576a, true);
                                gi.k.O(historyView2.getContext(), SALoggingId.EdgeSearch.SCREEN_ID, SALoggingId.EdgeSearch.HISTORY_TEXT);
                            }
                            break;
                        default:
                            h hVar2 = historyView2.f7953e;
                            if (hVar2 != null) {
                                o oVar = (o) hVar2;
                                String str = fVar2.f22576a;
                                android.support.v4.media.e.y("requestRemoveHistoryItem: ", str, "Edge.PanelSearchActivity");
                                oVar.f22600e.G.post(new c0(5, oVar, str));
                                gi.k.O(historyView2.getContext(), SALoggingId.EdgeSearch.SCREEN_ID, SALoggingId.EdgeSearch.HISTORY_TEXT_DELETE);
                            }
                            break;
                    }
                }
            });
            historyView.f7956j.addView(chip);
        }
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, android.app.Activity
    public final void onActivityResult(int i6, int i10, Intent intent) {
        super.onActivityResult(i6, i10, intent);
        if (i6 != 1 || intent == null) {
            return;
        }
        this.f7959i.u(intent.getStringExtra("query"), true);
    }

    @Override // androidx.appcompat.app.a, androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        hi.a.j1(this, this.f7958h);
        hi.a.f(this, getWindow());
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        overridePendingTransition(0, 0);
        setContentView(R.layout.settings_panel_search_layout);
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
        alphaAnimation.setStartOffset(150L);
        alphaAnimation.setDuration(360L);
        ViewGroup viewGroup = (ViewGroup) findViewById(R.id.root_layout);
        this.f7958h = viewGroup;
        viewGroup.startAnimation(alphaAnimation);
        this.f7964n = new b(getBaseContext());
        this.f7970t = (ViewGroup) findViewById(R.id.search_result_view);
        this.f7963m = (RecyclerView) findViewById(R.id.galaxyapps_search_result_list_view);
        LinearLayoutManager linearLayoutManager = new LinearLayoutManager();
        linearLayoutManager.l1(0);
        this.f7963m.setLayoutManager(linearLayoutManager);
        this.f7963m.setAdapter(this.f7964n);
        this.f7963m.setFocusable(false);
        RoundedCornerRelativeLayout.a(getApplicationContext(), this.f7963m);
        l lVar = new l(getBaseContext());
        this.f7966p = lVar;
        lVar.f22595l = new n0.f(16, this);
        this.f7965o = (RecyclerView) findViewById(R.id.installed_search_result_list_view);
        LinearLayoutManager linearLayoutManager2 = new LinearLayoutManager();
        linearLayoutManager2.l1(0);
        this.f7965o.setLayoutManager(linearLayoutManager2);
        this.f7965o.setAdapter(this.f7966p);
        this.f7965o.setFocusable(false);
        h hVar = new h(this);
        this.f7962l = hVar;
        hVar.f23312c.bindService(this);
        hVar.f23313d.bindService(this);
        Button button = (Button) findViewById(R.id.view_more_in_galaxy_apps_button);
        this.w = button;
        int i6 = 1;
        button.setText(getString(R.string.view_more_in_galaxy_apps, tm.a.y(getBaseContext(), "com.sec.android.app.samsungapps", getString(R.string.galaxy_apps))));
        this.f7971u = (ViewGroup) findViewById(R.id.installed_search_container);
        RoundedCornerRelativeLayout.a(getApplicationContext(), this.f7971u);
        this.f7972v = (ViewGroup) findViewById(R.id.galaxyapps_search_container);
        RoundedCornerRelativeLayout.a(getApplicationContext(), this.f7972v);
        RelativeLayout relativeLayout = (RelativeLayout) findViewById(R.id.sub_header_installed);
        this.f7968r = relativeLayout;
        TextView textView = (TextView) relativeLayout.findViewById(R.id.sub_title_name);
        textView.setText(getText(R.string.installed_panels));
        textView.setContentDescription(((Object) textView.getText()) + " " + getResources().getString(R.string.header));
        this.D = (ProgressBar) this.f7968r.findViewById(R.id.sub_title_progress);
        RelativeLayout relativeLayout2 = (RelativeLayout) findViewById(R.id.sub_header_galaxy_apps);
        this.f7969s = relativeLayout2;
        TextView textView2 = (TextView) relativeLayout2.findViewById(R.id.sub_title_name);
        textView2.setText(getText(R.string.available_panels));
        textView2.setContentDescription(((Object) textView2.getText()) + " " + getResources().getString(R.string.header));
        this.E = (ProgressBar) this.f7969s.findViewById(R.id.sub_title_progress);
        this.B = (TextView) findViewById(R.id.installed_search_no_result_textview);
        this.C = (TextView) findViewById(R.id.galaxyapps_search_no_result_textview);
        this.f7973x = new f.l(this);
        this.f7974y = zn.a.I(getBaseContext());
        this.w.setOnClickListener(this.J);
        getContentResolver().call(HistoryProvider.f7949i, "initialize", (String) null, (Bundle) null);
        HistoryView historyView = (HistoryView) findViewById(R.id.history_layout);
        this.f7967q = historyView;
        historyView.setListener(new o(this));
        k();
        int i10 = 2;
        if (bundle != null) {
            this.f7957e = bundle.getInt("current_state", 1);
            String string = bundle.getString("query", "");
            this.F = string;
            int i11 = this.f7957e;
            if (i11 == 1) {
                this.f7970t.setVisibility(8);
                this.f7967q.setVisibility(0);
            } else if (i11 == 2) {
                this.f7970t.setVisibility(0);
                this.f7967q.setVisibility(8);
                if (!TextUtils.isEmpty(string)) {
                    Handler handler = this.G;
                    p pVar = this.K;
                    handler.removeCallbacks(pVar);
                    handler.postDelayed(pVar, 100L);
                }
            }
        }
        Toolbar toolbar = (Toolbar) findViewById(R.id.search_toolbar);
        setSupportActionBar(toolbar);
        SearchView searchView = (SearchView) toolbar.findViewById(R.id.search_view);
        this.f7959i = searchView;
        searchView.u(this.F, false);
        this.f7959i.requestFocus();
        this.f7959i.setOnQueryTextListener(new o(this));
        ImageView imageView = this.f7959i.D;
        if (imageView != null) {
            imageView.setVisibility(0);
            imageView.setOnClickListener(new m(this, i6));
        }
        this.f7959i.setSearchableInfo(((SearchManager) getSystemService(OverlayAppsHelper.DATA_SEARCH)).getSearchableInfo(new ComponentName(this, (Class<?>) PanelSearchActivity.class)));
        this.f7959i.f838v.setOnKeyListener(new View.OnKeyListener() { // from class: sj.n
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i12, KeyEvent keyEvent) {
                boolean z2 = PanelSearchActivity.L;
                return keyEvent.hasNoModifiers() && keyEvent.getAction() == 1 && i12 == 66;
            }
        });
        int identifier = getResources().getIdentifier(getPackageName() + ":id/search_src_text", null, null);
        int identifier2 = getResources().getIdentifier(getPackageName() + ":id/search_voice_btn", null, null);
        try {
            this.f7960j = (EditText) this.f7959i.findViewById(identifier);
            this.f7960j.setFilters(new InputFilter[]{new r(getBaseContext())});
            this.f7960j.setPrivateImeOptions("disableEmoticonInput=true");
        } catch (Resources.NotFoundException | ClassCastException | NullPointerException e3) {
            e3.printStackTrace();
        }
        ((ImageView) this.f7959i.findViewById(identifier2)).setOnClickListener(new m(this, i10));
        ((ImageView) this.f7959i.findViewById(R.id.search_close_btn)).setOnClickListener(new m(this, 3));
        this.f7960j.setOnClickListener(new m(this, 4));
        hi.a.j1(this, this.f7958h);
        hi.a.f(this, getWindow());
    }

    @Override // androidx.appcompat.app.a, androidx.fragment.app.d0, android.app.Activity
    public final void onDestroy() {
        h hVar = this.f7962l;
        Context context = hVar.f23310a;
        SamsungAccountManager samsungAccountManager = hVar.f23312c;
        if (samsungAccountManager != null) {
            samsungAccountManager.unbindService(context);
        }
        ExtukManager extukManager = hVar.f23313d;
        if (extukManager != null) {
            extukManager.unbindService(context);
        }
        hVar.getClass();
        hVar.getClass();
        q qVar = this.H;
        if (qVar != null) {
            qVar.cancel(true);
            this.H = null;
        }
        q qVar2 = this.I;
        if (qVar2 != null) {
            qVar2.cancel(true);
            this.I = null;
        }
        getContentResolver().call(HistoryProvider.f7949i, "close", (String) null, (Bundle) null);
        super.onDestroy();
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onPause() {
        super.onPause();
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onResume() {
        super.onResume();
        Log.i("Edge.PanelSearchActivity", "onResume");
        if (tm.a.V(getBaseContext())) {
            this.f7969s.setVisibility(0);
            this.f7972v.setVisibility(0);
            this.w.setVisibility(0);
        } else {
            this.f7969s.setVisibility(8);
            this.f7972v.setVisibility(8);
            this.w.setVisibility(8);
        }
    }

    @Override // androidx.activity.i, n0.m, android.app.Activity
    public final void onSaveInstanceState(Bundle bundle) {
        bundle.putInt("current_state", this.f7957e);
        bundle.putString("query", this.F);
        super.onSaveInstanceState(bundle);
    }
}
