package com.samsung.android.gtscell.data;

import com.android.systemui.flags.FlagManager;
import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsExpressionGroupKt {
    public static final GtsExpressionGroup of(String str, List<GtsExpressionRaw> list) {
        k.n(str, FlagManager.EXTRA_NAME);
        k.n(list, "expressions");
        return new GtsExpressionGroup(str, list, 0, 4, null);
    }
}
