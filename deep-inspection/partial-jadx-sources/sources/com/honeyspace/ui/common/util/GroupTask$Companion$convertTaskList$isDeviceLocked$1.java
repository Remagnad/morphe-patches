package com.honeyspace.ui.common.util;

import com.android.systemui.shared.launcher.KeyguardManagerCompat;
import java.util.Map;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class GroupTask$Companion$convertTaskList$isDeviceLocked$1 extends k implements um.c {
    final /* synthetic */ KeyguardManagerCompat $keyguardManagerCompat;
    final /* synthetic */ Map<Integer, Boolean> $lockedMap;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GroupTask$Companion$convertTaskList$isDeviceLocked$1(Map<Integer, Boolean> map, KeyguardManagerCompat keyguardManagerCompat) {
        super(1);
        this.$lockedMap = map;
        this.$keyguardManagerCompat = keyguardManagerCompat;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        return invoke(((Number) obj).intValue());
    }

    public final Boolean invoke(int i6) {
        Map<Integer, Boolean> map = this.$lockedMap;
        Integer numValueOf = Integer.valueOf(i6);
        KeyguardManagerCompat keyguardManagerCompat = this.$keyguardManagerCompat;
        Boolean boolValueOf = map.get(numValueOf);
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(keyguardManagerCompat.isDeviceLocked(i6));
            map.put(numValueOf, boolValueOf);
        }
        return boolValueOf;
    }
}
