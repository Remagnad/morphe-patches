package com.honeyspace.core.repository;

import android.net.Uri;
import android.provider.Settings;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class u extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f6150e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f6151h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ y f6152i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(y yVar, Continuation continuation) {
        super(2, continuation);
        this.f6152i = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        u uVar = new u(this.f6152i, continuation);
        uVar.f6151h = obj;
        return uVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((u) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        y yVar = this.f6152i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f6150e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.f6151h;
            try {
                y yVar2 = this.f6152i;
                LogTagBuildersKt.infoToFile$default(yVar2, yVar2.f6180e, yVar2.f6181h, "observer registered. " + yVar2.f6185l, null, 8, null);
                yVar.f6180e.getContentResolver().registerContentObserver(Uri.parse("content://com.samsung.android.game.gamehome.data/applist"), true, yVar.f6185l);
                yVar.f6180e.getContentResolver().registerContentObserver(Settings.Secure.getUriFor("game_home_enable"), false, yVar.f6185l);
                yVar.f6180e.getContentResolver().registerContentObserver(Settings.Secure.getUriFor("game_home_hidden_games"), false, yVar.f6185l);
            } catch (SecurityException e3) {
                y yVar3 = this.f6152i;
                LogTagBuildersKt.infoToFile$default(yVar3, yVar3.f6180e, yVar3.f6181h, "observer is not registered. " + yVar3.f6185l + " " + e3.getMessage(), null, 8, null);
            }
            g1.y yVar4 = new g1.y(21, yVar);
            this.f6150e = 1;
            if (ProduceKt.awaitClose(producerScope, yVar4, this) == coroutine_suspended) {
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
