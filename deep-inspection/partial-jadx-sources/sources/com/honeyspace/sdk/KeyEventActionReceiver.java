package com.honeyspace.sdk;

/* JADX INFO: loaded from: classes.dex */
public interface KeyEventActionReceiver {

    public static final class DefaultImpls {
        public static void onSearchKeyClick(KeyEventActionReceiver keyEventActionReceiver) {
        }
    }

    void onHomeKeyClick();

    void onSearchKeyClick();
}
