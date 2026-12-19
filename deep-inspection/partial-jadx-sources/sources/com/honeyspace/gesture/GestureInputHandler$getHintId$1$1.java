package com.honeyspace.gesture;

import dn.h;
import dn.n;
import gi.k;
import kotlin.jvm.internal.a;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public /* synthetic */ class GestureInputHandler$getHintId$1$1 extends a implements c {
    public GestureInputHandler$getHintId$1$1(Object obj) {
        super(1, obj, h.class, "startsWith", "startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z", 1);
    }

    @Override // um.c
    public final Boolean invoke(String str) {
        k.m(str, "p0");
        return Boolean.valueOf(n.F0((String) this.receiver, str));
    }
}
