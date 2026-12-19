package com.honeyspace.core.repository;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.PackageOperation;
import java.util.LinkedHashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f5843e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f5844h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ c f5845i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(c cVar, Continuation continuation) {
        super(2, continuation);
        this.f5845i = cVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f5845i, continuation);
        bVar.f5844h = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f5843e;
        int i10 = 1;
        if (i6 == 0) {
            uh.a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.f5844h;
            c cVar = this.f5845i;
            a aVar = new a(cVar, producerScope);
            try {
                cVar.f5857e.getContentResolver().registerContentObserver(cVar.f5861k, false, aVar);
            } catch (SecurityException e3) {
                LogTagBuildersKt.errorInfo(cVar, "Fail to registerContentObserver: " + e3);
            }
            c.b(cVar);
            LinkedHashMap linkedHashMap = c.f5856p;
            linkedHashMap.put("dw_category_others", -1);
            linkedHashMap.put("dw_category_game", 0);
            linkedHashMap.put("dw_category_audio", 1);
            linkedHashMap.put("dw_category_video", 2);
            linkedHashMap.put("dw_category_image", 3);
            linkedHashMap.put("dw_category_social", 4);
            linkedHashMap.put("dw_category_news", 5);
            linkedHashMap.put("dw_category_maps", 6);
            linkedHashMap.put("dw_category_productivity", 7);
            linkedHashMap.put("dw_category_accessibility", 8);
            linkedHashMap.put("dw_category_shopping", 100);
            linkedHashMap.put("dw_category_health", 101);
            c.a(cVar);
            producerScope.mo204trySendJP2dKIU(new PackageOperation.Unavailable((String[]) cVar.f5863m.toArray(new String[0]), null, false, cVar.f5860j));
            i1.a aVar2 = new i1.a(i10, cVar, aVar);
            this.f5843e = 1;
            if (ProduceKt.awaitClose(producerScope, aVar2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
