package com.honeyspace.core.repository;

import android.database.ContentObserver;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.PackageOperation;
import java.util.Iterator;
import java.util.LinkedHashSet;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class a extends ContentObserver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ c f5834a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ProducerScope f5835b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(c cVar, ProducerScope producerScope) {
        super(null);
        this.f5834a = cVar;
        this.f5835b = producerScope;
    }

    @Override // android.database.ContentObserver
    public final void onChange(boolean z2) {
        c cVar = this.f5834a;
        c.a(cVar);
        LinkedHashSet linkedHashSet = cVar.f5863m;
        LogTagBuildersKt.info(cVar, "onChange - " + linkedHashSet.size());
        Iterator it = linkedHashSet.iterator();
        while (it.hasNext()) {
            LogTagBuildersKt.info(cVar, (String) it.next());
        }
        this.f5835b.mo204trySendJP2dKIU(new PackageOperation.Unavailable((String[]) linkedHashSet.toArray(new String[0]), null, false, cVar.f5860j));
    }
}
