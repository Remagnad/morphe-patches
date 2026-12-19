package com.sec.android.app.launcher.search.dex;

import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.graphics.Rect;
import android.os.IBinder;
import android.os.UserHandle;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Log;
import android.view.WindowManager;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.ServiceLifecycleDispatcher;
import cl.j;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.search.ui.honeypot.presentation.control.GestureControlView;
import com.honeyspace.search.ui.honeypot.presentation.input.InputViewModel;
import com.samsung.android.desktopmode.SemDesktopModeManager;
import com.samsung.android.desktopmode.SemDesktopModeState;
import com.samsung.android.emergencymode.SemEmergencyManager;
import com.sec.android.app.launcher.R;
import com.sec.android.app.launcher.search.dex.SearchService;
import dagger.hilt.android.AndroidEntryPoint;
import gi.k;
import h8.y2;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;
import javax.inject.Inject;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import pl.a;
import r9.n;
import tl.b;
import tl.d;
import y3.c;

/* JADX INFO: loaded from: classes2.dex */
@AndroidEntryPoint
public final class SearchService extends a implements LogTag, LifecycleOwner {

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final /* synthetic */ int f8190u = 0;

    @Inject
    public BackgroundManager backgroundManager;

    @Inject
    public CoroutineDispatcher dispatcher;

    @Inject
    public y2 honeySpaceManagerContainer;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f8191k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ServiceLifecycleDispatcher f8192l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Honey f8193m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public GestureControlView f8194n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public c f8195o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public WindowManager f8196p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final AtomicBoolean f8197q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final j f8198r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final d f8199s;

    @Inject
    public e9.d searchHoneyPotManager;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final b f8200t;

    /* JADX WARN: Type inference failed for: r0v6, types: [tl.b] */
    public SearchService() {
        super(1);
        this.f8191k = "SearchService";
        this.f8192l = new ServiceLifecycleDispatcher(this);
        this.f8197q = new AtomicBoolean(false);
        this.f8198r = new j(3, this);
        this.f8199s = new d(this);
        this.f8200t = new SemDesktopModeManager.DesktopModeListener() { // from class: tl.b
            public final void onDesktopModeStateChanged(SemDesktopModeState semDesktopModeState) {
                SearchService.c(this.f23316a, semDesktopModeState);
            }
        };
    }

    public static void c(SearchService searchService, SemDesktopModeState semDesktopModeState) {
        k.m(searchService, "this$0");
        Log.i(searchService.f8191k, "onDesktopModeStateChanged " + semDesktopModeState);
        if (semDesktopModeState != null) {
            int i6 = semDesktopModeState.enabled;
            if (i6 == 1 || i6 == 2) {
                searchService.stopUiSupportService();
            }
        }
    }

    public static final WindowManager.LayoutParams d(SearchService searchService, Context context) {
        int dimensionPixelOffset = context.getResources().getDimensionPixelOffset(R.dimen.dex_popup_width);
        int dimensionPixelOffset2 = context.getResources().getDimensionPixelOffset(R.dimen.dex_popup_height);
        int dimensionPixelOffset3 = context.getResources().getDimensionPixelOffset(R.dimen.dex_popup_margin_end);
        int dimensionPixelOffset4 = context.getResources().getDimensionPixelOffset(R.dimen.dex_popup_margin_bottom);
        Rect rectA = new tl.a(context).a();
        int iWidth = rectA.width();
        int iHeight = rectA.height();
        int i6 = iHeight - (dimensionPixelOffset4 * 2);
        if (dimensionPixelOffset2 > i6) {
            dimensionPixelOffset2 = i6;
        }
        WindowManager.LayoutParams layoutParamsCreateLayoutParams = super.createLayoutParams();
        k.l(layoutParamsCreateLayoutParams, "super.createLayoutParams()");
        layoutParamsCreateLayoutParams.height = dimensionPixelOffset2;
        layoutParamsCreateLayoutParams.width = dimensionPixelOffset;
        if (TextUtils.getLayoutDirectionFromLocale(Locale.getDefault()) != 1) {
            dimensionPixelOffset3 = (iWidth - dimensionPixelOffset) - dimensionPixelOffset3;
        }
        layoutParamsCreateLayoutParams.x = dimensionPixelOffset3;
        layoutParamsCreateLayoutParams.y = (iHeight - dimensionPixelOffset2) - dimensionPixelOffset4;
        layoutParamsCreateLayoutParams.type = 2038;
        layoutParamsCreateLayoutParams.gravity = 8388661;
        layoutParamsCreateLayoutParams.flags |= 32;
        layoutParamsCreateLayoutParams.setTitle("Finder/SearchService" + UserHandle.semGetMyUserId());
        return layoutParamsCreateLayoutParams;
    }

    public final WindowManager.LayoutParams createLayoutParams() {
        WindowManager.LayoutParams layoutParamsCreateLayoutParams = super.createLayoutParams();
        k.l(layoutParamsCreateLayoutParams, "super.createLayoutParams()");
        layoutParamsCreateLayoutParams.flags |= 8;
        layoutParamsCreateLayoutParams.width = 0;
        layoutParamsCreateLayoutParams.height = 0;
        return layoutParamsCreateLayoutParams;
    }

    @Override // androidx.lifecycle.LifecycleOwner
    public final Lifecycle getLifecycle() {
        Lifecycle lifecycle = this.f8192l.getLifecycle();
        k.l(lifecycle, "serviceLifecycleDispatcher.lifecycle");
        return lifecycle;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8191k;
    }

    public final IBinder onBind(Intent intent) {
        this.f8192l.onServicePreSuperOnBind();
        return super.onBind(intent);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void onConfigurationChanged(Configuration configuration) {
        k.m(configuration, "newConfig");
        super/*android.app.Service*/.onConfigurationChanged(configuration);
        LogTagBuildersKt.info(this, "onConfigurationChanged");
        n nVar = (n) this.f8193m;
        if (nVar != null) {
            nVar.configurationChanged(configuration, 0, false);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pl.a
    public final void onCreate() {
        int i6;
        LogTagBuildersKt.info(this, "onCreate");
        this.f8192l.onServicePreSuperOnCreate();
        super.onCreate();
        if (!SemEmergencyManager.isEmergencyMode(this)) {
            ContentResolver contentResolver = getContentResolver();
            k.l(contentResolver, "this.contentResolver");
            try {
                i6 = Settings.System.getInt(contentResolver, "minimal_battery_use", 0);
            } catch (Exception e3) {
                LogTagBuildersKt.errorInfo(this, "e : " + e3);
                i6 = 0;
            }
            if (!(i6 == 1)) {
                c cVar = new c(this);
                this.f8195o = cVar;
                cVar.e(this.f8200t);
                y2 y2Var = this.honeySpaceManagerContainer;
                if (y2Var == null) {
                    k.Z("honeySpaceManagerContainer");
                    throw null;
                }
                HoneySpaceManager honeySpaceManager$default = HoneySpaceUtility.DefaultImpls.getHoneySpaceManager$default(y2Var, 0, 1, null);
                z zVar = new z();
                zVar.f16619e = this;
                BuildersKt__BuildersKt.runBlocking$default(null, new tl.c(this, zVar, honeySpaceManager$default, null), 1, null);
                return;
            }
        }
        stopUiSupportService();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void onDestroy() {
        Log.i(this.f8191k, "onDestroy");
        n nVar = (n) this.f8193m;
        if (nVar != null) {
            nVar.preHide();
            nVar.hide();
            try {
                WindowManager windowManager = this.f8196p;
                if (windowManager != null) {
                    windowManager.removeView(nVar.getView());
                }
            } catch (IllegalArgumentException e3) {
                Log.e("SearchHoneyPot", "onDestroy : " + e3);
            }
            nVar.onDestroy();
        }
        c cVar = this.f8195o;
        if (cVar != null) {
            cVar.g(this.f8200t);
        }
        this.f8192l.onServicePreSuperOnDestroy();
        super/*android.app.Service*/.onDestroy();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void onStart(Intent intent, int i6) {
        this.f8192l.onServicePreSuperOnStart();
        super/*android.app.Service*/.onStart(intent, i6);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final int onStartCommand(Intent intent, int i6, int i10) {
        Honey honey;
        if (this.f8197q.getAndSet(true)) {
            stopUiSupportService();
            return 1;
        }
        String stringExtra = intent != null ? intent.getStringExtra("keyword") : null;
        if (stringExtra != null && (honey = this.f8193m) != null) {
            n nVar = (n) honey;
            InputViewModel inputViewModel = nVar.f21420q.f21437e.f276l;
            if (inputViewModel != null) {
                inputViewModel.f6347i.a(stringExtra);
            }
            nVar.f21412i.a(true);
        }
        Log.i(this.f8191k, "onStartCommand. intent - " + intent);
        this.f8192l.onServicePreSuperOnStart();
        return super/*android.app.Service*/.onStartCommand(intent, i6, i10);
    }

    public final void stopUiSupportService() {
        Log.i(this.f8191k, "stopUiSupportService");
        super.stopUiSupportService();
    }
}
