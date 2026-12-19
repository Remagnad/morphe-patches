package dc;

import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.DisplayType;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public m f8673e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ItemData f8674h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f8675i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public DisplayType f8676j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f8677k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f8678l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ m f8679m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f8680n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(m mVar, Continuation continuation) {
        super(continuation);
        this.f8679m = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8678l = obj;
        this.f8680n |= Integer.MIN_VALUE;
        return this.f8679m.j(null, null, false, false, null, this);
    }
}
