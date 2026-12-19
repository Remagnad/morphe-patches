package com.samsung.app.honeyspace.edge.appsedge.app;

import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Message;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import dagger.hilt.android.AndroidEntryPoint;
import dagger.hilt.android.internal.managers.ServiceComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;
import dagger.hilt.internal.UnsafeCasts;
import gi.a;
import gi.k;
import gl.r;
import ie.c0;
import java.lang.reflect.InvocationTargetException;
import javax.inject.Inject;
import ki.c;
import li.b;
import li.d;
import mi.e;

/* JADX INFO: loaded from: classes2.dex */
@AndroidEntryPoint
public final class AppLauncherService extends Service implements LogTag, GeneratedComponentManagerHolder {

    @Inject
    public a appLauncher;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile ServiceComponentManager f7685e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f7686h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f7687i = false;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f7688j = "AppsEdge.AppLauncherService";

    @Override // android.app.Service
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final void onCreate() {
        if (!this.f7687i) {
            this.f7687i = true;
            bi.a aVar = (bi.a) generatedComponent();
            ((AppLauncherService) UnsafeCasts.unsafeCast(this)).appLauncher = (a) ((r) aVar).f12449a.Q1.get();
        }
        super.onCreate();
    }

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f7685e == null) {
            synchronized (this.f7686h) {
                if (this.f7685e == null) {
                    this.f7685e = new ServiceComponentManager(this);
                }
            }
        }
        return this.f7685e;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f7685e == null) {
            synchronized (this.f7686h) {
                if (this.f7685e == null) {
                    this.f7685e = new ServiceComponentManager(this);
                }
            }
        }
        return this.f7685e.generatedComponent();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7688j;
    }

    @Override // android.app.Service
    public final IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public final int onStartCommand(Intent intent, int i6, int i10) throws IllegalAccessException, InvocationTargetException {
        String action;
        Message messageA;
        LogTagBuildersKt.info(this, "onStartCommand() intent = " + intent);
        if (intent != null && (action = intent.getAction()) != null) {
            int iHashCode = action.hashCode();
            if (iHashCode != -598642324) {
                if (iHashCode == -193250768 && action.equals("com.samsung.app.honeyspace.edge.appsedge.action.LAUNCH_MULTI_ITEM")) {
                    a aVar = this.appLauncher;
                    if (aVar == null) {
                        k.Z("appLauncher");
                        throw null;
                    }
                    e eVar = aVar.f12229i;
                    eVar.getClass();
                    Context context = aVar.f12227e;
                    k.m(context, "context");
                    if (eVar.f17883a == null) {
                        eVar.f17883a = new mi.a(context);
                    }
                    mi.a aVar2 = eVar.f17883a;
                    k.j(aVar2);
                    boolean z2 = true;
                    Class<?>[] clsArr = {Context.class};
                    Object obj = aVar2.f17876i;
                    if (obj == null) {
                        k.Z("instance");
                        throw null;
                    }
                    Object objInvokeNormalMethod = aVar2.invokeNormalMethod(obj, "supportsMultiWindow", clsArr, aVar2.f17874e);
                    if (objInvokeNormalMethod == null ? false : ((Boolean) objInvokeNormalMethod).booleanValue()) {
                        String stringExtra = intent.getStringExtra("activity_launch_multi");
                        if (stringExtra != null && stringExtra.length() != 0) {
                            z2 = false;
                        }
                        if (z2) {
                            LogTagBuildersKt.info(aVar, "info is not valid");
                        } else {
                            boolean booleanExtra = intent.getBooleanExtra("isRecentItem", false);
                            b bVar = aVar.f12228h;
                            if (booleanExtra) {
                                Bundle extras = intent.getExtras();
                                bVar.getClass();
                                k.m(stringExtra, "info");
                                if (extras == null) {
                                    messageA = bVar.a(stringExtra);
                                } else {
                                    Message messageObtain = Message.obtain();
                                    boolean z3 = c.f16551a;
                                    messageObtain.what = ki.b.c() ? 6 : 4;
                                    int i11 = extras.getInt("leftTopTaskId", -1);
                                    int i12 = extras.getInt("rightBottomTaskId", -1);
                                    int i13 = extras.getInt("cellTaskId", -1);
                                    boolean z9 = extras.getBoolean("appsStackedVertically", false);
                                    int i14 = extras.getInt("cellPosition", -1);
                                    float f10 = extras.getFloat("dividerRatio", -1.0f);
                                    float f11 = extras.getFloat("cellDividerRatio", -1.0f);
                                    d dVar = new d();
                                    dVar.f17115c = i11;
                                    dVar.f17116d = i12;
                                    dVar.f17117e = i13;
                                    dVar.f17122j = z9;
                                    dVar.f17118f = i14;
                                    dVar.f17113a = f10;
                                    dVar.f17114b = f11;
                                    messageObtain.setData(dVar.a());
                                    messageA = messageObtain;
                                }
                            } else {
                                messageA = bVar.a(stringExtra);
                            }
                            new Handler(Looper.getMainLooper()).postDelayed(new c0(2, aVar, messageA), messageA.arg1);
                            aVar.f12232l.a(aVar.f12235o, "startMultiItem() info=" + stringExtra);
                        }
                    } else {
                        LogTagBuildersKt.info(aVar, "multi window is not support");
                    }
                }
            } else if (action.equals("com.samsung.app.honeyspace.edge.appsedge.action.LAUNCH_COMPONENT_ITEM")) {
                a aVar3 = this.appLauncher;
                if (aVar3 == null) {
                    k.Z("appLauncher");
                    throw null;
                }
                aVar3.f(intent);
            }
        }
        return super.onStartCommand(intent, i6, i10);
    }
}
