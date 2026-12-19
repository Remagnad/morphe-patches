package p8;

import android.content.Context;
import android.util.Log;
import com.honeyspace.gesture.presentation.TaskListContainer;
import java.util.function.Consumer;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e implements Consumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f19768a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f19769b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f19770c;

    public /* synthetic */ e(int i6, Object obj, Object obj2) {
        this.f19768a = i6;
        this.f19769b = obj;
        this.f19770c = obj2;
    }

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        int i6 = this.f19768a;
        Object obj2 = this.f19770c;
        Object obj3 = this.f19769b;
        switch (i6) {
            case 0:
                w wVar = (w) obj3;
                Context context = (Context) obj2;
                Boolean bool = (Boolean) obj;
                gi.k.m(wVar, "this$0");
                gi.k.m(context, "$context");
                CoroutineScope coroutineScope = wVar.f19901h;
                if (coroutineScope != null) {
                    BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new n(wVar, context, bool, null), 3, null);
                }
                break;
            case 1:
                ((TaskListContainer) obj3).lambda$forEachVisiblePage$1((Consumer) obj2, (Integer) obj);
                break;
            default:
                f9.s sVar = (f9.s) obj3;
                ProducerScope producerScope = (ProducerScope) obj2;
                Boolean bool2 = (Boolean) obj;
                Log.i(sVar.f10698b, "close by fold: " + bool2);
                gi.k.l(bool2, "isFold");
                if (bool2.booleanValue()) {
                    BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain()), null, null, new f9.q(sVar, null), 3, null);
                }
                producerScope.mo204trySendJP2dKIU(bool2);
                break;
        }
    }
}
