package s9;

import android.content.Context;
import com.honeyspace.search.ui.honeypot.presentation.content.ContentsViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.AwaitKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class w0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22318e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f22319h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ List f22320i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ContentsViewModel f22321j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Context f22322k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w0(Context context, ContentsViewModel contentsViewModel, List list, Continuation continuation) {
        super(2, continuation);
        this.f22320i = list;
        this.f22321j = contentsViewModel;
        this.f22322k = context;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        w0 w0Var = new w0(this.f22322k, this.f22321j, this.f22320i, continuation);
        w0Var.f22319h = obj;
        return w0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((w0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22318e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.f22319h;
            List list = this.f22320i;
            ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
            Iterator it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new v0(this.f22321j, this.f22322k, (c9.w0) it.next(), null), 3, null));
            }
            this.f22318e = 1;
            obj = AwaitKt.awaitAll(arrayList, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return obj;
    }
}
