package com.samsung.android.rubin.sdk.common;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import kotlin.jvm.internal.k;
import mm.n;
import um.a;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneBroadcastReceiver extends BroadcastReceiver {
    private final c onReceive;

    /* JADX INFO: renamed from: com.samsung.android.rubin.sdk.common.RunestoneBroadcastReceiver$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements c {
        final /* synthetic */ a $onReceive;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(a aVar) {
            super(1);
            this.$onReceive = aVar;
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((Intent) obj);
            return n.f17980a;
        }

        public final void invoke(Intent intent) {
            this.$onReceive.mo181invoke();
        }
    }

    public RunestoneBroadcastReceiver(c cVar) {
        gi.k.m(cVar, "onReceive");
        this.onReceive = cVar;
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        this.onReceive.invoke(intent);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public RunestoneBroadcastReceiver(a aVar) {
        this(new AnonymousClass1(aVar));
        gi.k.m(aVar, "onReceive");
    }
}
