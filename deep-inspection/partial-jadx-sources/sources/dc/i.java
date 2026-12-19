package dc;

import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.DisplayType;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public m f8681e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ItemData f8682h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f8683i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public DisplayType f8684j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f8685k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f8686l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ m f8687m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f8688n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(m mVar, Continuation continuation) {
        super(continuation);
        this.f8687m = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8686l = obj;
        this.f8688n |= Integer.MIN_VALUE;
        return this.f8687m.k(null, null, false, null, this);
    }
}
