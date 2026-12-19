package com.honeyspace.ui.common.iconview;

import com.honeyspace.sdk.source.entity.ComponentKey;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class LiveIconSupplier$Companion$isAttachable$1 extends k implements um.c {
    public static final LiveIconSupplier$Companion$isAttachable$1 INSTANCE = new LiveIconSupplier$Companion$isAttachable$1();

    public LiveIconSupplier$Companion$isAttachable$1() {
        super(1);
    }

    @Override // um.c
    public final Boolean invoke(ComponentKey componentKey) {
        gi.k.m(componentKey, "component");
        return Boolean.valueOf(gi.k.d(componentKey.getPackageName(), LiveIconSupplier.Type.PACKAGE_CLOCK) || gi.k.d(componentKey.getPackageName(), LiveIconSupplier.Type.PACKAGE_CALENDAR));
    }
}
