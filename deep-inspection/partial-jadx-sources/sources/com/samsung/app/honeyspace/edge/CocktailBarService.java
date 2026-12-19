package com.samsung.app.honeyspace.edge;

import ai.c;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.database.Cursor;
import android.os.AsyncTask;
import android.os.Binder;
import android.os.Process;
import android.provider.Settings;
import android.util.Log;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.WindowManager;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.samsung.android.app.SemUiSupportService;
import com.samsung.app.honeyspace.edge.controller.CocktailBarUiController;
import com.sec.android.app.launcher.R;
import f.l;
import hi.a;
import hk.b0;
import hk.f;
import hk.j;
import hk.p;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import yk.b;

/* JADX INFO: loaded from: classes2.dex */
public class CocktailBarService extends SemUiSupportService {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final boolean f7674p = a.P0();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public CocktailBarUiController f7675e;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public c f7677i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public c f7678j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public c f7679k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public c f7680l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public l f7681m;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public b f7683o;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Binder f7676h = new Binder();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f7682n = false;

    public final void a(boolean z2) {
        try {
            if (zn.a.f26465q == null) {
                zn.a.f26465q = new bk.b(0);
            }
            zn.a.f26465q.e(this.f7676h, Process.myPid(), z2);
        } catch (Exception e3) {
            Log.e("Edge.CocktailBarService", "cant set to foreground" + e3.getMessage(), e3);
        }
    }

    public final WindowManager.LayoutParams createLayoutParams() {
        Log.i("Edge.CocktailBarService", "createLayoutParams");
        f.b().c(getContext().createWindowContext(zn.a.D().f11237e, null));
        return a.B(getContext(), getClass().getName());
    }

    public final boolean dispatchGenericMotionEvent(MotionEvent motionEvent) {
        if (f7674p) {
            Log.i("Edge.CocktailBarService", "dispatchGenericMotionEvent=" + motionEvent);
        }
        CocktailBarUiController cocktailBarUiController = this.f7675e;
        if (cocktailBarUiController == null || !cocktailBarUiController.dispatchGenericMotionEvent(motionEvent)) {
            return super.dispatchGenericMotionEvent(motionEvent);
        }
        return true;
    }

    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        if (f7674p) {
            Log.i("Edge.CocktailBarService", "dispatchKeyEvent=" + keyEvent);
        }
        CocktailBarUiController cocktailBarUiController = this.f7675e;
        if (cocktailBarUiController == null || !cocktailBarUiController.dispatchKeyEvent(keyEvent)) {
            return super.dispatchKeyEvent(keyEvent);
        }
        return true;
    }

    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (f7674p && motionEvent.getActionMasked() != 2) {
            Log.i("Edge.CocktailBarService", "dispatchTouchEvent=" + motionEvent);
        }
        if (motionEvent.getActionMasked() == 0) {
            this.f7682n = false;
        }
        CocktailBarUiController cocktailBarUiController = this.f7675e;
        if (cocktailBarUiController == null) {
            return super.dispatchTouchEvent(motionEvent);
        }
        if (!cocktailBarUiController.dispatchTouchEvent(motionEvent)) {
            return this.f7675e.dispatchTouchToChildContainer(motionEvent);
        }
        if (!this.f7682n) {
            this.f7682n = true;
            motionEvent.setAction(3);
            this.f7675e.dispatchTouchToChildContainer(motionEvent);
        }
        return true;
    }

    public final void dump(FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        CocktailBarUiController cocktailBarUiController = this.f7675e;
        if (cocktailBarUiController != null) {
            cocktailBarUiController.dump(printWriter);
        }
        super.dump(fileDescriptor, printWriter, strArr);
    }

    public final void onConfigurationChanged(Configuration configuration) {
        CocktailBarUiController cocktailBarUiController;
        super.onConfigurationChanged(configuration);
        if (j.j(getContext()) || (cocktailBarUiController = this.f7675e) == null) {
            return;
        }
        cocktailBarUiController.callOnConfigurationChanged(configuration);
    }

    /* JADX WARN: Code duplicated, block: B:33:0x00b7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:34:0x00b9  */
    /* JADX WARN: Multi-variable type inference failed */
    public final void onCreate() {
        int i6;
        if (!xj.a.f25722h) {
            stopSelf();
            return;
        }
        if (!a.o0(this)) {
            oc.a aVarR = oc.a.r();
            Context context = getContext();
            aVarR.getClass();
            oc.a.C(context, "Edge.CocktailBarService", "onCreate : current is not runnable user");
            return;
        }
        Log.i("Edge.CocktailBarService", "onCreate");
        super.onCreate();
        if (xj.a.f25737x) {
            b0 b0Var = new b0(getMainLooper());
            b0Var.b();
            b0Var.a();
        }
        Context contextCreateWindowContext = getContext().createWindowContext(zn.a.D().f11237e, null);
        contextCreateWindowContext.setTheme(R.style.SettingsTheme);
        int i10 = 0;
        int i11 = 1;
        if (!getContext().getSharedPreferences("cocktailbar_shared_prefs", 0).getBoolean("setting_migrated", false)) {
            if (this.f7683o == null) {
                b bVar = new b(getContext());
                this.f7683o = bVar;
                bVar.f26174b = new n0.f(12, this);
            }
            b bVar2 = this.f7683o;
            Context context2 = getContext();
            bVar2.getClass();
            Cursor cursorQuery = context2.getContentResolver().query(b.f26171j, null, null, null, null);
            if (cursorQuery != null) {
                try {
                    if (cursorQuery.getCount() == 0 || !cursorQuery.moveToFirst()) {
                        if (cursorQuery != null) {
                            cursorQuery.close();
                        }
                        i6 = -1;
                    } else {
                        i6 = cursorQuery.getInt(0);
                        cursorQuery.close();
                    }
                } catch (Throwable th2) {
                    try {
                        cursorQuery.close();
                    } catch (Throwable th3) {
                        th2.addSuppressed(th3);
                    }
                    throw th2;
                }
            } else {
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
                i6 = -1;
            }
            if (i6 != -1) {
                k9.c.G0(context2, i6 == 1);
            }
            this.f7683o.executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, new Void[0]);
            j.m(getContext()).apply();
        }
        this.f7681m = new l(this);
        k9.c.k0(contextCreateWindowContext);
        k9.c.j0(contextCreateWindowContext);
        p.a(contextCreateWindowContext);
        j.r(zn.a.M(getContext()));
        CocktailBarUiController cocktailBarUiController = new CocktailBarUiController(contextCreateWindowContext);
        this.f7675e = cocktailBarUiController;
        k9.a.r0(cocktailBarUiController);
        oc.a aVarR2 = oc.a.r();
        Context context3 = getContext();
        aVarR2.getClass();
        oc.a.C(context3, "Edge.CocktailBarService", "onCreate : setServiceForeGround true");
        a(true);
        this.f7675e.setWindow(getWindow());
        this.f7675e.callOnCreate();
        if (this.f7677i == null) {
            this.f7677i = new c(this, this.f7675e.getHandler(), i10);
            getContentResolver().registerContentObserver(Settings.Secure.getUriFor("edge_enable"), false, this.f7677i);
        }
        if (this.f7678j == null) {
            this.f7678j = new c(this, this.f7675e.getHandler(), i11);
            getContentResolver().registerContentObserver(Settings.System.getUriFor("easy_mode_switch"), false, this.f7678j);
        }
        if (this.f7679k == null) {
            this.f7679k = new c(this, this.f7675e.getHandler(), 2);
            getContentResolver().registerContentObserver(Settings.System.getUriFor("new_dex"), false, this.f7679k);
        }
        if (this.f7680l == null) {
            this.f7680l = new c(this, this.f7675e.getHandler(), 3);
            getContentResolver().registerContentObserver(Settings.Secure.getUriFor(TaskbarUtil.SHOP_DEMO), false, this.f7680l);
        }
        j.n();
        j.o();
        j.s(contextCreateWindowContext, zn.a.L(getContext()));
        uh.a.W(getContext());
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void onDestroy() {
        if (!xj.a.f25722h) {
            stopSelf();
            return;
        }
        b bVar = this.f7683o;
        if (bVar != null) {
            bVar.cancel(true);
            this.f7683o.a();
            this.f7683o = null;
        }
        l lVar = this.f7681m;
        if (lVar != null) {
            lVar.removeMessages(1);
            this.f7681m = null;
        }
        oc.a aVarR = oc.a.r();
        Context context = getContext();
        aVarR.getClass();
        oc.a.C(context, "Edge.CocktailBarService", "onDestroy : setServiceForeGround false");
        a(false);
        CocktailBarUiController cocktailBarUiController = this.f7675e;
        if (cocktailBarUiController != null) {
            cocktailBarUiController.callOnDestroy();
            this.f7675e = null;
            k9.a.r0(null);
        }
        if (this.f7677i != null) {
            getContentResolver().unregisterContentObserver(this.f7677i);
            this.f7677i = null;
        }
        if (this.f7678j != null) {
            getContentResolver().unregisterContentObserver(this.f7678j);
            this.f7678j = null;
        }
        if (this.f7679k != null) {
            getContentResolver().unregisterContentObserver(this.f7679k);
            this.f7679k = null;
        }
        if (this.f7680l != null) {
            getContentResolver().unregisterContentObserver(this.f7680l);
            this.f7680l = null;
        }
        wk.a.b(this).b();
        tm.a.p0(tm.a.M(getContext()), getContext());
        wk.a.c(getContext()).getClass();
        wk.a.g();
        super.onDestroy();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final int onStartCommand(Intent intent, int i6, int i10) {
        if (!xj.a.f25722h) {
            stopSelf();
            return 2;
        }
        oc.a aVarR = oc.a.r();
        aVarR.getClass();
        oc.a.C(getContext(), "Edge.CocktailBarService", "onStartCommand: intent=" + intent + ",flags=" + i6 + ",starId=" + i10);
        if (j.k(getContext())) {
            a(false);
            stopForeground(true);
            stopSelf();
            return 2;
        }
        if (this.f7675e == null) {
            CocktailBarUiController cocktailBarUiController = new CocktailBarUiController(f.b().a());
            this.f7675e = cocktailBarUiController;
            k9.a.r0(cocktailBarUiController);
        }
        if (this.f7675e.getWindow() == null) {
            this.f7675e.setWindow(getWindow());
        }
        if (!this.f7675e.isMainWindowCreated()) {
            super.onStartCommand(intent, i6, i10);
            oc.a aVarR2 = oc.a.r();
            Context context = getContext();
            aVarR2.getClass();
            oc.a.C(context, "Edge.CocktailBarService", "onStartCommand : setServiceForeGround true");
            a(true);
        }
        int iCallOnStartCommand = this.f7675e.callOnStartCommand();
        this.f7675e.setMainWindowCreated(true);
        return iCallOnStartCommand;
    }

    public final void onTrimMemory(int i6) {
        super.onTrimMemory(i6);
        if (i6 == 15) {
            this.f7675e.onTrimMemory(getContext(), i6);
        }
    }
}
