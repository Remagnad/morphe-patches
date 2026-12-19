package com.samsung.app.honeyspace.edge.cocktailsettings.fragment;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.appcompat.widget.l4;
import androidx.fragment.app.Fragment;
import com.sec.android.app.launcher.R;
import o9.a;
import rj.b;
import tk.c;
import w6.f;

/* JADX INFO: loaded from: classes2.dex */
public class AboutEdgeScreenFragment extends Fragment {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final /* synthetic */ int f7924t = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Context f7925e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Activity f7926h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public TextView f7927i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Button f7928j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public View f7929k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ProgressBar f7930l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public c f7931m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f7932n = 1;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f7933o = false;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f7934p = false;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f7935q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f7936r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public l4 f7937s;

    public final void k(boolean z2) {
        if (z2) {
            this.f7927i.setVisibility(0);
            if (this.f7931m.g() && this.f7932n == 0) {
                this.f7928j.setVisibility(0);
                this.f7929k.setVisibility(0);
                this.f7928j.setText(getString(R.string.settings_update));
                this.f7927i.setText(getString(R.string.settings_new_version_available));
            } else if (this.f7932n == 1) {
                this.f7928j.setVisibility(4);
                this.f7929k.setVisibility(4);
                this.f7927i.setText(getString(R.string.settings_the_latest_version_installed));
            } else {
                this.f7928j.setVisibility(0);
                this.f7929k.setVisibility(0);
                this.f7928j.setText(getString(R.string.settings_retry));
                this.f7927i.setText(getString(R.string.settings_no_network_connection_desc));
                if (this.f7933o) {
                    AlertDialog.Builder message = new AlertDialog.Builder(getContext()).setTitle(getResources().getString(R.string.settings_no_network_popup_title)).setMessage(R.string.settings_no_network_popup_description);
                    message.setPositiveButton(R.string.settings_retry, new b(this, 0));
                    message.setNegativeButton(R.string.settings_update_later, new a(3));
                    message.create().show();
                    this.f7933o = false;
                }
            }
        } else {
            this.f7927i.setVisibility(0);
            this.f7928j.setVisibility(0);
            this.f7929k.setVisibility(0);
            this.f7928j.setText(getString(R.string.settings_retry));
            this.f7927i.setText(getString(R.string.settings_no_network_permisseion));
        }
        this.f7929k.setOnClickListener(new rj.a(this, 0));
    }

    public final void l() {
        Log.i("Edge.AboutEdgeScreenFragment", "requestCheckUpdateDependsOnRegion()");
        if (!xj.a.f25716b || this.f7931m.c()) {
            Log.i("Edge.AboutEdgeScreenFragment", "checkUpdateAvailable");
            this.f7932n = 1;
            this.f7931m.l(new f(9, this));
        } else if (this.f7934p) {
            this.f7934p = false;
            this.f7930l.setVisibility(8);
            o();
        } else {
            AlertDialog alertDialogZ = k9.c.Z(this.f7925e, new r6.c(7, this));
            if (alertDialogZ == null || alertDialogZ.isShowing()) {
                return;
            }
            alertDialogZ.show();
        }
    }

    public final void m() {
        AlertDialog.Builder message = new AlertDialog.Builder(getContext()).setTitle(getResources().getString(R.string.settings_update_popup_title, getResources().getString(R.string.settings_edge_panels))).setMessage(R.string.settings_new_version_popup_description);
        message.setPositiveButton(R.string.settings_update, new b(this, 1));
        message.setNegativeButton(R.string.settings_update_later, new a(4));
        message.create().show();
    }

    public final void n() {
        this.f7927i.setVisibility(8);
        this.f7928j.setVisibility(8);
        this.f7929k.setVisibility(8);
        this.f7930l.setVisibility(0);
    }

    public final void o() {
        if (isAdded()) {
            if (xj.a.f25716b) {
                k(this.f7931m.c());
            } else {
                k(true);
            }
        }
    }

    @Override // androidx.fragment.app.Fragment
    public final void onAttach(Context context) {
        super.onAttach(context);
        this.f7925e = context;
        if (context instanceof Activity) {
            this.f7926h = (Activity) context;
        }
    }

    @Override // androidx.fragment.app.Fragment
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.f7931m = new c(this.f7925e);
        this.f7935q = true;
    }

    @Override // androidx.fragment.app.Fragment
    public final View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        String str;
        View viewInflate = layoutInflater.inflate(R.layout.settings_check_update, viewGroup, false);
        this.f7927i = (TextView) viewInflate.findViewById(R.id.description);
        this.f7928j = (Button) viewInflate.findViewById(R.id.check_update);
        this.f7929k = viewInflate.findViewById(R.id.check_update_container);
        this.f7930l = (ProgressBar) viewInflate.findViewById(R.id.update_progress_bar);
        viewInflate.findViewById(R.id.app_name).setOnClickListener(new rj.a(this, 1));
        viewInflate.findViewById(R.id.open_source_license_container).setOnClickListener(new rj.a(this, 2));
        TextView textView = (TextView) viewInflate.findViewById(R.id.version_info);
        Object[] objArr = new Object[1];
        Context context = this.f7925e;
        try {
            str = context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionName;
        } catch (PackageManager.NameNotFoundException e3) {
            Log.e("Edge.PackageUtils", e3.getMessage(), e3);
            str = "";
        }
        objArr[0] = str;
        textView.setText(getString(R.string.settings_version, objArr));
        this.f7926h.getWindow().getDecorView().semSetRoundedCorners(0);
        return viewInflate;
    }

    @Override // androidx.fragment.app.Fragment
    public final void onDestroy() {
        c cVar = this.f7931m;
        if (cVar != null) {
            cVar.a();
            this.f7931m.m();
        }
        super.onDestroy();
    }

    @Override // androidx.fragment.app.Fragment
    public final void onDetach() {
        this.f7926h = null;
        this.f7925e = null;
        super.onDetach();
    }

    @Override // androidx.fragment.app.Fragment
    public final void onResume() {
        super.onResume();
        this.f7934p = true;
        this.f7936r = 0;
        if (this.f7937s == null) {
            this.f7937s = new l4(1, this);
            this.f7926h.getWindow().getDecorView().getViewTreeObserver().addOnGlobalLayoutListener(this.f7937s);
        }
        if (xj.a.f25718d) {
            this.f7927i.setVisibility(8);
            this.f7928j.setVisibility(8);
            this.f7929k.setVisibility(8);
            this.f7930l.setVisibility(8);
            return;
        }
        if (this.f7935q) {
            n();
            this.f7935q = false;
        }
        l();
        this.f7933o = false;
    }
}
