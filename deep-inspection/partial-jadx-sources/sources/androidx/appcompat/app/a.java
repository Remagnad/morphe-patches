package androidx.appcompat.app;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Bundle;
import android.util.Log;
import android.view.ContextThemeWrapper;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import androidx.appcompat.widget.Toolbar;
import androidx.appcompat.widget.h2;
import androidx.appcompat.widget.v;
import androidx.appcompat.widget.w4;
import androidx.collection.d;
import androidx.fragment.app.d0;
import androidx.lifecycle.ViewTreeLifecycleOwner;
import androidx.lifecycle.ViewTreeViewModelStoreOwner;
import com.sec.android.app.launcher.R;
import f.b;
import f.c;
import f.c0;
import f.c1;
import f.l0;
import f.q;
import f.r;
import f.s;
import f.s0;
import f.w;
import f.x0;
import f.z;
import gi.k;
import j.f;
import java.util.ArrayList;
import n0.g;
import n0.t;
import n0.u;
import q0.o;
import u0.j;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends d0 implements s, t {
    private static final String DELEGATE_TAG = "androidx:appcompat";
    private w mDelegate;
    private Resources mResources;

    public a() {
        int i6 = 0;
        getSavedStateRegistry().c(DELEGATE_TAG, new q(i6, this));
        addOnContextAvailableListener(new r(this, i6));
    }

    private void c() {
        ViewTreeLifecycleOwner.set(getWindow().getDecorView(), this);
        ViewTreeViewModelStoreOwner.set(getWindow().getDecorView(), this);
        View decorView = getWindow().getDecorView();
        k.m(decorView, "<this>");
        decorView.setTag(R.id.view_tree_saved_state_registry_owner, this);
        k9.a.m0(getWindow().getDecorView(), this);
    }

    @Override // androidx.activity.i, android.app.Activity
    public void addContentView(View view, ViewGroup.LayoutParams layoutParams) {
        c();
        getDelegate().a(view, layoutParams);
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0190  */
    /* JADX WARN: Code duplicated, block: B:104:0x0194  */
    /* JADX WARN: Code duplicated, block: B:23:0x004b  */
    /* JADX WARN: Code duplicated, block: B:26:0x0057  */
    /* JADX WARN: Code duplicated, block: B:29:0x005d  */
    /* JADX WARN: Code duplicated, block: B:31:0x0086  */
    /* JADX WARN: Code duplicated, block: B:34:0x0095  */
    /* JADX WARN: Code duplicated, block: B:36:0x009d  */
    /* JADX WARN: Code duplicated, block: B:39:0x00a5  */
    /* JADX WARN: Code duplicated, block: B:42:0x00ad  */
    /* JADX WARN: Code duplicated, block: B:45:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:48:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:51:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:54:0x00d0  */
    /* JADX WARN: Code duplicated, block: B:57:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:60:0x00e0  */
    /* JADX WARN: Code duplicated, block: B:63:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:66:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:69:0x010a  */
    /* JADX WARN: Code duplicated, block: B:72:0x0119  */
    /* JADX WARN: Code duplicated, block: B:75:0x0128  */
    /* JADX WARN: Code duplicated, block: B:78:0x0137  */
    /* JADX WARN: Code duplicated, block: B:81:0x0146  */
    /* JADX WARN: Code duplicated, block: B:84:0x0155  */
    /* JADX WARN: Code duplicated, block: B:87:0x0160  */
    /* JADX WARN: Code duplicated, block: B:90:0x0168  */
    /* JADX WARN: Code duplicated, block: B:93:0x0170  */
    /* JADX WARN: Code duplicated, block: B:96:0x0178  */
    @Override // android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper
    public void attachBaseContext(Context context) {
        Configuration configuration;
        Configuration configuration2;
        f fVar;
        float f10;
        float f11;
        int i6;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        int i22;
        int i23;
        int i24;
        int i25;
        int i26;
        int i27;
        int i28;
        int i29;
        int i30;
        int i31;
        int i32;
        int i33;
        int i34;
        int i35;
        int i36;
        int i37;
        int i38;
        int i39;
        int i40;
        int i41;
        int i42;
        int i43;
        int i44;
        int i45;
        int i46;
        int i47;
        int i48;
        l0 l0Var = (l0) getDelegate();
        l0Var.U = true;
        int i49 = l0Var.Y;
        if (i49 == -100) {
            i49 = w.f10111h;
        }
        int iF = l0Var.F(context, i49);
        int i50 = 0;
        if (w.e(context) && w.e(context) && !w.f10113j) {
            w.f10110e.execute(new f.t(context, i50));
        }
        Configuration configuration3 = null;
        if (l0.f10029r0 && (context instanceof ContextThemeWrapper)) {
            try {
                ((ContextThemeWrapper) context).applyOverrideConfiguration(l0.w(context, iF, null, false));
            } catch (IllegalStateException unused) {
                if (context instanceof f) {
                    ((f) context).a(l0.w(context, iF, null, false));
                } else if (l0.f10028q0) {
                    Configuration configuration4 = new Configuration();
                    configuration4.uiMode = -1;
                    configuration4.fontScale = 0.0f;
                    configuration = context.createConfigurationContext(configuration4).getResources().getConfiguration();
                    configuration2 = context.getResources().getConfiguration();
                    configuration.uiMode = configuration2.uiMode;
                    if (!configuration.equals(configuration2)) {
                        configuration3 = new Configuration();
                        configuration3.fontScale = 0.0f;
                        if (configuration.diff(configuration2) != 0) {
                            f10 = configuration.fontScale;
                            f11 = configuration2.fontScale;
                            if (f10 != f11) {
                                configuration3.fontScale = f11;
                            }
                            i6 = configuration.mcc;
                            i10 = configuration2.mcc;
                            if (i6 != i10) {
                                configuration3.mcc = i10;
                            }
                            i11 = configuration.mnc;
                            i12 = configuration2.mnc;
                            if (i11 != i12) {
                                configuration3.mnc = i12;
                            }
                            c0.a(configuration, configuration2, configuration3);
                            i13 = configuration.touchscreen;
                            i14 = configuration2.touchscreen;
                            if (i13 != i14) {
                                configuration3.touchscreen = i14;
                            }
                            i15 = configuration.keyboard;
                            i16 = configuration2.keyboard;
                            if (i15 != i16) {
                                configuration3.keyboard = i16;
                            }
                            i17 = configuration.keyboardHidden;
                            i18 = configuration2.keyboardHidden;
                            if (i17 != i18) {
                                configuration3.keyboardHidden = i18;
                            }
                            i19 = configuration.navigation;
                            i20 = configuration2.navigation;
                            if (i19 != i20) {
                                configuration3.navigation = i20;
                            }
                            i21 = configuration.navigationHidden;
                            i22 = configuration2.navigationHidden;
                            if (i21 != i22) {
                                configuration3.navigationHidden = i22;
                            }
                            i23 = configuration.orientation;
                            i24 = configuration2.orientation;
                            if (i23 != i24) {
                                configuration3.orientation = i24;
                            }
                            i25 = configuration.screenLayout & 15;
                            i26 = configuration2.screenLayout & 15;
                            if (i25 != i26) {
                                configuration3.screenLayout |= i26;
                            }
                            i27 = configuration.screenLayout & 192;
                            i28 = configuration2.screenLayout & 192;
                            if (i27 != i28) {
                                configuration3.screenLayout |= i28;
                            }
                            i29 = configuration.screenLayout & 48;
                            i30 = configuration2.screenLayout & 48;
                            if (i29 != i30) {
                                configuration3.screenLayout |= i30;
                            }
                            i31 = configuration.screenLayout & 768;
                            i32 = configuration2.screenLayout & 768;
                            if (i31 != i32) {
                                configuration3.screenLayout |= i32;
                            }
                            i33 = configuration.colorMode & 3;
                            i34 = configuration2.colorMode & 3;
                            if (i33 != i34) {
                                configuration3.colorMode |= i34;
                            }
                            i35 = configuration.colorMode & 12;
                            i36 = configuration2.colorMode & 12;
                            if (i35 != i36) {
                                configuration3.colorMode |= i36;
                            }
                            i37 = configuration.uiMode & 15;
                            i38 = configuration2.uiMode & 15;
                            if (i37 != i38) {
                                configuration3.uiMode |= i38;
                            }
                            i39 = configuration.uiMode & 48;
                            i40 = configuration2.uiMode & 48;
                            if (i39 != i40) {
                                configuration3.uiMode |= i40;
                            }
                            i41 = configuration.screenWidthDp;
                            i42 = configuration2.screenWidthDp;
                            if (i41 != i42) {
                                configuration3.screenWidthDp = i42;
                            }
                            i43 = configuration.screenHeightDp;
                            i44 = configuration2.screenHeightDp;
                            if (i43 != i44) {
                                configuration3.screenHeightDp = i44;
                            }
                            i45 = configuration.smallestScreenWidthDp;
                            i46 = configuration2.smallestScreenWidthDp;
                            if (i45 != i46) {
                                configuration3.smallestScreenWidthDp = i46;
                            }
                            i47 = configuration.densityDpi;
                            i48 = configuration2.densityDpi;
                            if (i47 != i48) {
                                configuration3.densityDpi = i48;
                            }
                        }
                    }
                    Configuration configurationW = l0.w(context, iF, configuration3, true);
                    fVar = new f(context, 2132018070);
                    fVar.a(configurationW);
                    i50 = context.getTheme() == null ? 0 : 1;
                    if (i50 != 0) {
                        o.a(fVar.getTheme());
                    }
                    context = fVar;
                }
            }
        } else if (context instanceof f) {
            try {
                ((f) context).a(l0.w(context, iF, null, false));
            } catch (IllegalStateException unused2) {
                if (l0.f10028q0) {
                    Configuration configuration5 = new Configuration();
                    configuration5.uiMode = -1;
                    configuration5.fontScale = 0.0f;
                    configuration = context.createConfigurationContext(configuration5).getResources().getConfiguration();
                    configuration2 = context.getResources().getConfiguration();
                    configuration.uiMode = configuration2.uiMode;
                    if (!configuration.equals(configuration2)) {
                        configuration3 = new Configuration();
                        configuration3.fontScale = 0.0f;
                        if (configuration.diff(configuration2) != 0) {
                            f10 = configuration.fontScale;
                            f11 = configuration2.fontScale;
                            if (f10 != f11) {
                                configuration3.fontScale = f11;
                            }
                            i6 = configuration.mcc;
                            i10 = configuration2.mcc;
                            if (i6 != i10) {
                                configuration3.mcc = i10;
                            }
                            i11 = configuration.mnc;
                            i12 = configuration2.mnc;
                            if (i11 != i12) {
                                configuration3.mnc = i12;
                            }
                            c0.a(configuration, configuration2, configuration3);
                            i13 = configuration.touchscreen;
                            i14 = configuration2.touchscreen;
                            if (i13 != i14) {
                                configuration3.touchscreen = i14;
                            }
                            i15 = configuration.keyboard;
                            i16 = configuration2.keyboard;
                            if (i15 != i16) {
                                configuration3.keyboard = i16;
                            }
                            i17 = configuration.keyboardHidden;
                            i18 = configuration2.keyboardHidden;
                            if (i17 != i18) {
                                configuration3.keyboardHidden = i18;
                            }
                            i19 = configuration.navigation;
                            i20 = configuration2.navigation;
                            if (i19 != i20) {
                                configuration3.navigation = i20;
                            }
                            i21 = configuration.navigationHidden;
                            i22 = configuration2.navigationHidden;
                            if (i21 != i22) {
                                configuration3.navigationHidden = i22;
                            }
                            i23 = configuration.orientation;
                            i24 = configuration2.orientation;
                            if (i23 != i24) {
                                configuration3.orientation = i24;
                            }
                            i25 = configuration.screenLayout & 15;
                            i26 = configuration2.screenLayout & 15;
                            if (i25 != i26) {
                                configuration3.screenLayout |= i26;
                            }
                            i27 = configuration.screenLayout & 192;
                            i28 = configuration2.screenLayout & 192;
                            if (i27 != i28) {
                                configuration3.screenLayout |= i28;
                            }
                            i29 = configuration.screenLayout & 48;
                            i30 = configuration2.screenLayout & 48;
                            if (i29 != i30) {
                                configuration3.screenLayout |= i30;
                            }
                            i31 = configuration.screenLayout & 768;
                            i32 = configuration2.screenLayout & 768;
                            if (i31 != i32) {
                                configuration3.screenLayout |= i32;
                            }
                            i33 = configuration.colorMode & 3;
                            i34 = configuration2.colorMode & 3;
                            if (i33 != i34) {
                                configuration3.colorMode |= i34;
                            }
                            i35 = configuration.colorMode & 12;
                            i36 = configuration2.colorMode & 12;
                            if (i35 != i36) {
                                configuration3.colorMode |= i36;
                            }
                            i37 = configuration.uiMode & 15;
                            i38 = configuration2.uiMode & 15;
                            if (i37 != i38) {
                                configuration3.uiMode |= i38;
                            }
                            i39 = configuration.uiMode & 48;
                            i40 = configuration2.uiMode & 48;
                            if (i39 != i40) {
                                configuration3.uiMode |= i40;
                            }
                            i41 = configuration.screenWidthDp;
                            i42 = configuration2.screenWidthDp;
                            if (i41 != i42) {
                                configuration3.screenWidthDp = i42;
                            }
                            i43 = configuration.screenHeightDp;
                            i44 = configuration2.screenHeightDp;
                            if (i43 != i44) {
                                configuration3.screenHeightDp = i44;
                            }
                            i45 = configuration.smallestScreenWidthDp;
                            i46 = configuration2.smallestScreenWidthDp;
                            if (i45 != i46) {
                                configuration3.smallestScreenWidthDp = i46;
                            }
                            i47 = configuration.densityDpi;
                            i48 = configuration2.densityDpi;
                            if (i47 != i48) {
                                configuration3.densityDpi = i48;
                            }
                        }
                    }
                    Configuration configurationW2 = l0.w(context, iF, configuration3, true);
                    fVar = new f(context, 2132018070);
                    fVar.a(configurationW2);
                    try {
                        i50 = context.getTheme() == null ? 0 : 1;
                    } catch (NullPointerException unused3) {
                    }
                    if (i50 != 0) {
                        o.a(fVar.getTheme());
                    }
                    context = fVar;
                }
            }
        } else if (l0.f10028q0) {
            Configuration configuration6 = new Configuration();
            configuration6.uiMode = -1;
            configuration6.fontScale = 0.0f;
            configuration = context.createConfigurationContext(configuration6).getResources().getConfiguration();
            configuration2 = context.getResources().getConfiguration();
            configuration.uiMode = configuration2.uiMode;
            if (!configuration.equals(configuration2)) {
                configuration3 = new Configuration();
                configuration3.fontScale = 0.0f;
                if (configuration.diff(configuration2) != 0) {
                    f10 = configuration.fontScale;
                    f11 = configuration2.fontScale;
                    if (f10 != f11) {
                        configuration3.fontScale = f11;
                    }
                    i6 = configuration.mcc;
                    i10 = configuration2.mcc;
                    if (i6 != i10) {
                        configuration3.mcc = i10;
                    }
                    i11 = configuration.mnc;
                    i12 = configuration2.mnc;
                    if (i11 != i12) {
                        configuration3.mnc = i12;
                    }
                    c0.a(configuration, configuration2, configuration3);
                    i13 = configuration.touchscreen;
                    i14 = configuration2.touchscreen;
                    if (i13 != i14) {
                        configuration3.touchscreen = i14;
                    }
                    i15 = configuration.keyboard;
                    i16 = configuration2.keyboard;
                    if (i15 != i16) {
                        configuration3.keyboard = i16;
                    }
                    i17 = configuration.keyboardHidden;
                    i18 = configuration2.keyboardHidden;
                    if (i17 != i18) {
                        configuration3.keyboardHidden = i18;
                    }
                    i19 = configuration.navigation;
                    i20 = configuration2.navigation;
                    if (i19 != i20) {
                        configuration3.navigation = i20;
                    }
                    i21 = configuration.navigationHidden;
                    i22 = configuration2.navigationHidden;
                    if (i21 != i22) {
                        configuration3.navigationHidden = i22;
                    }
                    i23 = configuration.orientation;
                    i24 = configuration2.orientation;
                    if (i23 != i24) {
                        configuration3.orientation = i24;
                    }
                    i25 = configuration.screenLayout & 15;
                    i26 = configuration2.screenLayout & 15;
                    if (i25 != i26) {
                        configuration3.screenLayout |= i26;
                    }
                    i27 = configuration.screenLayout & 192;
                    i28 = configuration2.screenLayout & 192;
                    if (i27 != i28) {
                        configuration3.screenLayout |= i28;
                    }
                    i29 = configuration.screenLayout & 48;
                    i30 = configuration2.screenLayout & 48;
                    if (i29 != i30) {
                        configuration3.screenLayout |= i30;
                    }
                    i31 = configuration.screenLayout & 768;
                    i32 = configuration2.screenLayout & 768;
                    if (i31 != i32) {
                        configuration3.screenLayout |= i32;
                    }
                    i33 = configuration.colorMode & 3;
                    i34 = configuration2.colorMode & 3;
                    if (i33 != i34) {
                        configuration3.colorMode |= i34;
                    }
                    i35 = configuration.colorMode & 12;
                    i36 = configuration2.colorMode & 12;
                    if (i35 != i36) {
                        configuration3.colorMode |= i36;
                    }
                    i37 = configuration.uiMode & 15;
                    i38 = configuration2.uiMode & 15;
                    if (i37 != i38) {
                        configuration3.uiMode |= i38;
                    }
                    i39 = configuration.uiMode & 48;
                    i40 = configuration2.uiMode & 48;
                    if (i39 != i40) {
                        configuration3.uiMode |= i40;
                    }
                    i41 = configuration.screenWidthDp;
                    i42 = configuration2.screenWidthDp;
                    if (i41 != i42) {
                        configuration3.screenWidthDp = i42;
                    }
                    i43 = configuration.screenHeightDp;
                    i44 = configuration2.screenHeightDp;
                    if (i43 != i44) {
                        configuration3.screenHeightDp = i44;
                    }
                    i45 = configuration.smallestScreenWidthDp;
                    i46 = configuration2.smallestScreenWidthDp;
                    if (i45 != i46) {
                        configuration3.smallestScreenWidthDp = i46;
                    }
                    i47 = configuration.densityDpi;
                    i48 = configuration2.densityDpi;
                    if (i47 != i48) {
                        configuration3.densityDpi = i48;
                    }
                }
            }
            Configuration configurationW3 = l0.w(context, iF, configuration3, true);
            fVar = new f(context, 2132018070);
            fVar.a(configurationW3);
            i50 = context.getTheme() == null ? 0 : 1;
            if (i50 != 0) {
                o.a(fVar.getTheme());
            }
            context = fVar;
        }
        super.attachBaseContext(context);
    }

    @Override // android.app.Activity
    public void closeOptionsMenu() {
        b supportActionBar = getSupportActionBar();
        if (getWindow().hasFeature(0)) {
            if (supportActionBar == null || !supportActionBar.a()) {
                super.closeOptionsMenu();
            }
        }
    }

    @Override // n0.m, android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        int keyCode = keyEvent.getKeyCode();
        b supportActionBar = getSupportActionBar();
        if (keyCode == 82 && supportActionBar != null && supportActionBar.j(keyEvent)) {
            return true;
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.app.Activity
    public <T extends View> T findViewById(int i6) {
        l0 l0Var = (l0) getDelegate();
        l0Var.z();
        return (T) l0Var.f10045r.findViewById(i6);
    }

    public w getDelegate() {
        if (this.mDelegate == null) {
            s0 s0Var = w.f10110e;
            this.mDelegate = new l0(this, null, this, this);
        }
        return this.mDelegate;
    }

    public c getDrawerToggleDelegate() {
        l0 l0Var = (l0) getDelegate();
        l0Var.getClass();
        return new z(l0Var);
    }

    @Override // android.app.Activity
    public MenuInflater getMenuInflater() {
        l0 l0Var = (l0) getDelegate();
        if (l0Var.f10049v == null) {
            l0Var.E();
            b bVar = l0Var.f10048u;
            l0Var.f10049v = new j.k(bVar != null ? bVar.e() : l0Var.f10044q);
        }
        return l0Var.f10049v;
    }

    @Override // android.view.ContextThemeWrapper, android.content.ContextWrapper, android.content.Context
    public Resources getResources() {
        Resources resources = this.mResources;
        if (resources == null) {
            int i6 = w4.f1348a;
        }
        return resources == null ? super.getResources() : resources;
    }

    public b getSupportActionBar() {
        l0 l0Var = (l0) getDelegate();
        l0Var.E();
        return l0Var.f10048u;
    }

    @Override // n0.t
    public Intent getSupportParentActivityIntent() {
        return xn.s.G(this);
    }

    @Override // android.app.Activity
    public void invalidateOptionsMenu() {
        getDelegate().d();
    }

    @Override // androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        l0 l0Var = (l0) getDelegate();
        if (l0Var.L && l0Var.F) {
            l0Var.E();
            b bVar = l0Var.f10048u;
            if (bVar != null) {
                bVar.g();
            }
        }
        v vVarA = v.a();
        Context context = l0Var.f10044q;
        synchronized (vVarA) {
            h2 h2Var = vVarA.f1320a;
            synchronized (h2Var) {
                d dVar = (d) h2Var.f1058a.get(context);
                if (dVar != null) {
                    dVar.a();
                }
            }
        }
        l0Var.X = new Configuration(l0Var.f10044q.getResources().getConfiguration());
        l0Var.r(false, false);
        if (this.mResources != null) {
            this.mResources.updateConfiguration(super.getResources().getConfiguration(), super.getResources().getDisplayMetrics());
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onContentChanged() {
        onSupportContentChanged();
    }

    public void onCreateSupportNavigateUpTaskStack(u uVar) {
        uVar.getClass();
        Intent supportParentActivityIntent = getSupportParentActivityIntent();
        if (supportParentActivityIntent == null) {
            supportParentActivityIntent = xn.s.G(this);
        }
        if (supportParentActivityIntent != null) {
            ComponentName component = supportParentActivityIntent.getComponent();
            Context context = uVar.f17997h;
            if (component == null) {
                component = supportParentActivityIntent.resolveActivity(context.getPackageManager());
            }
            ArrayList arrayList = uVar.f17996e;
            int size = arrayList.size();
            try {
                for (Intent intentH = xn.s.H(context, component); intentH != null; intentH = xn.s.H(context, intentH.getComponent())) {
                    arrayList.add(size, intentH);
                }
                arrayList.add(supportParentActivityIntent);
            } catch (PackageManager.NameNotFoundException e3) {
                Log.e("TaskStackBuilder", "Bad ComponentName while traversing activity parent metadata");
                throw new IllegalArgumentException(e3);
            }
        }
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        getDelegate().g();
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i6, KeyEvent keyEvent) {
        return super.onKeyDown(i6, keyEvent);
    }

    public void onLocalesChanged(j jVar) {
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, android.app.Activity, android.view.Window.Callback
    public final boolean onMenuItemSelected(int i6, MenuItem menuItem) {
        if (super.onMenuItemSelected(i6, menuItem)) {
            return true;
        }
        b supportActionBar = getSupportActionBar();
        if (menuItem.getItemId() != 16908332 || supportActionBar == null || (supportActionBar.d() & 4) == 0) {
            return false;
        }
        return onSupportNavigateUp();
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean onMenuOpened(int i6, Menu menu) {
        return super.onMenuOpened(i6, menu);
    }

    public void onNightModeChanged(int i6) {
    }

    @Override // androidx.activity.i, android.app.Activity, android.view.Window.Callback
    public void onPanelClosed(int i6, Menu menu) {
        super.onPanelClosed(i6, menu);
    }

    @Override // android.app.Activity
    public void onPostCreate(Bundle bundle) {
        super.onPostCreate(bundle);
        ((l0) getDelegate()).z();
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public void onPostResume() {
        super.onPostResume();
        l0 l0Var = (l0) getDelegate();
        l0Var.E();
        b bVar = l0Var.f10048u;
        if (bVar != null) {
            bVar.s(true);
        }
    }

    public void onPrepareSupportNavigateUpTaskStack(u uVar) {
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public void onStart() {
        super.onStart();
        ((l0) getDelegate()).r(true, false);
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public void onStop() {
        super.onStop();
        getDelegate().i();
    }

    @Override // f.s
    public void onSupportActionModeFinished(j.c cVar) {
    }

    @Override // f.s
    public void onSupportActionModeStarted(j.c cVar) {
    }

    @Deprecated
    public void onSupportContentChanged() {
    }

    public boolean onSupportNavigateUp() {
        Intent supportParentActivityIntent = getSupportParentActivityIntent();
        if (supportParentActivityIntent == null) {
            return false;
        }
        if (!supportShouldUpRecreateTask(supportParentActivityIntent)) {
            supportNavigateUpTo(supportParentActivityIntent);
            return true;
        }
        u uVar = new u(this);
        onCreateSupportNavigateUpTaskStack(uVar);
        onPrepareSupportNavigateUpTaskStack(uVar);
        ArrayList arrayList = uVar.f17996e;
        if (arrayList.isEmpty()) {
            throw new IllegalStateException("No intents added to TaskStackBuilder; cannot startActivities");
        }
        Intent[] intentArr = (Intent[]) arrayList.toArray(new Intent[0]);
        intentArr[0] = new Intent(intentArr[0]).addFlags(268484608);
        Object obj = g.f17990a;
        o0.a.a(uVar.f17997h, intentArr, null);
        try {
            n0.a.a(this);
            return true;
        } catch (IllegalStateException unused) {
            finish();
            return true;
        }
    }

    @Override // android.app.Activity
    public void onTitleChanged(CharSequence charSequence, int i6) {
        super.onTitleChanged(charSequence, i6);
        getDelegate().p(charSequence);
    }

    @Override // f.s
    public j.c onWindowStartingSupportActionMode(j.b bVar) {
        return null;
    }

    @Override // android.app.Activity
    public void openOptionsMenu() {
        b supportActionBar = getSupportActionBar();
        if (getWindow().hasFeature(0)) {
            if (supportActionBar == null || !supportActionBar.k()) {
                super.openOptionsMenu();
            }
        }
    }

    @Override // androidx.activity.i, android.app.Activity
    public void setContentView(int i6) {
        c();
        getDelegate().m(i6);
    }

    public void setSupportActionBar(Toolbar toolbar) {
        l0 l0Var = (l0) getDelegate();
        if (l0Var.f10043p instanceof Activity) {
            l0Var.E();
            b bVar = l0Var.f10048u;
            if (bVar instanceof c1) {
                throw new IllegalStateException("This Activity already has an action bar supplied by the window decor. Do not request Window.FEATURE_SUPPORT_ACTION_BAR and set windowActionBar to false in your theme to use a Toolbar instead.");
            }
            l0Var.f10049v = null;
            if (bVar != null) {
                bVar.h();
            }
            l0Var.f10048u = null;
            if (toolbar != null) {
                Object obj = l0Var.f10043p;
                x0 x0Var = new x0(toolbar, obj instanceof Activity ? ((Activity) obj).getTitle() : l0Var.w, l0Var.f10046s);
                l0Var.f10048u = x0Var;
                l0Var.f10046s.f9963h = x0Var.f10125c;
                toolbar.setBackInvokedCallbackEnabled(true);
                Window window = l0Var.f10045r;
                if (window != null) {
                    window.setCallback(l0Var.f10046s);
                }
            } else {
                l0Var.f10046s.f9963h = null;
            }
            l0Var.d();
        }
    }

    @Deprecated
    public void setSupportProgress(int i6) {
    }

    @Deprecated
    public void setSupportProgressBarIndeterminate(boolean z2) {
    }

    @Deprecated
    public void setSupportProgressBarIndeterminateVisibility(boolean z2) {
    }

    @Deprecated
    public void setSupportProgressBarVisibility(boolean z2) {
    }

    @Override // android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper, android.content.Context
    public void setTheme(int i6) {
        super.setTheme(i6);
        ((l0) getDelegate()).Z = i6;
    }

    public j.c startSupportActionMode(j.b bVar) {
        return getDelegate().q(bVar);
    }

    public void supportInvalidateOptionsMenu() {
        getDelegate().d();
    }

    public void supportNavigateUpTo(Intent intent) {
        n0.o.b(this, intent);
    }

    public boolean supportRequestWindowFeature(int i6) {
        return getDelegate().l(i6);
    }

    public boolean supportShouldUpRecreateTask(Intent intent) {
        return n0.o.c(this, intent);
    }

    @Override // androidx.activity.i, android.app.Activity
    public void setContentView(View view) {
        c();
        getDelegate().n(view);
    }

    public a(int i6) {
        super(i6);
        int i10 = 0;
        getSavedStateRegistry().c(DELEGATE_TAG, new q(i10, this));
        addOnContextAvailableListener(new r(this, i10));
    }

    @Override // androidx.activity.i, android.app.Activity
    public void setContentView(View view, ViewGroup.LayoutParams layoutParams) {
        c();
        getDelegate().o(view, layoutParams);
    }
}
