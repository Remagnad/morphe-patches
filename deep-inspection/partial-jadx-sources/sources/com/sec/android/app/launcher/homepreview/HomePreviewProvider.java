package com.sec.android.app.launcher.homepreview;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.Message;
import android.os.Messenger;
import android.os.Process;
import android.os.RemoteException;
import android.view.SurfaceControlViewHost;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import dagger.hilt.android.EntryPointAccessors;
import gi.k;
import gl.t;
import hk.v;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import nl.b;
import nl.c;
import nl.i;
import nl.m;
import nl.p;

/* JADX INFO: loaded from: classes2.dex */
public final class HomePreviewProvider extends ContentProvider implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f8160e = "HomePreviewProvider";

    public interface a {
    }

    public final Bundle a(Bundle bundle) {
        Context applicationContext;
        LogTagBuildersKt.info(this, "savePreviewFile");
        Context context = getContext();
        if (context != null && (applicationContext = context.getApplicationContext()) != null) {
            return (Bundle) BuildersKt__BuildersKt.runBlocking$default(null, new com.sec.android.app.launcher.homepreview.a(applicationContext, bundle, this, null), 1, null);
        }
        LogTagBuildersKt.info(this, "savePreviewFile null");
        return null;
    }

    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) throws RemoteException {
        Context context;
        Context applicationContext;
        IBinder iBinder;
        k.m(str, "method");
        if (Binder.getCallingUid() != Process.myUid()) {
            Context context2 = getContext();
            if (!(context2 != null && context2.checkPermission("android.permission.BIND_WALLPAPER", Binder.getCallingPid(), Binder.getCallingUid()) == 0)) {
                return null;
            }
        }
        if (Binder.getCallingUid() == Process.myUid()) {
            LogTagBuildersKt.info(this, "call method=" + str + ", arg=" + str2);
            if (k.d(str, BnrUtils.METHOD_MAKE_PREVIEW)) {
                try {
                    return a(bundle);
                } catch (Exception e3) {
                    e3.printStackTrace();
                }
            }
            return null;
        }
        LogTagBuildersKt.info(this, "call method=" + str + ", arg=" + str2);
        if (k.d(str, "get_preview")) {
            if (bundle == null || (context = getContext()) == null || (applicationContext = context.getApplicationContext()) == null) {
                return null;
            }
            Context applicationContext2 = applicationContext.getApplicationContext();
            k.l(applicationContext2, "it.applicationContext");
            m mVar = (m) ((t) ((a) EntryPointAccessors.fromApplication(applicationContext2, a.class))).f12474f1.get();
            mVar.b();
            p pVarC = mVar.c();
            LogTagBuildersKt.info(pVarC, "ready");
            pVarC.f18302k = true;
            pVarC.f18300i.put(pVarC.f18303l, 0);
            mVar.f18280l = bundle.getString(FlagManager.EXTRA_NAME);
            mVar.f18281m = bundle.getBinder("host_token");
            mVar.f18282n = bundle.getInt("width");
            mVar.f18283o = bundle.getInt("height");
            mVar.f18284p = bundle.getInt("display_id");
            BuildersKt__BuildersKt.runBlocking$default(null, new b(mVar, null), 1, null);
            LogTagBuildersKt.info(mVar, mVar.hashCode() + " : drawAsync (" + mVar.f18280l + ", " + mVar.f18281m + ", " + mVar.f18282n + ", " + mVar.f18283o + ", " + mVar.f18284p + ")");
            mVar.f18285q = false;
            BuildersKt__Builders_commonKt.launch$default(mVar.f18277i, mVar.f18276h, null, new i(mVar, null), 2, null);
            Bundle bundle2 = new Bundle();
            SurfaceControlViewHost surfaceControlViewHost = mVar.f18287s;
            bundle2.putParcelable("surface_package", surfaceControlViewHost != null ? surfaceControlViewHost.getSurfacePackage() : null);
            mVar.f18288t = new c(mVar);
            HandlerThread handlerThread = new HandlerThread("UiThreadHelper", -2);
            handlerThread.start();
            Messenger messenger = new Messenger(new Handler(new v(handlerThread.getLooper()).f13916e.getLooper(), mVar.f18288t));
            Message messageObtain = Message.obtain();
            messageObtain.replyTo = messenger;
            c cVar = mVar.f18288t;
            if (cVar != null && (iBinder = mVar.f18281m) != null) {
                iBinder.linkToDeath(cVar, 0);
            }
            bundle2.putParcelable("callback", messageObtain);
            return bundle2;
        }
        if (k.d(str, BnrUtils.METHOD_MAKE_PREVIEW)) {
            try {
                return a(null);
            } catch (Exception e10) {
                e10.printStackTrace();
            }
        }
        return null;
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        k.m(uri, "uri");
        return -1;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8160e;
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        k.m(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        k.m(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        return true;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        k.m(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        k.m(uri, "uri");
        return -1;
    }
}
