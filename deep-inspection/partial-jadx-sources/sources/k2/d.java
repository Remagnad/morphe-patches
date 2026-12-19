package k2;

import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.android.quickstep.RecentsActivity;
import com.facebook.shimmer.ShimmerFrameLayout;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceComponentVersion;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskScene.TaskSceneView;
import com.honeyspace.ui.honeypots.homescreen.presentation.HomeView;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskListContainerView;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.workspace.presentation.DeletePageLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.sec.android.app.launcher.apppicker.AppPickerActivity;
import f9.c1;
import gi.k;
import ie.q1;
import ie.s;
import ie.u;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import jf.q;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;
import of.h;
import u9.l;
import ue.j;
import ue.o;
import vc.i;
import xb.m0;

/* JADX INFO: loaded from: classes.dex */
public final class d implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16031e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f16032h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f16033i;

    public /* synthetic */ d(int i6, Object obj, Object obj2) {
        this.f16031e = i6;
        this.f16032h = obj;
        this.f16033i = obj2;
    }

    public final Object a(Drawable drawable, Continuation continuation) {
        n nVar = n.f17980a;
        int i6 = this.f16031e;
        Object obj = this.f16033i;
        Object obj2 = this.f16032h;
        switch (i6) {
            case 0:
                Object objWithContext = BuildersKt.withContext(Dispatchers.getMain(), new c((ImageView) obj2, drawable, (ShimmerFrameLayout) obj, null), continuation);
                return objWithContext == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithContext : nVar;
            default:
                ((androidx.picker.features.observable.e) obj).b(l2.b.f16673i[0], drawable);
                Object objEmit = ((FlowCollector) obj2).emit(drawable, continuation);
                return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : nVar;
        }
    }

    public final Object b(List list, Continuation continuation) {
        n nVar = n.f17980a;
        int i6 = this.f16031e;
        Object obj = this.f16033i;
        Object obj2 = this.f16032h;
        switch (i6) {
            case 8:
                o oVar = (o) obj2;
                LogTagBuildersKt.info(oVar, "collect getAllTaskLockData = " + list);
                mm.f[] fVarArr = {new mm.f(Boxing.boxInt(0), new ArrayList())};
                androidx.collection.b bVar = new androidx.collection.b(1);
                mm.f fVar = fVarArr[0];
                bVar.put(fVar.f17966e, fVar.f17967h);
                ArrayList<mm.f> arrayList = new ArrayList();
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    mm.f fVarD = uh.a.D(((ee.c) it.next()).f9711a);
                    if (fVarD != null) {
                        arrayList.add(fVarD);
                    }
                }
                for (mm.f fVar2 : arrayList) {
                    int iIntValue = ((Number) fVar2.f17966e).intValue();
                    String str = (String) fVar2.f17967h;
                    Object objBoxInt = Boxing.boxInt(iIntValue);
                    List listC = (List) bVar.get(Boxing.boxInt(iIntValue));
                    if (listC != null) {
                        listC.add(str);
                    } else {
                        listC = uh.a.c(str);
                    }
                    bVar.put(objBoxInt, listC);
                }
                BuildersKt__Builders_commonKt.launch$default((CoroutineScope) obj, oVar.f23930h, null, new j(oVar, bVar, null), 2, null);
                break;
            default:
                Iterator it2 = list.iterator();
                while (it2.hasNext()) {
                    c1 c1Var = (c1) it2.next();
                    z zVar = (z) obj2;
                    Object obj3 = zVar.f16619e;
                    String str2 = ((sl.b) obj).f22623i;
                    zVar.f16619e = obj3 + str2 + str2 + c1Var.f10464a + ParserConstants.NEW_LINE;
                }
                break;
        }
        return nVar;
    }

    public final n c(HoneySpaceComponentVersion honeySpaceComponentVersion) {
        n nVar = n.f17980a;
        int i6 = this.f16031e;
        Object obj = this.f16033i;
        Object obj2 = this.f16032h;
        switch (i6) {
            case 2:
                if (!k.d((HoneySpaceComponentVersion) obj2, honeySpaceComponentVersion)) {
                    RecentsActivity recentsActivity = (RecentsActivity) obj;
                    LogTagBuildersKt.info(recentsActivity, "space component updated!");
                    recentsActivity.recreate();
                }
                break;
            default:
                if (!k.d((HoneySpaceComponentVersion) obj2, honeySpaceComponentVersion)) {
                    AppPickerActivity appPickerActivity = (AppPickerActivity) obj;
                    LogTagBuildersKt.info(appPickerActivity, "space component updated!");
                    appPickerActivity.recreate();
                }
                break;
        }
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0033  */
    /* JADX WARN: Code duplicated, block: B:28:0x0086  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        rh.a command;
        n nVar;
        h hVar;
        pf.g gVar;
        n nVar2 = n.f17980a;
        int i6 = this.f16031e;
        int i10 = 0;
        z = false;
        boolean z2 = false;
        Object obj2 = this.f16033i;
        Object obj3 = this.f16032h;
        switch (i6) {
            case 0:
                return a((Drawable) obj, continuation);
            case 1:
                return a((Drawable) obj, continuation);
            case 2:
                c((HoneySpaceComponentVersion) obj);
                return nVar2;
            case 3:
                wh.b bVar = (wh.b) obj;
                u9.o oVar = (u9.o) obj3;
                LogTagBuildersKt.info(oVar, "onBind: collectCommandView=" + bVar + " " + ((bVar == null || (command = bVar.getCommand()) == null) ? null : command.f21767a));
                Object objWithContext = BuildersKt.withContext(Dispatchers.getMain(), new l(oVar, bVar, (u9.c) obj2, null), continuation);
                return objWithContext == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithContext : nVar2;
            case 4:
                MotionEvent motionEvent = (MotionEvent) obj;
                LogTagBuildersKt.info((HomeView) obj3, "gestureTouchEventTracker touch event : " + motionEvent.getAction());
                int action = motionEvent.getAction();
                if (action == 0) {
                    ((m0) obj2).F = true;
                } else if (action == 1 || action == 3) {
                    ((m0) obj2).F = false;
                }
                HomeView homeView = ((m0) obj2).f25368x;
                if (homeView != null) {
                    homeView.dispatchTouchEvent(motionEvent);
                    return nVar2;
                }
                k.Z("homeView");
                throw null;
            case 5:
                i iVar = (i) obj3;
                RecentStyler recentStyler = iVar.f24459l;
                MutableStateFlow<RecentStyler.RecentStyleData> recent = recentStyler.getRecent();
                FrameLayout frameLayout = ((sc.j) obj2).f22452k;
                k.l(frameLayout, "recentContainer");
                recentStyler.setRecentStyleData(recent, ViewExtensionKt.getViewScope(frameLayout), iVar.getContext());
                return nVar2;
            case 6:
                boolean zBooleanValue = ((Boolean) obj).booleanValue();
                ie.n nVar3 = (ie.n) obj3;
                TaskListViewModel taskListViewModel = nVar3.f14416k;
                if (taskListViewModel == null) {
                    k.Z("taskListViewModel");
                    throw null;
                }
                LogTagBuildersKt.info(nVar3, "scrollInitComplete: " + zBooleanValue + ", addComplete: " + taskListViewModel.f7314c0);
                if (zBooleanValue) {
                    ie.o oVar2 = nVar3.f14415j;
                    if (oVar2 == null) {
                        k.Z("recentViewController");
                        throw null;
                    }
                    u uVar = (u) oVar2;
                    ArrayList arrayList = new ArrayList();
                    ArrayList arrayList2 = new ArrayList();
                    ArrayList arrayList3 = new ArrayList();
                    ArrayList arrayList4 = new ArrayList();
                    ie.f fVar = uVar.f14482m;
                    if (fVar == null) {
                        k.Z("rv");
                        throw null;
                    }
                    int childCount = fVar.getChildCount();
                    int i11 = 0;
                    while (i11 < childCount) {
                        ie.f fVar2 = uVar.f14482m;
                        if (fVar2 == null) {
                            k.Z("rv");
                            throw null;
                        }
                        View childAt = fVar2.getChildAt(i11);
                        childAt.setTranslationX(0.0f);
                        childAt.setTranslationY(0.0f);
                        TaskView taskView = (TaskView) childAt;
                        arrayList2.add(Integer.valueOf(taskView.getTasks().get(i10).key.f4893id));
                        int[] iArr = new int[2];
                        TaskSceneView taskSceneView = taskView.getTaskSceneView();
                        taskSceneView.getLocationOnScreen(iArr);
                        int measuredWidth = (int) (taskSceneView.getMeasuredWidth() * taskView.getScaleX());
                        int measuredHeight = (int) (taskSceneView.getMeasuredHeight() * taskView.getScaleY());
                        n nVar4 = nVar2;
                        int i12 = iArr[0];
                        int i13 = iArr[1];
                        arrayList.add(new Rect(i12, i13, measuredWidth + i12, measuredHeight + i13));
                        arrayList3.add(Float.valueOf(taskView.getAlpha()));
                        arrayList4.add(Float.valueOf(taskView.getTaskSceneView().getColorFilter()));
                        i11++;
                        childCount = childCount;
                        nVar2 = nVar4;
                        i10 = 0;
                    }
                    nVar = nVar2;
                    LogTagBuildersKt.info(uVar, "sendTaskViewRect: " + arrayList + ", key: " + arrayList2 + ", alpha: " + arrayList3);
                    ie.f fVar3 = uVar.f14482m;
                    if (fVar3 == null) {
                        k.Z("rv");
                        throw null;
                    }
                    BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(fVar3), uVar.f14476e, null, new s(uVar, arrayList2, arrayList, arrayList3, arrayList4, null), 2, null);
                    TaskListViewModel taskListViewModel2 = nVar3.f14416k;
                    if (taskListViewModel2 == null) {
                        k.Z("taskListViewModel");
                        throw null;
                    }
                    taskListViewModel2.m();
                    CoroutineScopeKt.cancel$default((CoroutineScope) obj2, null, 1, null);
                } else {
                    nVar = nVar2;
                    TaskListViewModel taskListViewModel3 = nVar3.f14416k;
                    if (taskListViewModel3 == null) {
                        k.Z("taskListViewModel");
                        throw null;
                    }
                    if (taskListViewModel3.f7314c0) {
                        ie.o oVar3 = nVar3.f14415j;
                        if (oVar3 == null) {
                            k.Z("recentViewController");
                            throw null;
                        }
                        ((u) oVar3).f();
                    } else {
                        taskListViewModel3.f7315d0 = true;
                    }
                }
                return nVar;
            case 7:
                Integer num = (Integer) obj;
                q1 q1Var = (q1) obj3;
                if (num != null && num.intValue() == 1) {
                    z2 = true;
                }
                q1Var.f14453v = z2;
                TaskListContainerView taskListContainerView = q1Var.A;
                if (taskListContainerView == null) {
                    k.Z("containerView");
                    throw null;
                }
                boolean zA = q1.a(q1Var);
                de.a aVar = ((de.k) obj2).f8795e;
                k.l(aVar, "clearAllContainer");
                taskListContainerView.b(zA, aVar, q1Var.f14454x, q1Var.w, q1Var.f14455y, q1Var.f14456z);
                return nVar2;
            case 8:
                b((List) obj, continuation);
                return nVar2;
            case 9:
                if (continuation instanceof h) {
                    hVar = (h) continuation;
                    int i14 = hVar.f19082h;
                    if ((i14 & Integer.MIN_VALUE) != 0) {
                        hVar.f19082h = i14 - Integer.MIN_VALUE;
                    } else {
                        hVar = new h(this, continuation);
                    }
                } else {
                    hVar = new h(this, continuation);
                }
                Object obj4 = hVar.f19081e;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i15 = hVar.f19082h;
                if (i15 != 0) {
                    if (i15 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj4);
                    return nVar2;
                }
                uh.a.l0(obj4);
                FlowCollector flowCollector = (FlowCollector) obj3;
                if (((((Number) obj).floatValue() == ((DeletePageLayout) obj2).f7454o ? (char) 1 : (char) 0) ^ 1) == 0) {
                    return nVar2;
                }
                hVar.f19082h = 1;
                return flowCollector.emit(obj, hVar) == coroutine_suspended ? coroutine_suspended : nVar2;
            case 10:
                if (continuation instanceof pf.g) {
                    gVar = (pf.g) continuation;
                    int i16 = gVar.f20077h;
                    if ((i16 & Integer.MIN_VALUE) != 0) {
                        gVar.f20077h = i16 - Integer.MIN_VALUE;
                    } else {
                        gVar = new pf.g(this, continuation);
                    }
                } else {
                    gVar = new pf.g(this, continuation);
                }
                Object obj5 = gVar.f20076e;
                Object coroutine_suspended2 = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i17 = gVar.f20077h;
                if (i17 != 0) {
                    if (i17 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj5);
                    return nVar2;
                }
                uh.a.l0(obj5);
                ((Number) obj).intValue();
                Integer numBoxInt = Boxing.boxInt(((q) ((WorkspaceFastRecyclerViewModel) obj2).f7539h).n().size());
                gVar.f20077h = 1;
                return ((FlowCollector) obj3).emit(numBoxInt, gVar) == coroutine_suspended2 ? coroutine_suspended2 : nVar2;
            case 11:
                c((HoneySpaceComponentVersion) obj);
                return nVar2;
            default:
                b((List) obj, continuation);
                return nVar2;
        }
    }
}
