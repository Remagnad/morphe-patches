package g9;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.util.Base64;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.ComponentConstants;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class j0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11796e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11797h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ k0 f11798i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ v f11799j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j0(k0 k0Var, v vVar, Continuation continuation) {
        super(2, continuation);
        this.f11798i = k0Var;
        this.f11799j = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j0 j0Var = new j0(this.f11798i, this.f11799j, continuation);
        j0Var.f11797h = obj;
        return j0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j0) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11796e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.f11797h;
            k0 k0Var = this.f11798i;
            c9.w0 w0Var = new c9.w0("com.android.vending/", k0Var.f11733h);
            byte[] bArrDecode = Base64.decode(ComponentConstants.PLAY_STORE, 0);
            gi.k.l(bArrDecode, "decode(encoded, Base64.DEFAULT)");
            w0Var.f4273f = new String(bArrDecode, dn.a.f9100a);
            Intent intent = new Intent();
            intent.setAction("android.intent.action.VIEW");
            intent.setData(Uri.parse("market://search?q=" + w0Var.f4269b));
            intent.setFlags(270598144);
            w0Var.f4278k = intent;
            f9.c cVar = f9.c.f10450e;
            v vVar = this.f11799j;
            Context context = vVar.f12006a;
            long jCurrentTimeMillis = System.currentTimeMillis();
            String str = k0Var.f11733h;
            i0 i0Var = new i0(k0Var, w0Var, producerScope);
            gi.k.m(context, "context");
            f9.c.f10453j = jCurrentTimeMillis;
            f9.c.f10454k = str;
            f9.c.f10452i = i0Var;
            LogTagBuildersKt.debug(cVar, "bind - app discovery service");
            try {
                Intent intent2 = new Intent("com.android.vending.appdiscoveryservice.IAppDiscoveryService.BIND");
                intent2.setPackage("com.android.vending");
                context.bindService(intent2, f9.c.f10455l, 1);
            } catch (SecurityException e3) {
                LogTagBuildersKt.errorInfo(cVar, "Fail to bindService: " + e3);
            }
            u uVar = new u(vVar, 6);
            this.f11796e = 1;
            if (ProduceKt.awaitClose(producerScope, uVar, this) == coroutine_suspended) {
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
