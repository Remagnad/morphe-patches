package com.sec.android.app.launcher.proxy;

import android.app.Activity;
import android.app.PendingIntent;
import android.content.Intent;
import android.content.IntentSender;
import android.os.Bundle;
import android.view.Window;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import rl.b;

/* JADX INFO: loaded from: classes2.dex */
public final class ProxyActivityStarter extends Activity implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f8177e = "ProxyActivityStarter";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public b f8178h;

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8177e;
    }

    @Override // android.app.Activity
    public final void onActivityResult(int i6, int i10, Intent intent) {
        finishAndRemoveTask();
        b bVar = this.f8178h;
        if ((bVar != null && i6 == bVar.f21816i) && bVar != null) {
            try {
                PendingIntent pendingIntent = bVar.f21815h;
                if (pendingIntent != null) {
                    pendingIntent.send(this, i10, intent);
                }
            } catch (PendingIntent.CanceledException e3) {
                LogTagBuildersKt.info(bVar, "Unable to send back result " + e3);
            }
        }
        semOverridePendingTransition(0, 0);
    }

    @Override // android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setVisible(false);
        b bVar = (b) getIntent().getParcelableExtra("start-activity-params");
        this.f8178h = bVar;
        if (bVar == null) {
            LogTagBuildersKt.info(this, "Proxy activity started without params");
            finishAndRemoveTask();
            return;
        }
        if (bundle != null) {
            return;
        }
        if (!(bVar.f21816i == 602)) {
            Window window = getWindow();
            window.addFlags(Integer.MIN_VALUE);
            window.setNavigationBarColor(0);
            window.setStatusBarColor(0);
        }
        b bVar2 = this.f8178h;
        if (bVar2 != null) {
            try {
                try {
                    Intent intent = bVar2.f21817j;
                    if (intent != null) {
                        startActivityForResult(intent, bVar2.f21816i, bVar2.f21823p);
                        return;
                    }
                    IntentSender intentSender = bVar2.f21818k;
                    if (intentSender != null) {
                        startIntentSenderForResult(intentSender, bVar2.f21816i, bVar2.f21819l, bVar2.f21820m, bVar2.f21821n, bVar2.f21822o, bVar2.f21823p);
                        return;
                    }
                } catch (PendingIntent.CanceledException e3) {
                    LogTagBuildersKt.info(bVar2, "Unable to send back result " + e3);
                    LogTagBuildersKt.info(this, "Exception occurred while starting proxyActivityStarter");
                }
            } catch (Exception unused) {
                PendingIntent pendingIntent = bVar2.f21815h;
                if (pendingIntent != null) {
                    pendingIntent.send(this, 0, (Intent) null);
                }
                LogTagBuildersKt.info(this, "Exception occurred while starting proxyActivityStarter");
                finishAndRemoveTask();
            }
        }
        finishAndRemoveTask();
    }
}
