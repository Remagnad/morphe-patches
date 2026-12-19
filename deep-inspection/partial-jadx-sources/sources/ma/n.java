package ma;

import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17639e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ItemData f17640h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f17641i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.x f17642j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.x f17643k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(ApplistViewModel applistViewModel, ItemData itemData, int i6, kotlin.jvm.internal.x xVar, kotlin.jvm.internal.x xVar2, Continuation continuation) {
        super(2, continuation);
        this.f17639e = applistViewModel;
        this.f17640h = itemData;
        this.f17641i = i6;
        this.f17642j = xVar;
        this.f17643k = xVar2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n(this.f17639e, this.f17640h, this.f17641i, this.f17642j, this.f17643k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        n nVar = (n) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar2 = mm.n.f17980a;
        nVar.invokeSuspend(nVar2);
        return nVar2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ApplistViewModel applistViewModel = this.f17639e;
        IconItemDataCreator iconItemDataCreator = applistViewModel.f6662k;
        ItemData itemData = this.f17640h;
        ha.d dVar = new ha.d(iconItemDataCreator.createFolderItem(this.f17641i, (916 & 2) != 0 ? -1 : 0, (916 & 4) != 0 ? null : null, (916 & 8) != 0 ? "" : itemData.getTitle(), (916 & 16) == 0 ? null : null, (916 & 32) != 0 ? 0 : 0, (916 & 64) != 0 ? new LinkedHashMap() : null, (916 & 128) != 0 ? UserHandleWrapper.INSTANCE.getMyUserId() : 0, (916 & 256) != 0 ? IconItemDataCreator.AnonymousClass1.INSTANCE : new l(applistViewModel, 0), (916 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? IconItemDataCreator.C02722.INSTANCE : new m(applistViewModel, 0)), this.f17642j.f16617e, this.f17643k.f16617e);
        LogTagBuildersKt.info(applistViewModel, "FOLDER_CREATED : " + dVar);
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = applistViewModel.f6665l.getHoneyData(ContainerType.FOLDER, itemData.getId()).iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            ObservableArrayList observableArrayList = applistViewModel.C;
            FolderItem folderItem = dVar.f12936e;
            if (!zHasNext) {
                ApplistViewModel.d0(this.f17639e, arrayList, new ArrayList(), true, false, false, 112);
                LogTagBuildersKt.info(applistViewModel, "postPosition folder add : " + dVar + ", " + folderItem.getChildren());
                observableArrayList.add(dVar);
                applistViewModel.l0(false, true);
                return mm.n.f17980a;
            }
            ItemData itemData2 = (ItemData) it.next();
            ArrayList<ha.e> arrayList2 = new ArrayList();
            for (Object obj2 : observableArrayList) {
                if (((ha.e) obj2).c().getId() == itemData2.getId()) {
                    arrayList2.add(obj2);
                }
            }
            for (ha.e eVar : arrayList2) {
                observableArrayList.remove(eVar);
                arrayList.add(eVar);
                LogTagBuildersKt.info(applistViewModel, "postPosition item remove : " + eVar);
                folderItem.getChildren().put(eVar.c(), Boxing.boxInt(itemData2.getRank()));
            }
        }
    }
}
