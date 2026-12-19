package com.samsung.android.rubin.sdk.module.inferenceengine.userprofile.model;

import com.honeyspace.common.log.SALogging;
import gi.k;
import java.util.Locale;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public enum PeriodType {
    ALL,
    LAST7DAYS,
    LAST30DAYS,
    UNKNOWN_TYPE;

    public static final Companion Companion = new Companion(null);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final PeriodType fromString(String str) {
            k.m(str, SALogging.Constants.Detail.KEY_TYPE);
            try {
                String upperCase = str.toUpperCase(Locale.ROOT);
                k.l(upperCase, "this as java.lang.String).toUpperCase(Locale.ROOT)");
                return PeriodType.valueOf(upperCase);
            } catch (IllegalArgumentException unused) {
                return PeriodType.UNKNOWN_TYPE;
            }
        }
    }
}
