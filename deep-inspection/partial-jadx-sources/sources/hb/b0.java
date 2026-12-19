package hb;

import com.honeyspace.sdk.source.entity.PackageOperation;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendFunction;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class b0 extends kotlin.jvm.internal.j implements um.e, SuspendFunction {
    public b0(Object obj) {
        super(2, obj, i0.class, "handlePackageEvent", "handlePackageEvent(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;");
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i0) this.receiver).y0((PackageOperation) obj, (Continuation) obj2);
    }
}
