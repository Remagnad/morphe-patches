package eb;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class l0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ FolderItem f9438e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(FolderItem folderItem, Continuation continuation) {
        super(2, continuation);
        this.f9438e = folderItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l0(this.f9438e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        l0 l0Var = (l0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        l0Var.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0083  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        FolderItem folderItem = this.f9438e;
        Map<IconItem, Integer> children = folderItem.getChildren();
        ArrayList arrayList = new ArrayList(children.size());
        Iterator<Map.Entry<IconItem, Integer>> it = children.entrySet().iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().getKey());
        }
        ArrayList<AppItem> arrayList2 = new ArrayList();
        for (Object obj2 : arrayList) {
            if (obj2 instanceof AppItem) {
                arrayList2.add(obj2);
            }
        }
        int iIntValue = 0;
        for (AppItem appItem : arrayList2) {
            if (!linkedHashSet.contains(appItem.getComponent())) {
                IconState value = appItem.getIconState().getValue();
                if (value != null) {
                    z2 = value.isGrayOrDimState();
                }
                if (!z2) {
                    Integer value2 = appItem.getBadgeCount().getValue();
                    if (value2 == null) {
                        value2 = Boxing.boxInt(0);
                    }
                    gi.k.l(value2, "it.badgeCount.value ?: 0");
                    iIntValue += value2.intValue();
                    linkedHashSet.add(appItem.getComponent());
                }
            }
        }
        folderItem.getBadgeCount().setValue(Boxing.boxInt(iIntValue));
        return mm.n.f17980a;
    }
}
