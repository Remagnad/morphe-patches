package com.samsung.app.honeyspace.edge.cocktailsettings;

import android.content.Intent;
import android.content.res.Configuration;
import android.database.Cursor;
import android.os.Bundle;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import android.widget.Toast;
import androidx.appcompat.app.a;
import androidx.appcompat.widget.Toolbar;
import androidx.fragment.app.x0;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.appbar.CollapsingToolbarLayout;
import com.honeyspace.sdk.ComponentConstants;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.HandleSettingFragment;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.SeekBarPreference;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider;
import com.sec.android.app.launcher.R;
import f.b;
import gi.k;
import hk.y;
import n0.f;
import qj.e;
import y0.g;

/* JADX INFO: loaded from: classes2.dex */
public class HandleSettings extends a {
    public static final /* synthetic */ int F = 0;
    public float A;
    public String B;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HandleListLayout f7885e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public View f7886h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public HandleListLayout f7887i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public View f7888j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public RelativeLayout f7889k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f7890l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f7891m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f7892n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f7893o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f7894p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f7895q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f7896r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f7897s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f7898t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f7899u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f7900v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f7901x;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public float f7903z;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f7902y = false;
    public final g C = new g(this, Looper.getMainLooper(), 7);
    public final f D = new f(14, this);
    public final e E = new e(this);

    @Override // android.app.Activity, android.view.Window.Callback
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (this.f7885e.a(motionEvent) || this.f7887i.a(motionEvent)) {
            return false;
        }
        HandleSettingFragment handleSettingFragment = (HandleSettingFragment) getSupportFragmentManager().C(R.id.fragment_container);
        if (handleSettingFragment != null && handleSettingFragment.F != null && motionEvent.getAction() == 0 && !handleSettingFragment.F.o()) {
            SeekBarPreference seekBarPreference = handleSettingFragment.F;
            if (seekBarPreference.f7993i0 != null && !seekBarPreference.o()) {
                int[] iArr = new int[2];
                seekBarPreference.f7993i0.getLocationOnScreen(iArr);
                int i6 = iArr[0];
                int i10 = iArr[1];
                int width = seekBarPreference.f7993i0.getWidth();
                int height = seekBarPreference.f7993i0.getHeight();
                float rawX = motionEvent.getRawX();
                float rawY = motionEvent.getRawY();
                if (rawX >= i6 && rawX <= i6 + width && rawY >= i10 && rawY <= i10 + height) {
                    Toast toast = seekBarPreference.f7992h0;
                    if (toast != null) {
                        toast.cancel();
                    }
                    Toast toastMakeText = Toast.makeText(seekBarPreference.f2972e, R.string.settings_edge_panel_handle_pop_up, 0);
                    seekBarPreference.f7992h0 = toastMakeText;
                    toastMakeText.show();
                }
            }
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public final String h() {
        return " ActiveEdgeArea=" + this.f7893o + " handlePos(%)=" + this.f7903z + " handlePos(px)=" + this.f7892n + " handleSize(%)=" + this.A + " handleSize(px)=" + this.f7894p + " handleTransparency=" + this.f7895q + " handleWidth=" + this.w + " handleColor=" + this.f7896r + " handleLongPress=" + uh.a.t(this);
    }

    public final void i() {
        Intent intent = new Intent(this, (Class<?>) EdgeScreenSettingsMain.class);
        intent.putExtra("FromPanel", true);
        intent.putExtra("from_class", getClass().getSimpleName());
        intent.addFlags(67108864);
        startActivity(intent);
    }

    public final void j() {
        k0.f fVar = (k0.f) this.f7889k.getLayoutParams();
        ((ViewGroup.MarginLayoutParams) fVar).height = y.c(this);
        ((ViewGroup.MarginLayoutParams) fVar).topMargin = y.a(this);
        if (this.f7893o == 0) {
            this.f7885e.setVisibility(0);
            this.f7887i.setVisibility(8);
        } else {
            this.f7885e.setVisibility(8);
            this.f7887i.setVisibility(0);
        }
    }

    @Override // androidx.activity.i, android.app.Activity
    public final void onBackPressed() {
        super.onBackPressed();
        if (this.f7902y) {
            i();
        }
    }

    @Override // androidx.appcompat.app.a, androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        if (this.f7897s != isInMultiWindowMode()) {
            Message message = new Message();
            message.what = 0;
            message.obj = this;
            this.C.sendMessage(message);
        }
        if (this.f7900v != configuration.orientation) {
            hi.a.a0(this);
            j();
            if (this.f7893o == 0) {
                this.f7892n = this.f7885e.getHandlePos();
            } else {
                this.f7892n = this.f7887i.getHandlePos();
            }
            this.f7898t = y.n(this, uh.a.w(getBaseContext(), "largest"));
            this.f7899u = y.n(this, uh.a.w(getBaseContext(), "smallest"));
            this.f7892n = y.n(this, (this.f7892n * 100.0f) / y.d(this, this.f7900v));
            int iN = y.n(this, (this.f7894p * 100.0f) / y.d(this, this.f7900v));
            this.f7894p = iN;
            this.f7885e.b(this.f7886h, 0, this.f7892n, this.f7895q, iN, this.w);
            this.f7887i.b(this.f7888j, 1, this.f7892n, this.f7895q, this.f7894p, this.w);
            this.f7900v = configuration.orientation;
        }
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        hi.a.d1(this);
        Intent intent = getIntent();
        if (intent != null) {
            this.B = intent.getStringExtra(ComponentConstants.SETTINGS_FRAGMENT_ARGS_KEY);
            this.f7902y = intent.getBooleanExtra("FromPanel", false);
            if ((intent.getFlags() & 268435456) == 0) {
                finish();
                Message message = new Message();
                message.what = 0;
                message.obj = this;
                this.C.sendMessage(message);
            }
        }
        setContentView(R.layout.settings_handle);
        setSupportActionBar((Toolbar) findViewById(R.id.toolbar));
        b supportActionBar = getSupportActionBar();
        if (supportActionBar != null) {
            supportActionBar.n(true);
        }
        ((AppBarLayout) findViewById(R.id.appBarLayout)).i(false, false, true);
        CollapsingToolbarLayout collapsingToolbarLayout = (CollapsingToolbarLayout) findViewById(R.id.collapsing_toolbar);
        collapsingToolbarLayout.setTitle(getString(R.string.settings_handle_title));
        collapsingToolbarLayout.setExpandedTitleColor(getColor(R.color.menu_icon_color));
        x0 supportFragmentManager = getSupportFragmentManager();
        supportFragmentManager.getClass();
        androidx.fragment.app.a aVar = new androidx.fragment.app.a(supportFragmentManager);
        HandleSettingFragment handleSettingFragment = new HandleSettingFragment();
        Bundle bundle2 = new Bundle(1);
        bundle2.putString("preferenceKey", this.B);
        handleSettingFragment.setArguments(bundle2);
        handleSettingFragment.A = this.E;
        aVar.d(handleSettingFragment, R.id.fragment_container);
        aVar.f2133f = 0;
        aVar.g();
        this.f7897s = isInMultiWindowMode();
        RelativeLayout relativeLayout = (RelativeLayout) findViewById(R.id.handle_root_layout);
        this.f7889k = relativeLayout;
        if (this.f7897s) {
            relativeLayout.setVisibility(8);
        } else {
            relativeLayout.setVisibility(0);
        }
        HandleListLayout handleListLayout = (HandleListLayout) findViewById(R.id.handle_left_layout);
        this.f7885e = handleListLayout;
        f fVar = this.D;
        handleListLayout.setHandlePosListener(fVar);
        View viewFindViewById = findViewById(R.id.handle_left);
        this.f7886h = viewFindViewById;
        hi.a.X0(1, viewFindViewById);
        HandleListLayout handleListLayout2 = (HandleListLayout) findViewById(R.id.handle_right_layout);
        this.f7887i = handleListLayout2;
        handleListLayout2.setHandlePosListener(fVar);
        View viewFindViewById2 = findViewById(R.id.handle_right);
        this.f7888j = viewFindViewById2;
        hi.a.X0(1, viewFindViewById2);
    }

    @Override // android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() != 16908332) {
            return true;
        }
        k.O(getBaseContext(), SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.Common.NAVIGATE_UP);
        if (this.f7902y) {
            i();
        }
        finish();
        return true;
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onPause() {
        Log.i("Edge.HandleSettings", "onPause:" + h());
        super.onPause();
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00c1 A[DONT_INVERT] */
    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onResume() {
        super.onResume();
        if (y.i(this)) {
            finish();
            return;
        }
        int i6 = 0;
        if (!hi.a.q0(this) || !zn.a.I(getBaseContext())) {
            Toast.makeText(this, getString(R.string.menu_not_available), 0).show();
            finish();
            return;
        }
        boolean zIsInMultiWindowMode = isInMultiWindowMode();
        this.f7897s = zIsInMultiWindowMode;
        if (zIsInMultiWindowMode) {
            findViewById(R.id.pref_text).setVisibility(0);
            this.f7889k.setVisibility(8);
        } else {
            findViewById(R.id.pref_text).setVisibility(8);
            this.f7889k.setVisibility(0);
        }
        this.f7900v = getBaseContext().getResources().getConfiguration().orientation;
        float fW = uh.a.w(getBaseContext(), "smallest");
        this.f7898t = y.n(this, uh.a.w(getBaseContext(), "largest"));
        this.f7899u = y.n(this, fW);
        this.f7892n = y.n(this, uh.a.u(getBaseContext()));
        this.f7894p = y.n(this, uh.a.v(getBaseContext()));
        Cursor cursorQuery = getBaseContext().getContentResolver().query(EdgeSettingProvider.f8069j, null, null, null, null);
        if (cursorQuery != null) {
            try {
                if (cursorQuery.getCount() != 0 && cursorQuery.moveToFirst()) {
                    i6 = cursorQuery.getInt(0);
                } else if (cursorQuery != null) {
                }
                cursorQuery.close();
            } catch (Throwable th2) {
                try {
                    cursorQuery.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } else if (cursorQuery != null) {
            cursorQuery.close();
        }
        this.f7895q = i6;
        if (xj.a.f25719e) {
            int iR = uh.a.r(getBaseContext());
            this.f7896r = iR;
            this.f7885e.setHandleColor(iR);
            this.f7887i.setHandleColor(iR);
        }
        this.f7890l = this.f7892n;
        this.f7891m = this.f7894p;
        int iX = uh.a.x(getBaseContext());
        this.w = iX;
        this.f7901x = iX;
        this.f7903z = uh.a.u(getBaseContext());
        this.A = uh.a.v(getBaseContext());
        Log.i("Edge.HandleSettings", "onResume:" + h());
        k.R(getBaseContext(), SALoggingId.EdgeHandleSettings.SCREEN_ID);
        hi.a.a0(this);
    }
}
