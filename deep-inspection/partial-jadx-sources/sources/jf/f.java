package jf;

import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.DisplayType;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public q f15536e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ItemData f15537h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f15538i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ItemGroupData f15539j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public DisplayType f15540k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f15541l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ q f15542m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f15543n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(q qVar, Continuation continuation) {
        super(continuation);
        this.f15542m = qVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15541l = obj;
        this.f15543n |= Integer.MIN_VALUE;
        return q.c(this.f15542m, null, null, null, false, null, this);
    }
}
