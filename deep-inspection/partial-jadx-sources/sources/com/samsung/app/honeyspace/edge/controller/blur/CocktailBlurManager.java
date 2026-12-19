package com.samsung.app.honeyspace.edge.controller.blur;

import android.content.Context;
import android.database.ContentObserver;
import android.os.Handler;
import android.provider.Settings;
import android.util.Log;
import android.view.View;
import android.view.Window;
import cl.d;
import dl.c;
import hk.j;
import xj.a;

/* JADX INFO: loaded from: classes2.dex */
public class CocktailBlurManager {
    private static final float ALPHA_START_VALUE = 0.5f;
    public static final String TAG = "Edge.CocktailBlurManager";
    private static CocktailBlurManager sInstance;
    private final Context mContext;
    private BlurController mController;
    private View mFullBlurView;
    private View mFullDimView;
    private final ContentObserver mReduceTransparencyContentObserver = new ContentObserver(new Handler()) { // from class: com.samsung.app.honeyspace.edge.controller.blur.CocktailBlurManager.1
        @Override // android.database.ContentObserver
        public void onChange(boolean z2) {
            StringBuilder sb2 = new StringBuilder("onChange() ");
            sb2.append(Settings.System.getInt(CocktailBlurManager.this.mContext.getContentResolver(), "accessibility_reduce_transparency", 0) == 1);
            Log.i(CocktailBlurManager.TAG, sb2.toString());
            CocktailBlurManager cocktailBlurManager = CocktailBlurManager.this;
            cocktailBlurManager.initController(cocktailBlurManager.mContext);
        }
    };
    private Window mWindow;

    public CocktailBlurManager(Context context) {
        this.mContext = context;
        initController(context);
        registerReduceTransparencyObserver();
    }

    public static synchronized CocktailBlurManager getInstance(Context context) {
        if (sInstance == null) {
            sInstance = new CocktailBlurManager(context);
        }
        return sInstance;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void initController(Context context) {
        if (Settings.System.getInt(context.getContentResolver(), "accessibility_reduce_transparency", 0) == 1) {
            this.mController = new DimBlurController(context);
            return;
        }
        if (a.f25721g) {
            this.mController = new RealtimeBlurController(context);
        } else if (a.f25734t) {
            this.mController = new CapturedBlurController(context);
        } else {
            this.mController = new DimBlurController(context);
        }
    }

    private void registerReduceTransparencyObserver() {
        this.mContext.getContentResolver().registerContentObserver(Settings.System.getUriFor("accessibility_reduce_transparency"), false, this.mReduceTransparencyContentObserver);
    }

    private static synchronized void setInstance(CocktailBlurManager cocktailBlurManager) {
        sInstance = cocktailBlurManager;
    }

    private void unregisterReduceTransparencyObserver() {
        this.mContext.getContentResolver().unregisterContentObserver(this.mReduceTransparencyContentObserver);
    }

    public float getFullBlurAlpha() {
        if (isNullFullBlurDimView()) {
            return 0.0f;
        }
        return this.mFullBlurView.getAlpha();
    }

    public void initPartialBlurView(d dVar) {
        this.mController.initPartialBlurView(dVar);
    }

    public boolean isNullFullBlurDimView() {
        return this.mFullBlurView == null || this.mFullDimView == null;
    }

    public boolean isVisibleFullBlurBg() {
        return !isNullFullBlurDimView() && this.mFullBlurView.getVisibility() == 0;
    }

    public void onConfigurationChanged() {
        this.mController.onConfigurationChanged();
    }

    public void onDestroy() {
        unregisterReduceTransparencyObserver();
        setInstance(null);
    }

    public void onNightModeChanged() {
        this.mController.onNightModeChanged();
    }

    public void removeFullBlurBg() {
        if (isNullFullBlurDimView()) {
            return;
        }
        this.mController.removeFullBlurBg(this.mFullBlurView);
    }

    public void setFullBlurAlpha(float f10) {
        if (isNullFullBlurDimView()) {
            return;
        }
        this.mController.setFullBlurAlpha(this.mFullBlurView, this.mFullDimView, f10);
    }

    public void setFullBlurBg() {
        if (isNullFullBlurDimView()) {
            return;
        }
        this.mController.setFullBlurBg(this.mFullBlurView);
    }

    public void setFullBlurDimView(View view, View view2) {
        this.mFullBlurView = view;
        this.mFullDimView = view2;
    }

    public void setPartialBlurAlpha(d dVar, float f10) {
        this.mController.setPartialBlurAlpha(dVar, f10);
    }

    public void setPartialBlurBg(d dVar, boolean z2) {
        this.mController.setPartialBlurBg(dVar, z2);
    }

    public void setWindow(Window window) {
        this.mWindow = window;
    }

    public void updateBlurAlpha(float f10) {
        d dVarB;
        if (j.f13891d) {
            float f11 = f10 > 0.5f ? (f10 - 0.5f) / 0.5f : 0.0f;
            if (wk.a.e(this.mContext).k()) {
                setFullBlurAlpha(f11);
                return;
            }
            c cVar = wk.a.e(this.mContext).f25093d;
            if (cVar == null || (dVarB = cVar.b()) == null) {
                return;
            }
            getInstance(dVarB.getContext()).setPartialBlurAlpha(dVarB, f11);
        }
    }

    public void updateBlurBackground(boolean z2) {
        if (isNullFullBlurDimView()) {
            return;
        }
        this.mController.updateBlurBackground(this.mFullBlurView, this.mFullDimView, z2);
        if (z2) {
            if (wk.a.e(this.mContext).k()) {
                setFullBlurBg();
                hi.a.h1(this.mContext, this.mWindow, true);
            } else {
                wk.a.e(this.mContext).w(true);
                hi.a.h1(this.mContext, this.mWindow, false);
            }
        }
    }

    public void updateFullBlurBackground() {
        if (isNullFullBlurDimView()) {
            return;
        }
        this.mController.updateBlurBackground(this.mFullBlurView, this.mFullDimView, true);
        setFullBlurBg();
        hi.a.h1(this.mContext, this.mWindow, true);
    }
}
