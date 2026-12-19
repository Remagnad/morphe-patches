package com.honeyspace.common.utils;

import gi.k;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class BroadcastToken {
    private final String[] actions;

    public BroadcastToken(String... strArr) {
        k.m(strArr, "actions");
        this.actions = strArr;
        if (!(!(strArr.length == 0))) {
            throw new IllegalArgumentException("Must provide at least one action".toString());
        }
    }

    public final String[] getActions() {
        return this.actions;
    }

    public String toString() {
        String hexString = Integer.toHexString(hashCode());
        String string = Arrays.toString(this.actions);
        k.l(string, "toString(this)");
        return "BroadcastToken@" + hexString + "(" + string + ")";
    }
}
