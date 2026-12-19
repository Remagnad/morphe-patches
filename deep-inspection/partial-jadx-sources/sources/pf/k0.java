package pf;

import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class k0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20145e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f20146h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ItemData f20147i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Integer f20148j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f20149k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ int f20150l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ lf.b0 f20151m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k0(WorkspaceViewModel workspaceViewModel, int i6, ItemData itemData, Integer num, int i10, int i11, lf.b0 b0Var, Continuation continuation) {
        super(2, continuation);
        this.f20145e = workspaceViewModel;
        this.f20146h = i6;
        this.f20147i = itemData;
        this.f20148j = num;
        this.f20149k = i10;
        this.f20150l = i11;
        this.f20151m = b0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k0(this.f20145e, this.f20146h, this.f20147i, this.f20148j, this.f20149k, this.f20150l, this.f20151m, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        k0 k0Var = (k0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        k0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FolderItem folderItem;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        WorkspaceViewModel workspaceViewModel = this.f20145e;
        IconItemDataCreator iconItemDataCreator = workspaceViewModel.f7615s;
        int i6 = this.f20146h;
        ItemData itemData = this.f20147i;
        lf.d0 d0Var = new lf.d0(iconItemDataCreator.createFolderItem(i6, (916 & 2) != 0 ? -1 : 0, (916 & 4) != 0 ? null : null, (916 & 8) != 0 ? "" : itemData.getTitle(), (916 & 16) == 0 ? null : null, (916 & 32) != 0 ? 0 : 0, (916 & 64) != 0 ? new LinkedHashMap() : null, (916 & 128) != 0 ? UserHandleWrapper.INSTANCE.getMyUserId() : 0, (916 & 256) != 0 ? IconItemDataCreator.AnonymousClass1.INSTANCE : null, (916 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? IconItemDataCreator.C02722.INSTANCE : new h0(workspaceViewModel, 1)), this.f20148j.intValue(), this.f20149k, this.f20150l);
        LogTagBuildersKt.info(workspaceViewModel, "FOLDER_CREATED : " + d0Var);
        Iterator<T> it = workspaceViewModel.f7618t.getHoneyData(ContainerType.FOLDER, itemData.getId()).iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            folderItem = d0Var.f16911m;
            if (!zHasNext) {
                break;
            }
            ItemData itemData2 = (ItemData) it.next();
            ObservableArrayList observableArrayList = workspaceViewModel.f7578e0;
            ArrayList<lf.i0> arrayList = new ArrayList();
            for (Object obj2 : observableArrayList) {
                if (((lf.i0) obj2).getItem().getId() == itemData2.getId()) {
                    arrayList.add(obj2);
                }
            }
            for (lf.i0 i0Var : arrayList) {
                d0Var.f16913o = i0Var.d();
                d0Var.f16914p = i0Var.e();
                workspaceViewModel.f7578e0.remove(i0Var);
                folderItem.getChildren().put(((lf.b0) i0Var).f16896m, Boxing.boxInt(itemData2.getRank()));
                LogTagBuildersKt.info(workspaceViewModel, "postPosition item remove : " + i0Var);
            }
        }
        HoneyDataSource honeyDataSource = workspaceViewModel.f7618t;
        lf.b0 b0Var = this.f20151m;
        ItemData honeyData = honeyDataSource.getHoneyData(b0Var.f16896m.getId());
        if (honeyData != null) {
            folderItem.getChildren().put(b0Var.f16896m, Boxing.boxInt(honeyData.getRank()));
        }
        workspaceViewModel.f7578e0.add(d0Var);
        LogTagBuildersKt.info(workspaceViewModel, "postPosition folder add : " + d0Var + ", " + folderItem.getChildren());
        return mm.n.f17980a;
    }
}
