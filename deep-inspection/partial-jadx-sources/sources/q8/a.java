package q8;

import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f20797e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c f20798h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(c cVar, Continuation continuation) {
        super(2, continuation);
        this.f20798h = cVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a aVar = new a(this.f20798h, continuation);
        aVar.f20797e = obj;
        return aVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a) create((Integer) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        int iIntValue;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f20797e;
        c cVar = this.f20798h;
        LogTagBuildersKt.info(cVar, "updated value : " + num);
        n nVar = n.f17980a;
        if (num == null || num.intValue() != 0) {
            if (num != null && num.intValue() == 1) {
                iIntValue = cVar.b().getInt("previous_mode", 1);
            }
            return nVar;
        }
        iIntValue = num.intValue();
        if (iIntValue != cVar.f20805k) {
            String strA = cVar.a();
            LogTagBuildersKt.info(cVar, "last used space name=".concat(strA));
            if (iIntValue == 0) {
                cVar.b().edit().putInt("previous_mode", gi.k.d(strA, HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME) ? 2 : 1).apply();
            } else {
                cVar.b().edit().remove("previous_mode").apply();
            }
            cVar.f20805k = iIntValue;
            cVar.c();
        }
        return nVar;
    }
}
