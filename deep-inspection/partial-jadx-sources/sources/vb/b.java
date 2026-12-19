package vb;

import android.os.Bundle;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;
import kotlinx.coroutines.flow.MutableStateFlow;
import xb.g0;
import xb.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements LogTag, c6.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final um.c f24405e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final um.c f24406h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final um.e f24407i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final um.c f24408j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneySharedData f24409k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f24410l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f24411m;

    public b(g0 g0Var, g0 g0Var2, i0 i0Var, g0 g0Var3, HoneySharedData honeySharedData) {
        k.m(honeySharedData, "honeySharedData");
        this.f24405e = g0Var;
        this.f24406h = g0Var2;
        this.f24407i = i0Var;
        this.f24408j = g0Var3;
        this.f24409k = honeySharedData;
        this.f24410l = "DiscoverClientCallback";
    }

    public final void a(boolean z2) {
        Bundle bundle;
        MutableStateFlow state = HoneySharedDataKt.getState(this.f24409k, SharedDataConstants.WORKSPACE_SHARED_STATE);
        if (state == null || (bundle = (Bundle) state.getValue()) == null) {
            return;
        }
        bundle.putBoolean(SharedDataConstants.WORKSPACE_IS_DISCOVER_PAGE_VISIBLE, z2);
    }

    public final void b() {
        Bundle bundle;
        LogTagBuildersKt.info(this, "moved out from discover page");
        MutableStateFlow state = HoneySharedDataKt.getState(this.f24409k, SharedDataConstants.WORKSPACE_SHARED_STATE);
        if (state == null || (bundle = (Bundle) state.getValue()) == null) {
            return;
        }
        bundle.putBoolean(SharedDataConstants.WORKSPACE_IS_DISCOVER_PAGE_TOTALLY_SHOWN, false);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f24410l;
    }
}
