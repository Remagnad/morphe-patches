package com.honeyspace.common.utils;

import android.content.Intent;
import com.honeyspace.common.log.LoggingConstants;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class IntentExtensionKt {
    public static final void putExtraForDnDSaLogging(Intent intent, String str) {
        k.m(intent, "<this>");
        k.m(str, "value");
        intent.putExtra(LoggingConstants.EXTRA_DRAG_AND_DROP_REQUESTER, str);
    }
}
