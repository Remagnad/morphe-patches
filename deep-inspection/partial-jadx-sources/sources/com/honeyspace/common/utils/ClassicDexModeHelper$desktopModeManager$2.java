package com.honeyspace.common.utils;

import android.support.v4.media.e;
import com.honeyspace.common.Rune;
import com.samsung.android.desktopmode.SemDesktopModeManager;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.k;
import n0.g;

/* JADX INFO: loaded from: classes.dex */
public final class ClassicDexModeHelper$desktopModeManager$2 extends k implements um.a {
    final /* synthetic */ ClassicDexModeHelper this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ClassicDexModeHelper$desktopModeManager$2(ClassicDexModeHelper classicDexModeHelper) {
        super(0);
        this.this$0 = classicDexModeHelper;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SemDesktopModeManager mo181invoke() {
        if (!Rune.Companion.getSUPPORT_DESKTOP_MODE()) {
            return null;
        }
        Object objD = g.d(this.this$0.context, SemDesktopModeManager.class);
        if (objD != null) {
            return (SemDesktopModeManager) objD;
        }
        throw new IllegalStateException(e.r("Cannot find system service ", a0.a(SemDesktopModeManager.class).b(), ".").toString());
    }
}
