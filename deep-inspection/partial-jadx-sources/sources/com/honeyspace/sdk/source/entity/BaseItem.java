package com.honeyspace.sdk.source.entity;

/* JADX INFO: loaded from: classes.dex */
public interface BaseItem {
    public static final Companion Companion = Companion.$$INSTANCE;
    public static final int INVALID_ID = -1;
    public static final int UNDEFINED = Integer.MAX_VALUE;

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();
        public static final int INVALID_ID = -1;
        public static final int UNDEFINED = Integer.MAX_VALUE;

        private Companion() {
        }
    }

    int getId();
}
