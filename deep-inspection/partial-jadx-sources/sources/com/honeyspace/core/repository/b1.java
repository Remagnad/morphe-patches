package com.honeyspace.core.repository;

import android.database.ContentObserver;
import android.os.Bundle;
import com.honeyspace.common.log.LogTag;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class b1 extends ContentObserver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5850a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ProducerScope f5851b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ LogTag f5852c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b1(ProducerScope producerScope, d1 d1Var) {
        super(null);
        this.f5851b = producerScope;
        this.f5852c = d1Var;
    }

    @Override // android.database.ContentObserver
    public final void onChange(boolean z2) {
        int i6 = this.f5850a;
        ProducerScope producerScope = this.f5851b;
        LogTag logTag = this.f5852c;
        switch (i6) {
            case 0:
                super.onChange(z2);
                producerScope.mo204trySendJP2dKIU(new y0((d1) logTag, 1));
                break;
            default:
                super.onChange(z2);
                producerScope.mo204trySendJP2dKIU(((rc.h) logTag).f21629e.getContentResolver().call(rc.h.f21628o, "getVisualCueInfo", (String) null, (Bundle) null));
                break;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b1(rc.h hVar, ProducerScope producerScope) {
        super(null);
        this.f5852c = hVar;
        this.f5851b = producerScope;
    }
}
