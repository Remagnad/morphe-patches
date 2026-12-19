package hj;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.field.ItemType;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ z f13810e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(z zVar, Continuation continuation) {
        super(2, continuation);
        this.f13810e = zVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new u(this.f13810e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        u uVar = (u) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        uVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        z zVar = this.f13810e;
        LogTagBuildersKt.info(zVar, "reset icon cache");
        zVar.f13841z = true;
        zVar.A = true;
        AppsEdgeViewModel appsEdgeViewModel = zVar.f13824h;
        List listG = zVar.g();
        ArrayList arrayList = new ArrayList();
        for (Object obj2 : listG) {
            if (!gi.k.d(((AppsEdgeItem) obj2).getType(), ItemType.FOLDER.getValue())) {
                arrayList.add(obj2);
            }
        }
        appsEdgeViewModel.u(arrayList);
        List<Honey> honeys = zVar.f13825i.getHoneys();
        ArrayList<Honey> arrayList2 = new ArrayList();
        for (Object obj3 : honeys) {
            if (gi.k.d(((Honey) obj3).getType(), HoneyType.EDGE_FOLDER.getType())) {
                arrayList2.add(obj3);
            }
        }
        for (Honey honey : arrayList2) {
            gi.k.k(honey, "null cannot be cast to non-null type com.samsung.app.honeyspace.edge.appsedge.ui.folder.presentation.AppsEdgeFolderPot");
            ((yi.i) honey).refresh(1);
        }
        return mm.n.f17980a;
    }
}
