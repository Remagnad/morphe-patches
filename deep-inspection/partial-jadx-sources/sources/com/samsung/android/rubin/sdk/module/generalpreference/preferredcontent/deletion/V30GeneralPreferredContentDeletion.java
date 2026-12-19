package com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.deletion;

import android.net.Uri;
import android.os.Bundle;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode;
import com.samsung.android.rubin.sdk.module.odm.OdmProviderContract;
import gi.k;
import java.util.List;
import mm.d;
import mm.n;
import rg.i;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "3.0")
public final class V30GeneralPreferredContentDeletion implements GeneralPreferredContentDeletion {
    private final d ctx$delegate;
    private final d logger$delegate;
    private final String model;
    private final List<Uri> uris;

    public V30GeneralPreferredContentDeletion(String str) {
        k.m(str, OdmProviderContract.PATH_ODM_MODEL);
        this.model = str;
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.ctx$delegate = k.F(V30GeneralPreferredContentDeletion$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V30GeneralPreferredContentDeletion$special$$inlined$inject$2.INSTANCE);
        this.uris = a.O(i.f21713a);
    }

    private final um.a getCtx() {
        return (um.a) this.ctx$delegate.getValue();
    }

    private final um.a getLogger() {
        return (um.a) this.logger$delegate.getValue();
    }

    @Override // com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.deletion.GeneralPreferredContentDeletion
    public ApiResult<n, GeneralPreferenceResultCode> delete() {
        Bundle bundle = new Bundle();
        bundle.putString("extra_model", this.model);
        Bundle bundleCall = InjectorKt.getContentResolver(getCtx()).call(i.f21713a, "delete", (String) null, bundle);
        return GeneralPreferenceResultCode.Companion.toApiResult(bundleCall != null ? bundleCall.getInt("extra_result") : 9);
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }
}
