package com.samsung.app.honeyspace.edge.settings;

import android.content.ComponentName;
import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.taskbar.TaskbarConstants;
import com.samsung.app.honeyspace.edge.CocktailBarPermissionActivity;
import yk.a;

/* JADX INFO: loaded from: classes2.dex */
public class CocktailBarUiControllerProvider extends ContentProvider {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Uri f8063i = Uri.parse(TaskbarConstants.EDGE_PROVIDER_URI);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f8064e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f8065h;

    public final void a(Bundle bundle) {
        if (bundle == null) {
            this.f8065h = null;
        } else {
            this.f8065h = bundle.getString("provider", null);
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:40:0x008b  */
    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        long jClearCallingIdentity = Binder.clearCallingIdentity();
        try {
            int i6 = 0;
            int i10 = 4;
            int i11 = 6;
            int i12 = 5;
            int i13 = 1;
            switch (str) {
                case "openCocktailPanel":
                    new Handler(Looper.getMainLooper()).post(new a(this, i6));
                    break;
                case "closeCocktailPanel":
                    new Handler(Looper.getMainLooper()).post(new a(this, i13));
                    break;
                case "hidePanelView":
                    a(bundle);
                    if (this.f8065h != null) {
                        new Handler(Looper.getMainLooper()).post(new a(this, 2));
                        break;
                    }
                    break;
                case "showPanelView":
                    a(bundle);
                    if (this.f8065h != null) {
                        new Handler(Looper.getMainLooper()).post(new a(this, 3));
                        break;
                    }
                    break;
                case "setPanelViewVisible":
                    if (bundle == null) {
                        this.f8064e = 0;
                    } else {
                        this.f8064e = bundle.getInt("delay", 0);
                    }
                    a(bundle);
                    if (this.f8065h != null) {
                        new Handler(Looper.getMainLooper()).post(new a(this, i10));
                        break;
                    }
                    break;
                case "startResizePanelViewDown":
                    if (bundle == null) {
                        this.f8064e = 0;
                    } else {
                        this.f8064e = bundle.getInt("delay", 0);
                    }
                    a(bundle);
                    Log.i("Edge.CocktailBarUiControllerProvider", "startResizePanelViewDown");
                    if (this.f8065h != null) {
                        new Handler(Looper.getMainLooper()).post(new a(this, i12));
                        break;
                    } else {
                        break;
                    }
                    break;
                case "stopResizePanelViewDown":
                    if (bundle == null) {
                        this.f8064e = 0;
                    } else {
                        this.f8064e = bundle.getInt("delay", 0);
                    }
                    a(bundle);
                    Log.i("Edge.CocktailBarUiControllerProvider", "stopResizePanelViewDown");
                    if (this.f8065h != null) {
                        new Handler(Looper.getMainLooper()).post(new a(this, i11));
                        break;
                    } else {
                        break;
                    }
                    break;
                case "pausePanelCloseOnCompassCalibration":
                    Log.i("Edge.CocktailBarUiControllerProvider", "pausePanelCloseOnCompassCalibration: ");
                    if (k9.a.f16197m != null) {
                        k9.a.f16198n = true;
                        break;
                    } else {
                        k9.a.u0("setCompassCalibratingState");
                        break;
                    }
                    break;
                case "resumePanelCloseOnCompassCalibration":
                    Log.i("Edge.CocktailBarUiControllerProvider", "resumePanelCloseOnCompassCalibration: ");
                    if (k9.a.f16197m != null) {
                        k9.a.f16198n = false;
                        break;
                    } else {
                        k9.a.u0("setCompassCalibratingState");
                        break;
                    }
                    break;
                case "showMediaPermissionDialog":
                    Log.i("Edge.CocktailBarUiControllerProvider", "showMediaPermissionDialog: ");
                    Context context = getContext();
                    Intent intent = new Intent();
                    intent.setComponent(new ComponentName(context, (Class<?>) CocktailBarPermissionActivity.class));
                    intent.setFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET);
                    intent.addFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
                    intent.addFlags(268435456);
                    context.startActivity(intent);
                    break;
                case "setScreenState":
                    new Handler(Looper.getMainLooper()).post(new com.honeyspace.ui.common.widget.a(29, bundle));
                    break;
            }
            return super.call(str, str2, bundle);
        } finally {
            Binder.restoreCallingIdentity(jClearCallingIdentity);
        }
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        return null;
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        return null;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        return true;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        return null;
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }
}
