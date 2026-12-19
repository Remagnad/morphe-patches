package com.samsung.app.honeyspace.edge.cocktailsettings;

import android.app.AlertDialog;
import android.content.ComponentName;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.LauncherApps;
import android.content.res.Configuration;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Message;
import android.os.UserHandle;
import android.text.TextUtils;
import android.util.Log;
import android.util.LruCache;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.widget.Button;
import android.widget.Toast;
import androidx.appcompat.app.a;
import androidx.appcompat.widget.Toolbar;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.appbar.CollapsingToolbarLayout;
import com.samsung.android.sdk.cover.ScoverState;
import com.samsung.app.honeyspace.edge.cocktailsettings.EdgePanels;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.PanelSearchActivity;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.RoundedCornerRelativeLayout;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingConstants;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingUtils;
import com.samsung.app.honeyspace.edge.settings.CheckForUpdateProvider;
import com.samsung.app.honeyspace.edge.settings.CocktailBarUiControllerProvider;
import com.sec.android.app.launcher.R;
import f.l;
import gi.k;
import hk.y;
import java.util.ArrayList;
import java.util.Iterator;
import md.h;
import n0.g;
import n0.o;
import tk.c;
import xn.s;
import yj.b;

/* JADX INFO: loaded from: classes2.dex */
public class EdgePanels extends a implements View.OnClickListener, View.OnKeyListener, View.OnLongClickListener {
    public static final boolean A = hi.a.P0();
    public static EdgePanels B = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public tj.a f7845e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public RecyclerView f7846h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public LinearLayoutManager f7847i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f7848j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Button f7849k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public l f7850l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public MenuItem f7851m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public MenuItem f7852n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public MenuItem f7853o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public MenuItem f7854p;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public h f7856r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f7857s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f7858t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public AlertDialog f7859u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public AlertDialog f7860v;
    public c w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public Toast f7861x;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f7855q = false;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public ArrayList f7862y = new ArrayList();

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final String[] f7863z = {"android.permission.READ_MEDIA_IMAGES", "android.permission.READ_MEDIA_VIDEO"};

    public final boolean h() {
        int itemCount = this.f7845e.getItemCount();
        tm.a.k0(getBaseContext());
        return itemCount != tm.a.I(getBaseContext(), 1).size();
    }

    public final void i() {
        Intent intent = new Intent(this, (Class<?>) PanelSearchActivity.class);
        if (!xj.a.f25716b || this.w.c()) {
            hi.a.s0(this, intent);
        } else {
            AlertDialog alertDialogZ = k9.c.Z(this, new zh.a(1, this, intent));
            if (alertDialogZ != null && !alertDialogZ.isShowing()) {
                alertDialogZ.show();
            }
        }
        k.O(getBaseContext(), SALoggingId.EdgePanelsSettings.SCREEN_ID, SALoggingId.EdgePanelsSettings.OPTIONS_SEARCH);
    }

    public final void j(int i6) {
        if (this.f7848j) {
            b bVar = (b) this.f7845e.f23228e.get(i6);
            if (this.f7845e.a() <= 1 && bVar.f26159q) {
                Log.i("Edge.EdgePanels", "setEdgePanelChecked : checked count is 1 or less");
                return;
            }
            boolean z2 = !bVar.f26159q;
            bVar.f26159q = z2;
            if (z2 && this.f7845e.a() > 10) {
                String quantityString = getResources().getQuantityString(R.plurals.panel_count, 10, 10);
                Toast toast = this.f7861x;
                if (toast != null) {
                    toast.cancel();
                }
                Toast toastMakeText = Toast.makeText(this, quantityString, 0);
                this.f7861x = toastMakeText;
                toastMakeText.show();
                bVar.f26159q = false;
            }
            ArrayList<b> arrayList = this.f7845e.f23228e;
            ArrayList arrayList2 = new ArrayList();
            for (b bVar2 : arrayList) {
                if (bVar2.f26159q) {
                    arrayList2.add(bVar2);
                }
            }
            tm.a.v0(getBaseContext(), arrayList2);
            k9.c.w0(getBaseContext(), arrayList2);
            if ((this.f7845e.a() == 2 && bVar.f26159q) || (this.f7845e.a() == 1 && !bVar.f26159q)) {
                for (int i10 = 0; i10 < this.f7845e.getItemCount(); i10++) {
                    if (i10 != i6 && ((b) this.f7845e.f23228e.get(i10)).f26159q) {
                        this.f7845e.notifyItemChanged(i10);
                    }
                }
            }
            this.f7845e.notifyItemChanged(i6);
            MenuItem menuItem = this.f7852n;
            if (menuItem != null) {
                menuItem.setVisible(this.f7845e.a() > 1);
            }
            if (TextUtils.equals(bVar.a(), "com.samsung.android.app.taskedge.edgepanel.TaskEdgePanelProvider") && bVar.f26159q) {
                String[] strArr = this.f7863z;
                if (g.a(this, strArr[1]) + g.a(this, strArr[0]) == 0) {
                    return;
                }
                getContentResolver().call(CocktailBarUiControllerProvider.f8063i, "showMediaPermissionDialog", (String) null, (Bundle) null);
            }
        }
    }

    public final void k(boolean z2) {
        MenuItem menuItem = this.f7852n;
        if (menuItem != null) {
            menuItem.setEnabled(z2);
        }
        MenuItem menuItem2 = this.f7853o;
        if (menuItem2 != null) {
            menuItem2.setEnabled(z2);
        }
        MenuItem menuItem3 = this.f7851m;
        if (menuItem3 != null) {
            menuItem3.setEnabled(z2);
            Drawable icon = this.f7851m.getIcon();
            if (icon != null) {
                icon.setAlpha(z2 ? ScoverState.TYPE_NFC_SMART_COVER : 102);
            }
        }
        MenuItem menuItem4 = this.f7854p;
        if (menuItem4 != null) {
            menuItem4.setEnabled(z2);
        }
    }

    public final void l() {
        MenuItem menuItem = this.f7851m;
        boolean z2 = false;
        if (menuItem != null && (xj.a.f25724j || !xj.a.f25715a)) {
            menuItem.setVisible(false);
        }
        MenuItem menuItem2 = this.f7852n;
        if (menuItem2 != null) {
            menuItem2.setVisible(this.f7845e.a() > 1);
        }
        MenuItem menuItem3 = this.f7853o;
        if (menuItem3 != null) {
            ArrayList<b> arrayListI = tm.a.I(getBaseContext(), 1);
            int iSemGetMyUserId = UserHandle.semGetMyUserId();
            for (b bVar : arrayListI) {
                if (!bVar.i() && bVar.g() == iSemGetMyUserId) {
                    z2 = true;
                    break;
                }
            }
            menuItem3.setVisible(z2);
        }
    }

    public final void m() {
        boolean z2;
        boolean z3;
        this.f7845e.f23228e.clear();
        this.f7846h.removeAllViewsInLayout();
        tm.a.k0(getBaseContext());
        ArrayList arrayListI = tm.a.I(getBaseContext(), 2);
        ArrayList<b> arrayListI2 = tm.a.I(getBaseContext(), 1);
        Iterator it = arrayListI.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            z2 = A;
            if (!zHasNext) {
                break;
            }
            b bVar = (b) it.next();
            if (z2) {
                Log.i("Edge.EdgePanels", "updateList selected " + bVar.a());
            }
            bVar.f26159q = true;
            this.f7845e.f23228e.add(bVar);
        }
        for (b bVar2 : arrayListI2) {
            Iterator it2 = arrayListI.iterator();
            while (true) {
                if (it2.hasNext()) {
                    if (((b) it2.next()).equals(bVar2)) {
                        z3 = false;
                        break;
                    }
                } else {
                    z3 = true;
                    break;
                }
            }
            if (z3) {
                if (z2) {
                    Log.i("Edge.EdgePanels", "updateList available " + bVar2.a());
                }
                bVar2.f26159q = false;
                this.f7845e.f23228e.add(bVar2);
            }
        }
        this.f7845e.notifyDataSetChanged();
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, android.app.Activity
    public final void onActivityResult(int i6, int i10, Intent intent) {
        super.onActivityResult(i6, i10, intent);
        m();
    }

    @Override // androidx.activity.i, android.app.Activity
    public final void onBackPressed() {
        super.onBackPressed();
        if (this.f7855q && this.f7848j) {
            if (xj.a.f25734t) {
                this.f7850l.sendEmptyMessageDelayed(-1, 500L);
            } else {
                this.f7850l.sendEmptyMessageDelayed(-1, 100L);
            }
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        ComponentName componentName;
        int id2 = view.getId();
        if (id2 == R.id.panel_edit) {
            b bVar = (b) this.f7845e.f23228e.get(((Integer) view.getTag()).intValue());
            if (bVar == null || (componentName = bVar.f26157o) == null) {
                return;
            }
            this.f7850l.removeMessages(-3);
            l lVar = this.f7850l;
            lVar.sendMessageDelayed(lVar.obtainMessage(-3, bVar.f26151i, 0, componentName), 300L);
            return;
        }
        if (id2 == R.id.check_button || id2 == R.id.edge_settings_layout || id2 == R.id.panel_preview) {
            int iIntValue = ((Integer) view.getTag()).intValue();
            Message messageObtainMessage = this.f7850l.obtainMessage(iIntValue);
            b bVar2 = (b) this.f7845e.f23228e.get(iIntValue);
            messageObtainMessage.obj = bVar2;
            if (this.f7850l.hasMessages(iIntValue)) {
                this.f7850l.removeMessages(iIntValue);
                this.f7850l.sendMessageDelayed(messageObtainMessage, 300L);
            } else {
                this.f7850l.sendMessage(messageObtainMessage);
            }
            if (!bVar2.f26159q && this.f7845e.a() >= 10) {
                view.announceForAccessibility(getResources().getQuantityString(R.plurals.panel_count, 10, 10));
                return;
            }
            boolean z2 = !bVar2.f26159q;
            StringBuilder sb2 = new StringBuilder();
            if (z2) {
                sb2.append(getString(R.string.checked_tts));
            } else {
                sb2.append(getString(R.string.not_checked_tts));
            }
            sb2.append(", ");
            sb2.append(bVar2.f26156n);
            sb2.append(", ");
            sb2.append(getString(R.string.check_box));
            view.announceForAccessibility(sb2);
        }
    }

    @Override // androidx.appcompat.app.a, androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        hi.a.a0(this);
        this.f7849k.setMaxWidth((int) getResources().getFraction(R.fraction.settings_contained_button_max_width_percent, hi.a.J(this).widthPixels, 1));
        hi.a.f(this, getWindow());
    }

    /* JADX WARN: Code duplicated, block: B:64:0x0208  */
    /* JADX WARN: Code duplicated, block: B:79:0x02ac  */
    @Override // androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        int intExtra;
        ComponentName componentName;
        boolean z2;
        b bVar;
        super.onCreate(bundle);
        B = this;
        this.f7850l = new l(this);
        final int i6 = 1;
        this.f7858t = 1;
        if (bundle != null) {
            this.f7858t = bundle.getInt("activity_state");
        }
        Intent intent = getIntent();
        final int i10 = 0;
        if (intent != null) {
            this.f7855q = intent.getBooleanExtra("FromPanel", false);
        }
        setContentView(R.layout.settings_edge_panels);
        setSupportActionBar((Toolbar) findViewById(R.id.toolbar));
        f.b supportActionBar = getSupportActionBar();
        if (supportActionBar != null) {
            supportActionBar.n(true);
        }
        ((AppBarLayout) findViewById(R.id.appBarLayout)).i(false, false, true);
        CollapsingToolbarLayout collapsingToolbarLayout = (CollapsingToolbarLayout) findViewById(R.id.collapsing_toolbar);
        collapsingToolbarLayout.setTitle(getString(R.string.settings_panels_title));
        collapsingToolbarLayout.setExpandedTitleColor(getColor(R.color.menu_icon_color));
        RoundedCornerRelativeLayout.a(getApplicationContext(), findViewById(R.id.chunk_container));
        tj.a aVar = new tj.a(this);
        this.f7845e = aVar;
        aVar.setHasStableIds(true);
        tj.a aVar2 = this.f7845e;
        aVar2.f23232k = this;
        aVar2.f23233l = this;
        aVar2.f23234m = this;
        this.f7846h = (RecyclerView) findViewById(R.id.list);
        LinearLayoutManager linearLayoutManager = new LinearLayoutManager();
        this.f7847i = linearLayoutManager;
        linearLayoutManager.l1(0);
        this.f7847i.m1(y.m(this));
        this.f7846h.setLayoutManager(this.f7847i);
        this.f7846h.setAdapter(this.f7845e);
        this.f7846h.setFocusable(false);
        this.f7846h.setHasFixedSize(true);
        this.f7846h.setItemAnimator(new qj.c());
        Button button = (Button) findViewById(R.id.galaxy_store);
        this.f7849k = button;
        button.setText(tm.a.y(getBaseContext(), "com.sec.android.app.samsungapps", getString(R.string.galaxy_apps)));
        this.f7849k.setOnClickListener(new e2.a(29, this));
        if (xj.a.f25724j) {
            this.f7849k.setVisibility(8);
        }
        m();
        Intent intent2 = getIntent();
        ComponentName componentName2 = intent2 != null ? (ComponentName) intent2.getParcelableExtra("EdgePanels") : null;
        final int i11 = 2;
        if (componentName2 != null) {
            Iterator it = this.f7845e.f23228e.iterator();
            int i12 = 0;
            while (true) {
                if (!it.hasNext()) {
                    i12 = -1;
                    break;
                } else if (((b) it.next()).f26153k.equals(componentName2)) {
                    break;
                } else {
                    i12++;
                }
            }
            Log.i("Edge.EdgePanels", " targetedEdgePanel : " + componentName2 + " position : " + i12);
            if (i12 >= 0) {
                this.f7846h.smoothScrollToPosition(i12);
            }
        } else {
            SharedPreferences sharedPreferences = getSharedPreferences("pref", 0);
            if (!sharedPreferences.getBoolean("panel_setting_first_start", true) || y.m(this)) {
                this.f7846h.scrollToPosition(0);
            } else {
                SharedPreferences.Editor editorEdit = sharedPreferences.edit();
                editorEdit.putBoolean("panel_setting_first_start", false);
                editorEdit.apply();
                int itemCount = this.f7845e.getItemCount();
                if (itemCount < 5) {
                    this.f7847i.k1(0, 0);
                } else if (itemCount == 5) {
                    this.f7847i.k1(1, 0);
                } else {
                    this.f7847i.k1(2, 0);
                }
                this.f7846h.postDelayed(new com.honeyspace.ui.common.widget.a(25, this), 1000L);
            }
        }
        this.f7857s = this.f7845e.getItemCount();
        boolean zI = zn.a.I(getBaseContext());
        this.f7848j = zI;
        this.f7845e.f23231j = zI;
        Intent intent3 = getIntent();
        if (intent3 != null) {
            componentName = (ComponentName) intent3.getParcelableExtra("EdgePanels");
            intExtra = intent3.getIntExtra("extra_alert", 0);
        } else {
            intExtra = 0;
            componentName = null;
        }
        if (intExtra == 1 && this.f7858t == 1) {
            if (!this.f7848j) {
                tj.a aVar3 = this.f7845e;
                if (componentName != null) {
                    Iterator it2 = aVar3.f23228e.iterator();
                    do {
                        if (it2.hasNext()) {
                            bVar = (b) it2.next();
                        }
                    } while (!bVar.f26153k.equals(componentName));
                    if (bVar != null) {
                        AlertDialog.Builder message = new AlertDialog.Builder(this).setTitle(getResources().getString(R.string.settings_enable_edge_panel_title)).setMessage(getResources().getString(R.string.settings_enable_edge_panel_description, bVar.f26156n));
                        message.setNegativeButton(R.string.cancel, new DialogInterface.OnClickListener(this) { // from class: qj.a

                            /* JADX INFO: renamed from: h, reason: collision with root package name */
                            public final /* synthetic */ EdgePanels f20942h;

                            {
                                this.f20942h = this;
                            }

                            @Override // android.content.DialogInterface.OnClickListener
                            public final void onClick(DialogInterface dialogInterface, int i13) {
                                int i14 = i10;
                                EdgePanels edgePanels = this.f20942h;
                                switch (i14) {
                                    case 0:
                                        AlertDialog alertDialog = edgePanels.f7860v;
                                        if (alertDialog != null) {
                                            alertDialog.dismiss();
                                        }
                                        break;
                                    case 1:
                                        AlertDialog alertDialog2 = edgePanels.f7860v;
                                        if (alertDialog2 != null) {
                                            alertDialog2.dismiss();
                                        }
                                        edgePanels.f7848j = true;
                                        edgePanels.f7845e.f23231j = true;
                                        edgePanels.f7850l.removeMessages(-2);
                                        f.l lVar = edgePanels.f7850l;
                                        lVar.sendMessageDelayed(lVar.obtainMessage(-2, Boolean.valueOf(edgePanels.f7848j)), 300);
                                        edgePanels.k(edgePanels.f7848j);
                                        edgePanels.f7845e.notifyDataSetChanged();
                                        break;
                                    case 2:
                                        AlertDialog alertDialog3 = edgePanels.f7859u;
                                        if (alertDialog3 != null) {
                                            alertDialog3.dismiss();
                                        }
                                        hi.a.v0(edgePanels, hi.a.M(edgePanels, edgePanels.getPackageName()));
                                        tk.c cVar = edgePanels.w;
                                        cVar.j(false);
                                        cVar.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "clearUpTime", (String) null, (Bundle) null);
                                        edgePanels.w.k(false);
                                        break;
                                    default:
                                        if (dialogInterface != null) {
                                            boolean z3 = EdgePanels.A;
                                            edgePanels.getClass();
                                            dialogInterface.dismiss();
                                        }
                                        edgePanels.w.k(false);
                                        tk.c cVar2 = edgePanels.w;
                                        long jCurrentTimeMillis = System.currentTimeMillis();
                                        cVar2.getClass();
                                        Bundle bundle2 = new Bundle();
                                        bundle2.putLong("time", jCurrentTimeMillis);
                                        cVar2.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "updateTime", (String) null, bundle2);
                                        break;
                                }
                            }
                        });
                        message.setPositiveButton(R.string.enable, new DialogInterface.OnClickListener(this) { // from class: qj.a

                            /* JADX INFO: renamed from: h, reason: collision with root package name */
                            public final /* synthetic */ EdgePanels f20942h;

                            {
                                this.f20942h = this;
                            }

                            @Override // android.content.DialogInterface.OnClickListener
                            public final void onClick(DialogInterface dialogInterface, int i13) {
                                int i14 = i6;
                                EdgePanels edgePanels = this.f20942h;
                                switch (i14) {
                                    case 0:
                                        AlertDialog alertDialog = edgePanels.f7860v;
                                        if (alertDialog != null) {
                                            alertDialog.dismiss();
                                        }
                                        break;
                                    case 1:
                                        AlertDialog alertDialog2 = edgePanels.f7860v;
                                        if (alertDialog2 != null) {
                                            alertDialog2.dismiss();
                                        }
                                        edgePanels.f7848j = true;
                                        edgePanels.f7845e.f23231j = true;
                                        edgePanels.f7850l.removeMessages(-2);
                                        f.l lVar = edgePanels.f7850l;
                                        lVar.sendMessageDelayed(lVar.obtainMessage(-2, Boolean.valueOf(edgePanels.f7848j)), 300);
                                        edgePanels.k(edgePanels.f7848j);
                                        edgePanels.f7845e.notifyDataSetChanged();
                                        break;
                                    case 2:
                                        AlertDialog alertDialog3 = edgePanels.f7859u;
                                        if (alertDialog3 != null) {
                                            alertDialog3.dismiss();
                                        }
                                        hi.a.v0(edgePanels, hi.a.M(edgePanels, edgePanels.getPackageName()));
                                        tk.c cVar = edgePanels.w;
                                        cVar.j(false);
                                        cVar.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "clearUpTime", (String) null, (Bundle) null);
                                        edgePanels.w.k(false);
                                        break;
                                    default:
                                        if (dialogInterface != null) {
                                            boolean z3 = EdgePanels.A;
                                            edgePanels.getClass();
                                            dialogInterface.dismiss();
                                        }
                                        edgePanels.w.k(false);
                                        tk.c cVar2 = edgePanels.w;
                                        long jCurrentTimeMillis = System.currentTimeMillis();
                                        cVar2.getClass();
                                        Bundle bundle2 = new Bundle();
                                        bundle2.putLong("time", jCurrentTimeMillis);
                                        cVar2.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "updateTime", (String) null, bundle2);
                                        break;
                                }
                            }
                        });
                        message.setOnDismissListener(new DialogInterface.OnDismissListener(this) { // from class: qj.b

                            /* JADX INFO: renamed from: h, reason: collision with root package name */
                            public final /* synthetic */ EdgePanels f20944h;

                            {
                                this.f20944h = this;
                            }

                            @Override // android.content.DialogInterface.OnDismissListener
                            public final void onDismiss(DialogInterface dialogInterface) {
                                int i13 = i10;
                                EdgePanels edgePanels = this.f20944h;
                                switch (i13) {
                                    case 0:
                                        edgePanels.f7860v = null;
                                        break;
                                    default:
                                        edgePanels.f7859u = null;
                                        break;
                                }
                            }
                        });
                        AlertDialog alertDialogCreate = message.create();
                        this.f7860v = alertDialogCreate;
                        alertDialogCreate.show();
                    }
                } else {
                    aVar3.getClass();
                }
                bVar = null;
                if (bVar != null) {
                    AlertDialog.Builder message2 = new AlertDialog.Builder(this).setTitle(getResources().getString(R.string.settings_enable_edge_panel_title)).setMessage(getResources().getString(R.string.settings_enable_edge_panel_description, bVar.f26156n));
                    message2.setNegativeButton(R.string.cancel, new DialogInterface.OnClickListener(this) { // from class: qj.a

                        /* JADX INFO: renamed from: h, reason: collision with root package name */
                        public final /* synthetic */ EdgePanels f20942h;

                        {
                            this.f20942h = this;
                        }

                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i13) {
                            int i14 = i10;
                            EdgePanels edgePanels = this.f20942h;
                            switch (i14) {
                                case 0:
                                    AlertDialog alertDialog = edgePanels.f7860v;
                                    if (alertDialog != null) {
                                        alertDialog.dismiss();
                                    }
                                    break;
                                case 1:
                                    AlertDialog alertDialog2 = edgePanels.f7860v;
                                    if (alertDialog2 != null) {
                                        alertDialog2.dismiss();
                                    }
                                    edgePanels.f7848j = true;
                                    edgePanels.f7845e.f23231j = true;
                                    edgePanels.f7850l.removeMessages(-2);
                                    f.l lVar = edgePanels.f7850l;
                                    lVar.sendMessageDelayed(lVar.obtainMessage(-2, Boolean.valueOf(edgePanels.f7848j)), 300);
                                    edgePanels.k(edgePanels.f7848j);
                                    edgePanels.f7845e.notifyDataSetChanged();
                                    break;
                                case 2:
                                    AlertDialog alertDialog3 = edgePanels.f7859u;
                                    if (alertDialog3 != null) {
                                        alertDialog3.dismiss();
                                    }
                                    hi.a.v0(edgePanels, hi.a.M(edgePanels, edgePanels.getPackageName()));
                                    tk.c cVar = edgePanels.w;
                                    cVar.j(false);
                                    cVar.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "clearUpTime", (String) null, (Bundle) null);
                                    edgePanels.w.k(false);
                                    break;
                                default:
                                    if (dialogInterface != null) {
                                        boolean z3 = EdgePanels.A;
                                        edgePanels.getClass();
                                        dialogInterface.dismiss();
                                    }
                                    edgePanels.w.k(false);
                                    tk.c cVar2 = edgePanels.w;
                                    long jCurrentTimeMillis = System.currentTimeMillis();
                                    cVar2.getClass();
                                    Bundle bundle2 = new Bundle();
                                    bundle2.putLong("time", jCurrentTimeMillis);
                                    cVar2.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "updateTime", (String) null, bundle2);
                                    break;
                            }
                        }
                    });
                    message2.setPositiveButton(R.string.enable, new DialogInterface.OnClickListener(this) { // from class: qj.a

                        /* JADX INFO: renamed from: h, reason: collision with root package name */
                        public final /* synthetic */ EdgePanels f20942h;

                        {
                            this.f20942h = this;
                        }

                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i13) {
                            int i14 = i6;
                            EdgePanels edgePanels = this.f20942h;
                            switch (i14) {
                                case 0:
                                    AlertDialog alertDialog = edgePanels.f7860v;
                                    if (alertDialog != null) {
                                        alertDialog.dismiss();
                                    }
                                    break;
                                case 1:
                                    AlertDialog alertDialog2 = edgePanels.f7860v;
                                    if (alertDialog2 != null) {
                                        alertDialog2.dismiss();
                                    }
                                    edgePanels.f7848j = true;
                                    edgePanels.f7845e.f23231j = true;
                                    edgePanels.f7850l.removeMessages(-2);
                                    f.l lVar = edgePanels.f7850l;
                                    lVar.sendMessageDelayed(lVar.obtainMessage(-2, Boolean.valueOf(edgePanels.f7848j)), 300);
                                    edgePanels.k(edgePanels.f7848j);
                                    edgePanels.f7845e.notifyDataSetChanged();
                                    break;
                                case 2:
                                    AlertDialog alertDialog3 = edgePanels.f7859u;
                                    if (alertDialog3 != null) {
                                        alertDialog3.dismiss();
                                    }
                                    hi.a.v0(edgePanels, hi.a.M(edgePanels, edgePanels.getPackageName()));
                                    tk.c cVar = edgePanels.w;
                                    cVar.j(false);
                                    cVar.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "clearUpTime", (String) null, (Bundle) null);
                                    edgePanels.w.k(false);
                                    break;
                                default:
                                    if (dialogInterface != null) {
                                        boolean z3 = EdgePanels.A;
                                        edgePanels.getClass();
                                        dialogInterface.dismiss();
                                    }
                                    edgePanels.w.k(false);
                                    tk.c cVar2 = edgePanels.w;
                                    long jCurrentTimeMillis = System.currentTimeMillis();
                                    cVar2.getClass();
                                    Bundle bundle2 = new Bundle();
                                    bundle2.putLong("time", jCurrentTimeMillis);
                                    cVar2.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "updateTime", (String) null, bundle2);
                                    break;
                            }
                        }
                    });
                    message2.setOnDismissListener(new DialogInterface.OnDismissListener(this) { // from class: qj.b

                        /* JADX INFO: renamed from: h, reason: collision with root package name */
                        public final /* synthetic */ EdgePanels f20944h;

                        {
                            this.f20944h = this;
                        }

                        @Override // android.content.DialogInterface.OnDismissListener
                        public final void onDismiss(DialogInterface dialogInterface) {
                            int i13 = i10;
                            EdgePanels edgePanels = this.f20944h;
                            switch (i13) {
                                case 0:
                                    edgePanels.f7860v = null;
                                    break;
                                default:
                                    edgePanels.f7859u = null;
                                    break;
                            }
                        }
                    });
                    AlertDialog alertDialogCreate2 = message2.create();
                    this.f7860v = alertDialogCreate2;
                    alertDialogCreate2.show();
                }
            }
        } else if (intExtra == 2) {
            String quantityString = getResources().getQuantityString(R.plurals.panel_count, 10, 10);
            Toast toast = this.f7861x;
            if (toast != null) {
                toast.cancel();
            }
            Toast toastMakeText = Toast.makeText(this, quantityString, 0);
            this.f7861x = toastMakeText;
            toastMakeText.show();
        }
        c cVar = new c(this);
        this.w = cVar;
        if (cVar.f()) {
            z2 = true;
        } else {
            Bundle bundleCall = this.w.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "isShowUpdatePopup", (String) null, (Bundle) null);
            if (bundleCall != null ? bundleCall.getBoolean("isShow") : false) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        boolean zV = tm.a.V(getBaseContext());
        if (z2 && zV && this.w.g()) {
            AlertDialog alertDialog = this.f7859u;
            if (alertDialog != null && alertDialog.isShowing()) {
                this.f7859u.dismiss();
            }
            AlertDialog.Builder message3 = new AlertDialog.Builder(this).setTitle(getResources().getString(R.string.settings_update_popup_title, getResources().getString(R.string.settings_edge_panels))).setMessage(R.string.settings_new_version_popup_description);
            message3.setPositiveButton(R.string.settings_update, new DialogInterface.OnClickListener(this) { // from class: qj.a

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ EdgePanels f20942h;

                {
                    this.f20942h = this;
                }

                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i13) {
                    int i14 = i11;
                    EdgePanels edgePanels = this.f20942h;
                    switch (i14) {
                        case 0:
                            AlertDialog alertDialog2 = edgePanels.f7860v;
                            if (alertDialog2 != null) {
                                alertDialog2.dismiss();
                            }
                            break;
                        case 1:
                            AlertDialog alertDialog3 = edgePanels.f7860v;
                            if (alertDialog3 != null) {
                                alertDialog3.dismiss();
                            }
                            edgePanels.f7848j = true;
                            edgePanels.f7845e.f23231j = true;
                            edgePanels.f7850l.removeMessages(-2);
                            f.l lVar = edgePanels.f7850l;
                            lVar.sendMessageDelayed(lVar.obtainMessage(-2, Boolean.valueOf(edgePanels.f7848j)), 300);
                            edgePanels.k(edgePanels.f7848j);
                            edgePanels.f7845e.notifyDataSetChanged();
                            break;
                        case 2:
                            AlertDialog alertDialog4 = edgePanels.f7859u;
                            if (alertDialog4 != null) {
                                alertDialog4.dismiss();
                            }
                            hi.a.v0(edgePanels, hi.a.M(edgePanels, edgePanels.getPackageName()));
                            tk.c cVar2 = edgePanels.w;
                            cVar2.j(false);
                            cVar2.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "clearUpTime", (String) null, (Bundle) null);
                            edgePanels.w.k(false);
                            break;
                        default:
                            if (dialogInterface != null) {
                                boolean z3 = EdgePanels.A;
                                edgePanels.getClass();
                                dialogInterface.dismiss();
                            }
                            edgePanels.w.k(false);
                            tk.c cVar3 = edgePanels.w;
                            long jCurrentTimeMillis = System.currentTimeMillis();
                            cVar3.getClass();
                            Bundle bundle2 = new Bundle();
                            bundle2.putLong("time", jCurrentTimeMillis);
                            cVar3.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "updateTime", (String) null, bundle2);
                            break;
                    }
                }
            });
            final int i13 = 3;
            message3.setNegativeButton(R.string.settings_update_later, new DialogInterface.OnClickListener(this) { // from class: qj.a

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ EdgePanels f20942h;

                {
                    this.f20942h = this;
                }

                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i14) {
                    int i15 = i13;
                    EdgePanels edgePanels = this.f20942h;
                    switch (i15) {
                        case 0:
                            AlertDialog alertDialog2 = edgePanels.f7860v;
                            if (alertDialog2 != null) {
                                alertDialog2.dismiss();
                            }
                            break;
                        case 1:
                            AlertDialog alertDialog3 = edgePanels.f7860v;
                            if (alertDialog3 != null) {
                                alertDialog3.dismiss();
                            }
                            edgePanels.f7848j = true;
                            edgePanels.f7845e.f23231j = true;
                            edgePanels.f7850l.removeMessages(-2);
                            f.l lVar = edgePanels.f7850l;
                            lVar.sendMessageDelayed(lVar.obtainMessage(-2, Boolean.valueOf(edgePanels.f7848j)), 300);
                            edgePanels.k(edgePanels.f7848j);
                            edgePanels.f7845e.notifyDataSetChanged();
                            break;
                        case 2:
                            AlertDialog alertDialog4 = edgePanels.f7859u;
                            if (alertDialog4 != null) {
                                alertDialog4.dismiss();
                            }
                            hi.a.v0(edgePanels, hi.a.M(edgePanels, edgePanels.getPackageName()));
                            tk.c cVar2 = edgePanels.w;
                            cVar2.j(false);
                            cVar2.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "clearUpTime", (String) null, (Bundle) null);
                            edgePanels.w.k(false);
                            break;
                        default:
                            if (dialogInterface != null) {
                                boolean z3 = EdgePanels.A;
                                edgePanels.getClass();
                                dialogInterface.dismiss();
                            }
                            edgePanels.w.k(false);
                            tk.c cVar3 = edgePanels.w;
                            long jCurrentTimeMillis = System.currentTimeMillis();
                            cVar3.getClass();
                            Bundle bundle2 = new Bundle();
                            bundle2.putLong("time", jCurrentTimeMillis);
                            cVar3.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "updateTime", (String) null, bundle2);
                            break;
                    }
                }
            });
            message3.setOnDismissListener(new DialogInterface.OnDismissListener(this) { // from class: qj.b

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ EdgePanels f20944h;

                {
                    this.f20944h = this;
                }

                @Override // android.content.DialogInterface.OnDismissListener
                public final void onDismiss(DialogInterface dialogInterface) {
                    int i14 = i6;
                    EdgePanels edgePanels = this.f20944h;
                    switch (i14) {
                        case 0:
                            edgePanels.f7860v = null;
                            break;
                        default:
                            edgePanels.f7859u = null;
                            break;
                    }
                }
            });
            AlertDialog alertDialogCreate3 = message3.create();
            this.f7859u = alertDialogCreate3;
            alertDialogCreate3.show();
        }
        getContentResolver().call(SALoggingConstants.SA_LOGGING_CONTENT_URI, SALoggingConstants.UPDATE_STATUS_LOGGING_ITEM, (String) null, (Bundle) null);
        hi.a.a0(this);
        hi.a.f(this, getWindow());
    }

    @Override // android.app.Activity
    public final boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.settings_edge_menu, menu);
        return true;
    }

    @Override // androidx.appcompat.app.a, androidx.fragment.app.d0, android.app.Activity
    public final void onDestroy() {
        l lVar;
        RecyclerView recyclerView = this.f7846h;
        if (recyclerView != null) {
            recyclerView.removeAllViewsInLayout();
        }
        if (this.f7855q && this.f7848j && (lVar = this.f7850l) != null && lVar.hasMessages(-1)) {
            this.f7850l.removeMessages(-1);
            getBaseContext().getContentResolver().call(CocktailBarUiControllerProvider.f8063i, "openCocktailPanel", (String) null, (Bundle) null);
        }
        this.f7858t = 4;
        this.f7859u = null;
        this.f7860v = null;
        B = null;
        ((LruCache) this.f7845e.f23230i.f21244h).evictAll();
        super.onDestroy();
    }

    @Override // android.view.View.OnKeyListener
    public final boolean onKey(View view, int i6, KeyEvent keyEvent) {
        if (i6 == 66 && 1 == keyEvent.getAction()) {
            j(((Integer) ((View) view.getParent()).getTag()).intValue());
            view.playSoundEffect(0);
        }
        return false;
    }

    @Override // androidx.appcompat.app.a, android.app.Activity, android.view.KeyEvent.Callback
    public final boolean onKeyDown(int i6, KeyEvent keyEvent) {
        if (i6 != 34 || !keyEvent.isCtrlPressed()) {
            return super.onKeyDown(i6, keyEvent);
        }
        i();
        return true;
    }

    @Override // android.view.View.OnLongClickListener
    public final boolean onLongClick(View view) {
        Log.i("Edge.EdgePanels", "onLongClick");
        hi.a.t0(this, new Intent(this, (Class<?>) ReorderPanels.class), 10);
        return false;
    }

    @Override // android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        int itemId = menuItem.getItemId();
        if (itemId == 16908332) {
            k.O(getBaseContext(), SALoggingId.EdgePanelsSettings.SCREEN_ID, SALoggingId.Common.NAVIGATE_UP);
            if (this.f7855q) {
                Intent intent = new Intent(this, (Class<?>) EdgeScreenSettingsMain.class);
                intent.addFlags(67108864);
                intent.putExtra("FromPanel", true);
                intent.putExtra("from_class", getClass().getSimpleName());
                hi.a.s0(this, intent);
                finish();
            } else {
                Intent intentG = s.G(this);
                if (intentG == null) {
                    throw new IllegalArgumentException("Activity " + getClass().getSimpleName() + " does not have a parent activity name specified. (Did you forget to add the android.support.PARENT_ACTIVITY <meta-data>  element in your manifest?)");
                }
                o.b(this, intentG);
            }
        } else if (itemId == R.id.search_panel) {
            i();
        } else if (itemId == R.id.reorder) {
            hi.a.t0(this, new Intent(this, (Class<?>) ReorderPanels.class), 10);
        } else if (itemId == R.id.uninstall) {
            hi.a.t0(this, new Intent(this, (Class<?>) UninstallPanels.class), 11);
        } else if (itemId == R.id.hide_on_lock_screen) {
            hi.a.s0(this, new Intent(this, (Class<?>) HideContentOnLockScreen.class));
        }
        return true;
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onPause() {
        Log.i("Edge.EdgePanels", "onPause");
        if (this.f7856r != null) {
            ((LauncherApps) getSystemService("launcherapps")).unregisterCallback(this.f7856r);
            this.f7856r = null;
        }
        this.f7862y = tm.a.I(getBaseContext(), 2);
        super.onPause();
        this.f7858t = 3;
    }

    @Override // android.app.Activity
    public final boolean onPrepareOptionsMenu(Menu menu) {
        this.f7851m = menu.findItem(R.id.search_panel);
        this.f7852n = menu.findItem(R.id.reorder);
        this.f7853o = menu.findItem(R.id.uninstall);
        this.f7854p = menu.findItem(R.id.hide_on_lock_screen);
        this.f7851m.setTooltipText(getString(R.string.search));
        l();
        k(this.f7848j);
        return super.onPrepareOptionsMenu(menu);
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0095  */
    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onResume() {
        boolean z2;
        super.onResume();
        boolean z3 = false;
        int i6 = 1;
        if (y.i(this)) {
            Toast.makeText(this, getString(R.string.can_not_use_in_dex, getString(R.string.edge_panels_label)), 0).show();
            finish();
            return;
        }
        this.f7848j = zn.a.I(getBaseContext());
        if (!hi.a.q0(this) || !(z2 = this.f7848j)) {
            Toast.makeText(this, getString(R.string.menu_not_available), 0).show();
            finish();
            return;
        }
        this.f7845e.f23231j = z2;
        if (this.f7858t != 1) {
            tm.a.k0(getBaseContext());
            ArrayList arrayListI = tm.a.I(getBaseContext(), 2);
            if (h()) {
                m();
            } else {
                if (this.f7862y.size() != arrayListI.size()) {
                    z3 = true;
                    break;
                }
                for (int i10 = 0; i10 < this.f7862y.size(); i10++) {
                    if (!TextUtils.equals(((b) this.f7862y.get(i10)).a(), ((b) arrayListI.get(i10)).a())) {
                        z3 = true;
                        break;
                    }
                }
                if (z3) {
                    m();
                }
            }
        }
        l();
        k(this.f7848j);
        this.f7849k.setMaxWidth((int) getResources().getFraction(R.fraction.settings_contained_button_max_width_percent, hi.a.J(this).widthPixels, 1));
        this.f7845e.notifyDataSetChanged();
        if (this.f7856r == null) {
            this.f7856r = new h(i6, this);
            ((LauncherApps) getSystemService("launcherapps")).registerCallback(this.f7856r);
        }
        this.f7858t = 2;
        if (this.f7855q) {
            Context baseContext = getBaseContext();
            Bundle bundle = new Bundle();
            bundle.putString(SALoggingConstants.EVENT_ID, SALoggingId.EdgeScreenSettings.EDGE_PANELS_ENTER);
            bundle.putString("detail", "1");
            baseContext.getContentResolver().call(SALoggingConstants.SA_LOGGING_CONTENT_URI, SALoggingConstants.SEND_EVENT_LOG_WITHOUT_SI, (String) null, bundle);
            SALoggingUtils.printSALog(baseContext, null, SALoggingId.EdgeScreenSettings.EDGE_PANELS_ENTER, "1", null);
        } else {
            k.Q(getBaseContext(), SALoggingId.EdgeScreenSettings.SCREEN_ID, SALoggingId.EdgeScreenSettings.EDGE_PANELS_ENTER, "2");
        }
        k.R(getApplicationContext(), SALoggingId.EdgePanelsSettings.SCREEN_ID);
    }

    @Override // androidx.activity.i, n0.m, android.app.Activity
    public final void onSaveInstanceState(Bundle bundle) {
        bundle.putInt("activity_state", 5);
        super.onSaveInstanceState(bundle);
    }
}
