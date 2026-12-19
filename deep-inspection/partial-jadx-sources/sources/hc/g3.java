package hc;

import com.honeyspace.sdk.source.BadgeData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class g3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13293e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k3 f13294h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g3(k3 k3Var, Continuation continuation) {
        super(2, continuation);
        this.f13294h = k3Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g3 g3Var = new g3(this.f13294h, continuation);
        g3Var.f13293e = obj;
        return g3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        g3 g3Var = (g3) create((BadgeData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        g3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        BadgeData badgeData = (BadgeData) this.f13293e;
        Iterator it = nm.m.W0(this.f13294h.d().f7038v).iterator();
        while (it.hasNext()) {
            IconItem iconItem = ((yc.g) it.next()).f26073n;
            if (iconItem instanceof AppItem) {
                gi.k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                AppItem appItem = (AppItem) iconItem;
                if (gi.k.d(appItem.getComponent().getPackageName(), badgeData.getPackageKey().getPackageName()) && gi.k.d(appItem.getComponent().getUser(), badgeData.getPackageKey().getUser())) {
                    appItem.getBadgeCount().setValue(Boxing.boxInt(badgeData.getCount()));
                }
            }
        }
        return mm.n.f17980a;
    }
}
