package ue;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.ui.common.iconview.PairAppsIconSupplier;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import com.honeyspace.ui.common.util.SplitBounds;
import com.honeyspace.ui.common.util.SplitBoundsKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class j1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ArrayList f23886e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskViewModel f23887h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ SplitBounds f23888i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ um.f f23889j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ List f23890k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j1(ArrayList arrayList, TaskViewModel taskViewModel, SplitBounds splitBounds, um.f fVar, List list, Continuation continuation) {
        super(2, continuation);
        this.f23886e = arrayList;
        this.f23887h = taskViewModel;
        this.f23888i = splitBounds;
        this.f23889j = fVar;
        this.f23890k = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j1(this.f23886e, this.f23887h, this.f23888i, this.f23889j, this.f23890k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        j1 j1Var = (j1) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        j1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        List<ee.a> listW0;
        Drawable drawable;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        TaskViewModel taskViewModel = this.f23887h;
        Context context = taskViewModel.f7356e;
        int iconSize = taskViewModel.f7367r.getRecent().getValue().getIconSize();
        ArrayList arrayList = this.f23886e;
        gi.k.m(arrayList, "<this>");
        gi.k.m(context, "context");
        SplitBounds splitBounds = this.f23888i;
        gi.k.m(splitBounds, "splitBounds");
        if (arrayList.size() == 1) {
            drawable = ((ee.a) arrayList.get(0)).f9703b;
        } else {
            boolean zIsLargeDisplay = TaskSceneExtensionKt.isLargeDisplay(context);
            re.b bVar = re.b.f21652f;
            if (bVar == null) {
                gi.k.Z("instance");
                throw null;
            }
            int layoutType = splitBounds.getLayoutType(zIsLargeDisplay, bVar.f21657e);
            if (arrayList.size() < 3) {
                listW0 = arrayList;
            } else if (SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 24)) {
                listW0 = splitBounds.getAppsStackedVertically() ? uh.a.P((ee.a) arrayList.get(2), (ee.a) arrayList.get(1), (ee.a) arrayList.get(0)) : uh.a.P((ee.a) arrayList.get(0), (ee.a) arrayList.get(1), (ee.a) arrayList.get(2));
            } else if (SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 48)) {
                listW0 = splitBounds.getAppsStackedVertically() ? uh.a.P((ee.a) arrayList.get(0), (ee.a) arrayList.get(1), (ee.a) arrayList.get(2)) : uh.a.P((ee.a) arrayList.get(2), (ee.a) arrayList.get(0), (ee.a) arrayList.get(1));
            } else if (SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 72)) {
                listW0 = splitBounds.getAppsStackedVertically() ? uh.a.P((ee.a) arrayList.get(1), (ee.a) arrayList.get(0), (ee.a) arrayList.get(2)) : uh.a.P((ee.a) arrayList.get(2), (ee.a) arrayList.get(1), (ee.a) arrayList.get(0));
            } else if (SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 96)) {
                listW0 = splitBounds.getAppsStackedVertically() ? uh.a.P((ee.a) arrayList.get(2), (ee.a) arrayList.get(0), (ee.a) arrayList.get(1)) : uh.a.P((ee.a) arrayList.get(1), (ee.a) arrayList.get(0), (ee.a) arrayList.get(2));
            } else {
                listW0 = nm.m.W0(arrayList);
            }
            ArrayList arrayList2 = new ArrayList(cn.n.u0(listW0, 10));
            for (ee.a aVar : listW0) {
                arrayList2.add(new mm.f(aVar.f9702a, aVar.f9703b));
            }
            drawable = new PairAppsIconSupplier(context, layoutType, arrayList2, iconSize).get();
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj2 : arrayList) {
            if (!TextUtils.isEmpty(((ee.a) obj2).f9704c)) {
                arrayList3.add(obj2);
            }
        }
        ArrayList arrayList4 = new ArrayList(cn.n.u0(arrayList3, 10));
        Iterator it = arrayList3.iterator();
        while (it.hasNext()) {
            arrayList4.add(((ee.a) it.next()).f9704c);
        }
        String strM0 = nm.m.M0(arrayList4, " / ", null, null, null, 62);
        List list = this.f23890k;
        ArrayList arrayList5 = new ArrayList(cn.n.u0(list, 10));
        Iterator it2 = list.iterator();
        while (it2.hasNext()) {
            arrayList5.add(Boxing.boxInt(((Task) it2.next()).key.f4893id));
        }
        this.f23889j.invoke(arrayList5, drawable, strM0);
        return mm.n.f17980a;
    }
}
