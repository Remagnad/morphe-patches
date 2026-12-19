package com.android.systemui.plugins.omni;

import android.app.appsearch.AppSearchResult;
import android.app.appsearch.GlobalSearchSession;
import android.content.Intent;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Consumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4865a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ AssistStateManager f4866b;

    public /* synthetic */ a(AssistStateManager assistStateManager, int i6) {
        this.f4865a = i6;
        this.f4866b = assistStateManager;
    }

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        int i6 = this.f4865a;
        AssistStateManager assistStateManager = this.f4866b;
        switch (i6) {
            case 0:
                assistStateManager.lambda$new$0((Intent) obj);
                break;
            case 1:
                assistStateManager.lambda$initGlobalSearchSession$2((AppSearchResult) obj);
                break;
            case 2:
                assistStateManager.lambda$updateIsOmniAvailableFromAppSearch$4((GlobalSearchSession) obj);
                break;
            default:
                assistStateManager.lambda$close$1((GlobalSearchSession) obj);
                break;
        }
    }
}
