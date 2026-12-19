package com.honeyspace.ui.common.drag;

import android.content.pm.LauncherApps;
import android.os.Bundle;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class PinItemRequestHolder implements LogTag {
    private LauncherApps.PinItemRequest request;
    private final String tag = "PinItemRequestHolder";

    @Inject
    public PinItemRequestHolder() {
    }

    public static /* synthetic */ void acceptRequest$default(PinItemRequestHolder pinItemRequestHolder, Bundle bundle, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            bundle = null;
        }
        pinItemRequestHolder.acceptRequest(bundle);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x002a  */
    /* JADX WARN: Code duplicated, block: B:9:0x0026  */
    public final void acceptRequest(Bundle bundle) {
        LauncherApps.PinItemRequest pinItemRequest;
        LogTagBuildersKt.info(this, "accept pinItemRequest : " + this.request);
        if (bundle == null) {
            pinItemRequest = this.request;
            if (pinItemRequest != null) {
                pinItemRequest.accept();
            }
        } else {
            LauncherApps.PinItemRequest pinItemRequest2 = this.request;
            if ((pinItemRequest2 != null ? Boolean.valueOf(pinItemRequest2.accept(bundle)) : null) == null) {
                pinItemRequest = this.request;
                if (pinItemRequest != null) {
                    pinItemRequest.accept();
                }
            }
        }
        this.request = null;
    }

    public final void clearRequest() {
        this.request = null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void setRequest(LauncherApps.PinItemRequest pinItemRequest) {
        this.request = pinItemRequest;
    }
}
