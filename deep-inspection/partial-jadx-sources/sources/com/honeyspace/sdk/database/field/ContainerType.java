package com.honeyspace.sdk.database.field;

import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public enum ContainerType {
    UNDEFINED(-1),
    ITEM_GROUP(0),
    FOLDER(1),
    STACK_WIDGET(2);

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
        public final ContainerType getType(int i6) {
            for (ContainerType containerType : ContainerType.values()) {
                if (containerType.getValue() == i6) {
                    if (containerType == null) {
                        return ContainerType.UNDEFINED;
                    }
                    return containerType;
                }
            }
            containerType = null;
            if (containerType == null) {
                return ContainerType.UNDEFINED;
            }
            return containerType;
        }
    }

    ContainerType(int i6) {
        this.value = i6;
    }

    public final int getValue() {
        return this.value;
    }
}
