package com.honeyspace.sdk.database.field;

import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public enum DisplayType {
    MAIN(0),
    COVER(1);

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
        public final DisplayType getType(int i6) {
            for (DisplayType displayType : DisplayType.values()) {
                if (displayType.getValue() == i6) {
                    if (displayType == null) {
                        return DisplayType.MAIN;
                    }
                    return displayType;
                }
            }
            displayType = null;
            if (displayType == null) {
                return DisplayType.MAIN;
            }
            return displayType;
        }
    }

    DisplayType(int i6) {
        this.value = i6;
    }

    public final int getValue() {
        return this.value;
    }
}
