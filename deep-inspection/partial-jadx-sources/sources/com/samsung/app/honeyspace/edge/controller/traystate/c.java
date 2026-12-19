package com.samsung.app.honeyspace.edge.controller.traystate;

import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class c implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f8001e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f8002h;

    public /* synthetic */ c(int i6, Object obj) {
        this.f8001e = i6;
        this.f8002h = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f8001e;
        Object obj = this.f8002h;
        switch (i6) {
            case 0:
                ((TrayStateController) obj).lambda$initSettingBtn$0(view);
                break;
            default:
                ((TrayStateTrigger) obj).lambda$setTriggerClickListener$1(view);
                break;
        }
    }
}
