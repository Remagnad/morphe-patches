package com.honeyspace.core.repository;

import android.database.ContentObserver;
import android.net.Uri;
import com.honeyspace.sdk.source.entity.SettingsKey;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends ContentObserver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ProducerScope f5846a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ g0 f5847b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ SettingsKey.Type f5848c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ String f5849d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(ProducerScope producerScope, g0 g0Var, SettingsKey.Type type, String str) {
        super(null);
        this.f5846a = producerScope;
        this.f5847b = g0Var;
        this.f5848c = type;
        this.f5849d = str;
    }

    @Override // android.database.ContentObserver
    public final void onChange(boolean z2, Uri uri) {
        super.onChange(z2, uri);
        this.f5846a.mo204trySendJP2dKIU(this.f5847b.a(this.f5848c, this.f5849d));
    }
}
