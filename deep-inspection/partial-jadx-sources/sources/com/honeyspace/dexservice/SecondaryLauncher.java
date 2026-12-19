package com.honeyspace.dexservice;

import android.os.Bundle;
import android.view.Display;
import android.view.Window;
import androidx.lifecycle.LifecycleOwnerKt;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ClassicDexModeHelper;
import com.honeyspace.common.utils.DisplayHelper;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.AndroidEntryPoint;
import g1.w;
import g1.y;
import gi.k;
import h8.y2;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.flow.FlowKt;
import mm.j;
import x8.e;
import x8.g;

/* JADX INFO: loaded from: classes.dex */
@AndroidEntryPoint
public final class SecondaryLauncher extends e implements LogTag {

    @Inject
    public ClassicDexModeHelper dexModeHelper;

    @Inject
    public DisplayHelper displayHelper;

    @Inject
    public y2 honeySpaceManagerContainer;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f6209j = "SecondaryLauncher";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final j f6210k = k.G(new y(25, this));

    @Inject
    public CoroutineDispatcher mainDispatcher;

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6209j;
    }

    @Override // androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        LogTagBuildersKt.info(this, "lifecycle_onCreate");
        requestWindowFeature(1);
        getWindow().setFlags(1024, 1024);
        setContentView(R.layout.dex_launcher);
        if (((Display) this.f6210k.getValue()) != null) {
            y2 y2Var = this.honeySpaceManagerContainer;
            if (y2Var == null) {
                k.Z("honeySpaceManagerContainer");
                throw null;
            }
            Window window = getWindow();
            k.l(window, "window");
            y2Var.g(this, window, bundle);
            ClassicDexModeHelper classicDexModeHelper = this.dexModeHelper;
            if (classicDexModeHelper != null) {
                FlowKt.launchIn(FlowKt.onEach(new w(classicDexModeHelper.getDexModeState(), 1), new g(this, null)), LifecycleOwnerKt.getLifecycleScope(this));
            } else {
                k.Z("dexModeHelper");
                throw null;
            }
        }
    }

    @Override // android.app.Activity
    public final void onDestroy() {
        super.onDestroy();
        LogTagBuildersKt.info(this, "lifecycle_onDestroy");
    }
}
