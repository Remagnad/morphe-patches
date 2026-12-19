package com.honeyspace.ui.common.quickoption;

import com.honeyspace.common.Rune;
import com.honeyspace.sdk.BackgroundUtils;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class QuickOptionPopup$quickOptionBg$2 extends k implements um.a {
    final /* synthetic */ QuickOptionPopup this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public QuickOptionPopup$quickOptionBg$2(QuickOptionPopup quickOptionPopup) {
        super(0);
        this.this$0 = quickOptionPopup;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final QuickOptionBackground mo181invoke() {
        if (!Rune.Companion.getSUPPORT_PARTIAL_BLUR() || this.this$0.screen == null) {
            return new QuickOptionBackground();
        }
        BackgroundUtils backgroundUtils = this.this$0.backgroundUtils;
        if (backgroundUtils != null) {
            return new QuickOptionBlurBackground(backgroundUtils);
        }
        gi.k.Z("backgroundUtils");
        throw null;
    }
}
