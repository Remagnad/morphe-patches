package f9;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ServiceInfo;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class x1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b2 f10776e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x1(b2 b2Var, Continuation continuation) {
        super(2, continuation);
        this.f10776e = b2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new x1(this.f10776e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        x1 x1Var = (x1) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        x1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        b2 b2Var = this.f10776e;
        android.support.v4.media.r rVar = b2Var.f10445g;
        if (rVar == null) {
            Context context = b2Var.f10441c;
            List<ResolveInfo> listQueryIntentServices = context.getPackageManager().queryIntentServices(new Intent("android.media.browse.MediaBrowserService"), PackageManager.ResolveInfoFlags.of(64L));
            gi.k.l(listQueryIntentServices, "packageManager.queryInte…          flags\n        )");
            Iterator<T> it = listQueryIntentServices.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!gi.k.d(((ResolveInfo) next).serviceInfo.packageName, b2Var.f10448j));
            ResolveInfo resolveInfo = (ResolveInfo) next;
            if (resolveInfo != null) {
                ServiceInfo serviceInfo = resolveInfo.serviceInfo;
                rVar = new android.support.v4.media.r(context, new ComponentName(serviceInfo.packageName, serviceInfo.name), b2Var);
            } else {
                rVar = null;
            }
        }
        b2Var.f10445g = rVar;
        return mm.n.f17980a;
    }
}
