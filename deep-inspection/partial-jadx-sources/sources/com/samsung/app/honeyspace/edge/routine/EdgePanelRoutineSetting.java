package com.samsung.app.honeyspace.edge.routine;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Bundle;
import android.support.v4.media.e;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.Window;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.widget.s2;
import bi.n;
import ca.y;
import com.sec.android.app.launcher.R;
import hk.z;
import java.util.ArrayList;
import java.util.Iterator;
import p4.d;
import xk.a;
import xk.b;
import xk.c;

/* JADX INFO: loaded from: classes2.dex */
public class EdgePanelRoutineSetting extends Activity {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final /* synthetic */ int f8050r = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public c f8052h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ListView f8053i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public TextView f8054j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Toast f8055k;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Switch f8058n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public AlertDialog f8059o;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f8051e = new ArrayList();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f8056l = true;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f8057m = true;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final a f8060p = new a(this, 0);

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final s2 f8061q = new s2(this, 2);

    public final boolean a() {
        if (!this.f8057m) {
            return true;
        }
        if (this.f8051e.isEmpty()) {
            return false;
        }
        Iterator it = this.f8051e.iterator();
        while (it.hasNext()) {
            if (((b) it.next()).f25746j) {
                return true;
            }
        }
        return false;
    }

    public final void b(ArrayList arrayList) {
        if (arrayList.isEmpty() || this.f8051e == null) {
            return;
        }
        ArrayList arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            yj.b bVar = (yj.b) it.next();
            Iterator it2 = this.f8051e.iterator();
            while (it2.hasNext()) {
                if (TextUtils.equals(((b) it2.next()).f25743e, bVar.a())) {
                    bVar.f26159q = true;
                    arrayList2.add(new b(bVar));
                    it2.remove();
                }
            }
        }
        this.f8051e.addAll(0, arrayList2);
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        recreate();
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0023  */
    @Override // android.app.Activity
    public final void onCreate(Bundle bundle) {
        boolean z2;
        String string;
        super.onCreate(bundle);
        Intent intent = getIntent();
        int i6 = 3;
        if (intent == null) {
            z2 = false;
        } else {
            int intExtra = intent.getIntExtra("valid_state", 0);
            e.x("Valid state : ", intExtra, "Edge.EdgePanelRoutineSetting");
            if (intExtra == 0 || intExtra == 1) {
                z2 = false;
            } else {
                requestWindowFeature(1);
                if (intExtra != -4) {
                    string = intExtra != -3 ? "" : getString(R.string.routine_invalid_dialog_desc);
                } else {
                    string = getString(R.string.action_invalid_message_general_error);
                }
                AlertDialog.Builder message = new AlertDialog.Builder(this).setTitle(getString(R.string.routine_invalid_dialog_title)).setMessage(string);
                message.setPositiveButton(R.string.f8130ok, new y(i6, this));
                message.setOnDismissListener(new n(2, this));
                AlertDialog alertDialogCreate = message.create();
                this.f8059o = alertDialogCreate;
                alertDialogCreate.show();
                z2 = true;
            }
        }
        if (z2) {
            return;
        }
        getWindow().setGravity(80);
        setContentView(R.layout.edge_panel_routine_setting_layout);
        if (bundle != null) {
            this.f8057m = bundle.getBoolean("saved_enabled", true);
            this.f8056l = false;
            ArrayList parcelableArrayList = bundle.getParcelableArrayList("saved_list");
            if (parcelableArrayList != null) {
                this.f8051e = parcelableArrayList;
            }
        }
        this.f8053i = (ListView) findViewById(R.id.launch_apps_container);
        c cVar = new c(this, getBaseContext(), this.f8051e);
        this.f8052h = cVar;
        this.f8053i.setAdapter((ListAdapter) cVar);
        this.f8054j = (TextView) findViewById(R.id.btn_done);
        Switch r10 = (Switch) findViewById(R.id.routine_edge_panel_switch);
        this.f8058n = r10;
        r10.setOnCheckedChangeListener(new d(i6, this));
        String stringExtra = getIntent().getStringExtra("intent_params");
        if (stringExtra != null && !stringExtra.isEmpty() && this.f8056l) {
            boolean z3 = !TextUtils.equals(stringExtra.split(";")[0], "0");
            this.f8057m = z3;
            this.f8058n.setChecked(z3);
        }
        new z(this).execute(new Void[0]);
    }

    @Override // android.app.Activity
    public final void onDestroy() {
        super.onDestroy();
    }

    @Override // android.app.Activity
    public final void onResume() {
        double d3;
        super.onResume();
        Window window = getWindow();
        DisplayMetrics displayMetrics = new DisplayMetrics();
        window.getWindowManager().getDefaultDisplay().getMetrics(displayMetrics);
        int i6 = (int) (displayMetrics.widthPixels / displayMetrics.density);
        if (i6 < 479) {
            d3 = 1.0d;
        } else if (i6 > 479 && i6 <= 672) {
            d3 = 0.63d;
        } else if (i6 <= 672 || i6 > 985) {
            d3 = (i6 <= 985 || i6 > 1919) ? 0.25d : 0.35d;
        } else {
            d3 = 0.55d;
        }
        window.getAttributes().width = (int) (((double) window.getWindowManager().getDefaultDisplay().getWidth()) * d3);
    }

    @Override // android.app.Activity
    public final void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putBoolean("saved_enabled", this.f8057m);
        bundle.putParcelableArrayList("saved_list", this.f8051e);
    }
}
