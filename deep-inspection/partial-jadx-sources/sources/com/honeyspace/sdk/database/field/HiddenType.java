package com.honeyspace.sdk.database.field;

import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public enum HiddenType {
    UNHIDDEN(0),
    XML(1),
    USER(2),
    GAME(4),
    USER_AND_GAME(6),
    TSS(8);

    public static final Companion Companion = new Companion(null);
    private final int value;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        /* JADX WARN: Code duplicated, block: B:13:0x001d  */
        /* JADX WARN: Code duplicated, block: B:17:? A[RETURN, SYNTHETIC] */
        public final HiddenType getType(int i6) {
            for (HiddenType hiddenType : HiddenType.values()) {
                if (hiddenType.getValue() == i6) {
                    if (hiddenType == null) {
                        return HiddenType.UNHIDDEN;
                    }
                    return hiddenType;
                }
            }
            hiddenType = null;
            if (hiddenType == null) {
                return HiddenType.UNHIDDEN;
            }
            return hiddenType;
        }
    }

    HiddenType(int i6) {
        this.value = i6;
    }

    public final int getValue() {
        return this.value;
    }
}
