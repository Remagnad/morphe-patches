package ab;

import androidx.appcompat.widget.b3;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ i f324e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f325h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f326i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f327j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(i iVar, int i6, int i10, int i11, Continuation continuation) {
        super(2, continuation);
        this.f324e = iVar;
        this.f325h = i6;
        this.f326i = i10;
        this.f327j = i11;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f324e, this.f325h, this.f326i, this.f327j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        i iVar = this.f324e;
        HoneyDataSource honeyDataSource = iVar.f336i;
        int i6 = this.f325h;
        ItemData honeyData = honeyDataSource.getHoneyData(i6);
        n nVar = n.f17980a;
        if (honeyData != null) {
            StringBuilder sbF = b3.f("updateColor() ", i6, " ");
            int i10 = this.f326i;
            sbF.append(i10);
            sbF.append(" ");
            int i11 = this.f327j;
            sbF.append(i11);
            LogTagBuildersKt.info(iVar, sbF.toString());
            if (honeyData.getColor() == i10 && honeyData.getOptions() == i11) {
                return nVar;
            }
            honeyData.setColor(i10);
            honeyData.setOptions(i11);
            iVar.f336i.updateItem(honeyData);
        }
        return nVar;
    }
}
