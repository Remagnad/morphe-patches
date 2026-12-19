package com.samsung.android.rubin.sdk.module.runestonetest;

import android.net.Uri;
import android.os.Bundle;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import gi.k;
import java.util.List;
import mm.d;
import mm.n;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "3.4")
public final class V34RunestoneTestModule implements RunestoneTestModule {
    private final Uri AUTHORITY_URI;
    private final d injectContext$delegate;
    private final d logger$delegate;
    private final List<Uri> uris;

    public V34RunestoneTestModule() {
        Uri uri = Uri.parse("content://com.samsung.android.rubin.qa");
        k.l(uri, "parse(\"content://$AUTHORITY\")");
        this.AUTHORITY_URI = uri;
        this.uris = a.O(uri);
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.injectContext$delegate = k.F(V34RunestoneTestModule$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V34RunestoneTestModule$special$$inlined$inject$2.INSTANCE);
    }

    private final um.a getInjectContext() {
        return (um.a) this.injectContext$delegate.getValue();
    }

    private final um.a getLogger() {
        return (um.a) this.logger$delegate.getValue();
    }

    public final Uri getAUTHORITY_URI() {
        return this.AUTHORITY_URI;
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }

    @Override // com.samsung.android.rubin.sdk.module.runestonetest.RunestoneTestModule
    public ApiResult<n, CommonCode> testLogServer() {
        InjectorKt.getContentResolver(getInjectContext()).call(this.AUTHORITY_URI, "METHOD_LOG_SERVER_TEST", (String) null, (Bundle) null);
        return new ApiResult.SUCCESS(n.f17980a, CommonCode.Companion);
    }

    @Override // com.samsung.android.rubin.sdk.module.runestonetest.RunestoneTestModule
    public ApiResult<n, CommonCode> testRunestoneServer() {
        InjectorKt.getContentResolver(getInjectContext()).call(this.AUTHORITY_URI, "METHOD_RUBIN_SERVER_TEST", (String) null, (Bundle) null);
        return new ApiResult.SUCCESS(n.f17980a, CommonCode.Companion);
    }
}
