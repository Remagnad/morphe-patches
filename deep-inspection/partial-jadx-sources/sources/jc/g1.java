package jc;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class g1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15265e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15266h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ BaseItem f15267i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f15268j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ boolean f15269k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ boolean f15270l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g1(HotseatViewModel hotseatViewModel, BaseItem baseItem, int i6, boolean z2, boolean z3, Continuation continuation) {
        super(2, continuation);
        this.f15266h = hotseatViewModel;
        this.f15267i = baseItem;
        this.f15268j = i6;
        this.f15269k = z2;
        this.f15270l = z3;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g1(this.f15266h, this.f15267i, this.f15268j, this.f15269k, this.f15270l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Map<IconItem, Integer> children;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15265e;
        mm.n nVar = mm.n.f17980a;
        BaseItem baseItem = this.f15267i;
        HotseatViewModel hotseatViewModel = this.f15266h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            HotseatViewModel.j0(this.f15266h, true, this.f15269k, null, this.f15270l, null, false, 52);
            return nVar;
        }
        uh.a.l0(obj);
        gc.a aVar = hotseatViewModel.f6992k;
        int id2 = baseItem.getId();
        this.f15265e = 1;
        obj = ((dc.m) aVar).d(id2, this);
        if (obj == coroutine_suspended) {
            return coroutine_suspended;
        }
        fc.i cVar = (fc.i) obj;
        int size = this.f15268j;
        if (cVar != null) {
            if (cVar instanceof fc.f) {
                FolderItem folderItem = ((fc.f) cVar).f10981j;
                folderItem.getFolderEvent().setRemoveFolder(new q(hotseatViewModel, 5));
                folderItem.getChildren().clear();
                FolderItem folderItem2 = baseItem instanceof FolderItem ? (FolderItem) baseItem : null;
                if (folderItem2 != null && (children = folderItem2.getChildren()) != null) {
                    for (Map.Entry<IconItem, Integer> entry : children.entrySet()) {
                        folderItem.getChildren().put(entry.getKey(), Boxing.boxInt(entry.getValue().intValue()));
                    }
                }
            }
            if (cVar instanceof fc.d) {
                ((fc.d) cVar).f10977j.getLabel().setValue(hotseatViewModel.f6983e.getResources().getString(R.string.apps_button_label));
            }
        } else if (baseItem instanceof ShortcutItem) {
            cVar = new fc.e((ShortcutItem) baseItem, size);
        } else {
            if (!(baseItem instanceof AppItem)) {
                boolean z2 = baseItem instanceof PendingItem;
                return nVar;
            }
            cVar = new fc.c((AppItem) baseItem, size);
        }
        if (!hotseatViewModel.A()) {
            return nVar;
        }
        if (cVar.b() instanceof AppItem) {
            IconItem iconItemB = cVar.b();
            gi.k.k(iconItemB, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            gi.k.k(baseItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            AppItem appItem = (AppItem) baseItem;
            ((AppItem) iconItemB).setRunningTaskId(appItem.getRunningTaskId());
            IconItem iconItemB2 = cVar.b();
            gi.k.k(iconItemB2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            ((AppItem) iconItemB2).setRunningTaskIdList(appItem.getRunningTaskIdList());
        }
        ArrayList arrayList = hotseatViewModel.P;
        if (size > arrayList.size()) {
            size = arrayList.size();
        }
        hotseatViewModel.t(size, cVar);
        cVar.b().getDrag().setValue(Boxing.boxBoolean(true));
        this.f15265e = 2;
        if (hotseatViewModel.S.emit(nVar, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        HotseatViewModel.j0(this.f15266h, true, this.f15269k, null, this.f15270l, null, false, 52);
        return nVar;
    }
}
