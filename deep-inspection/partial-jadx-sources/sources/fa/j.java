package fa;

import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.DisplayType;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public q f10878e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ItemData f10879h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f10880i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public DisplayType f10881j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f10882k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f10883l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ q f10884m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f10885n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(q qVar, Continuation continuation) {
        super(continuation);
        this.f10884m = qVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f10883l = obj;
        this.f10885n |= Integer.MIN_VALUE;
        return this.f10884m.p(null, null, 0, null, false, this);
    }
}
