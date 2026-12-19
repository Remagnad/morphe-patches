package hj;

import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation.AppsEdgeRecyclerView;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13746e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ z f13747h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ m0 f13748i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(z zVar, m0 m0Var, Continuation continuation) {
        super(2, continuation);
        this.f13747h = zVar;
        this.f13748i = m0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j jVar = new j(this.f13747h, this.f13748i, continuation);
        jVar.f13746e = obj;
        return jVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j) create((List) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        AppsEdgeRecyclerView appsEdgeRecyclerView;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        List list = (List) this.f13746e;
        z zVar = this.f13747h;
        LogTagBuildersKt.info(zVar, "createFavoriteAdapter update: favoriteItems = " + list);
        zVar.f13841z = false;
        boolean zIsEmpty = list.isEmpty();
        mm.n nVar = mm.n.f17980a;
        if (zIsEmpty) {
            return nVar;
        }
        zVar.f13836t.A = false;
        boolean z2 = zVar.f13826j;
        m0 m0Var = this.f13748i;
        if (z2 && zVar.f13838v != ((Number) zVar.f13824h.f7784y.getValue()).intValue()) {
            int iIntValue = ((Number) zVar.f13824h.f7784y.getValue()).intValue();
            zVar.f13838v = iIntValue;
            LogTagBuildersKt.info(zVar, "update: girdSpan=" + iIntValue);
            m0Var.b(null);
            List<Honey> honeys = zVar.f13825i.getHoneys();
            ArrayList<Honey> arrayList = new ArrayList();
            for (Object obj2 : honeys) {
                if (gi.k.d(((Honey) obj2).getType(), HoneyType.EDGE_FOLDER.getType())) {
                    arrayList.add(obj2);
                }
            }
            for (Honey honey : arrayList) {
                if (zVar.f13825i.contains(honey)) {
                    HoneyPot.removeHoney$default(zVar.f13825i, honey, false, 2, null);
                }
            }
        }
        zVar.f13824h.T.clear();
        ArrayList arrayList2 = zVar.f13824h.T;
        ArrayList arrayList3 = new ArrayList();
        ej.a aVar = zVar.f13830n;
        if (aVar != null && (appsEdgeRecyclerView = aVar.f9854m) != null) {
            Iterator it = k9.a.B(appsEdgeRecyclerView).iterator();
            while (it.hasNext()) {
                Object tag = ((View) it.next()).getTag();
                AppsEdgeItem appsEdgeItem = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
                if (appsEdgeItem != null) {
                    arrayList3.add(appsEdgeItem);
                }
            }
        }
        arrayList2.addAll(nm.m.W0(arrayList3));
        m0Var.b(list);
        gi.k.f12239i = zVar.f13824h.e();
        MutableStateFlow state = HoneySharedDataKt.getState(zVar.f13828l, "FavoriteCount");
        if (state != null) {
            ArrayList arrayList4 = new ArrayList();
            for (Object obj3 : list) {
                if (!((AppsEdgeItem) obj3).isEmpty()) {
                    arrayList4.add(obj3);
                }
            }
            state.setValue(Boxing.boxInt(arrayList4.size()));
        }
        if (zVar.f13840y) {
            zVar.f13824h.y(zVar.g());
        }
        return nVar;
    }
}
