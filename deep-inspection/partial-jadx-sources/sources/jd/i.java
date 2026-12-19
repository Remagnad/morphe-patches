package jd;

import android.content.Context;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.RecentTaskDataSource;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.util.GroupTask;
import com.honeyspace.ui.common.util.PackageUtils;
import com.honeyspace.ui.common.wrapper.RoleManagerWrapper;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CopyOnWriteArraySet;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class i implements pd.a, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f15489e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final RecentTaskDataSource f15490h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneySystemSource f15491i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final IconItemDataCreator f15492j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CoroutineScope f15493k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final CoroutineDispatcher f15494l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final kd.d f15495m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f15496n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final CopyOnWriteArraySet f15497o;

    @Inject
    public i(@ApplicationContext Context context, RecentTaskDataSource recentTaskDataSource, HoneySystemSource honeySystemSource, IconItemDataCreator iconItemDataCreator, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, kd.d dVar) {
        k.m(context, "context");
        k.m(recentTaskDataSource, "recentTaskDataSource");
        k.m(honeySystemSource, "honeySystemSource");
        k.m(iconItemDataCreator, "iconItemDataCreator");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "dispatcher");
        k.m(dVar, "suggestedItemsFacade");
        this.f15489e = context;
        this.f15490h = recentTaskDataSource;
        this.f15491i = honeySystemSource;
        this.f15492j = iconItemDataCreator;
        this.f15493k = coroutineScope;
        this.f15494l = coroutineDispatcher;
        this.f15495m = dVar;
        this.f15496n = "SuggestedAppsRepositoryImpl";
        this.f15497o = new CopyOnWriteArraySet();
    }

    /* JADX WARN: Code duplicated, block: B:40:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public static final Object a(i iVar, boolean z2, int i6, Continuation continuation) {
        a aVar;
        int i10;
        boolean z3;
        i iVar2;
        boolean z9;
        i iVar3;
        int i11;
        iVar.getClass();
        if (continuation instanceof a) {
            aVar = (a) continuation;
            int i12 = aVar.f15462m;
            if ((i12 & Integer.MIN_VALUE) != 0) {
                aVar.f15462m = i12 - Integer.MIN_VALUE;
            } else {
                aVar = new a(iVar, continuation);
            }
        } else {
            aVar = new a(iVar, continuation);
        }
        Object objC = aVar.f15460k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i13 = aVar.f15462m;
        boolean z10 = false;
        z10 = false;
        int i14 = 1;
        if (i13 != 0) {
            if (i13 == 1) {
                i6 = aVar.f15459j;
                z2 = aVar.f15457h;
                iVar = aVar.f15456e;
                uh.a.l0(objC);
            } else if (i13 == 2) {
                z9 = aVar.f15458i;
                i11 = aVar.f15459j;
                z3 = aVar.f15457h;
                iVar3 = aVar.f15456e;
                uh.a.l0(objC);
                i10 = i11;
                iVar2 = iVar3;
                kd.d dVar = iVar2.f15495m;
                aVar.f15456e = iVar2;
                aVar.f15457h = z9;
                aVar.f15462m = 3;
                objC = dVar.c(z3, z9, i10, aVar);
                if (objC == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i13 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                z9 = aVar.f15457h;
                iVar2 = aVar.f15456e;
                uh.a.l0(objC);
            }
            ArrayList arrayList = (ArrayList) objC;
            LogTagBuildersKt.info(iVar2, "fetchSuggestedApps() end: " + arrayList.size() + ", isDPSAvailable: " + z9);
            return arrayList;
        }
        uh.a.l0(objC);
        LogTagBuildersKt.info(iVar, "fetchSuggestedApps()");
        Flow flowFlowOn = FlowKt.flowOn(FlowKt.flow(new g(iVar, null)), iVar.f15494l);
        b bVar = new b(iVar, z10 ? 1 : 0);
        aVar.f15456e = iVar;
        aVar.f15457h = z2;
        aVar.f15459j = i6;
        aVar.f15462m = 1;
        if (flowFlowOn.collect(bVar, aVar) == coroutine_suspended) {
            return coroutine_suspended;
        }
        Context context = iVar.f15489e;
        k.m(context, "context");
        if (PackageUtils.INSTANCE.isAppEnabled(context, "com.google.android.as") && RoleManagerWrapper.INSTANCE.isDefaultHome(context)) {
            z10 = true;
        }
        if (z10) {
            Flow flowFlowOn2 = FlowKt.flowOn(FlowKt.flow(new e(iVar, null)), iVar.f15494l);
            b bVar2 = new b(iVar, i14);
            aVar.f15456e = iVar;
            aVar.f15457h = z2;
            aVar.f15459j = i6;
            aVar.f15458i = z10;
            aVar.f15462m = 2;
            if (flowFlowOn2.collect(bVar2, aVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
            iVar3 = iVar;
            z9 = z10;
            int i15 = i6;
            z3 = z2;
            i11 = i15;
            i10 = i11;
            iVar2 = iVar3;
        } else {
            i10 = i6;
            z3 = z2;
            iVar2 = iVar;
            z9 = z10;
        }
        kd.d dVar2 = iVar2.f15495m;
        aVar.f15456e = iVar2;
        aVar.f15457h = z9;
        aVar.f15462m = 3;
        objC = dVar2.c(z3, z9, i10, aVar);
        if (objC == coroutine_suspended) {
            return coroutine_suspended;
        }
        ArrayList arrayList2 = (ArrayList) objC;
        LogTagBuildersKt.info(iVar2, "fetchSuggestedApps() end: " + arrayList2.size() + ", isDPSAvailable: " + z9);
        return arrayList2;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object b(i iVar, Continuation continuation) {
        d dVar;
        iVar.getClass();
        if (continuation instanceof d) {
            dVar = (d) continuation;
            int i6 = dVar.f15475j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                dVar.f15475j = i6 - Integer.MIN_VALUE;
            } else {
                dVar = new d(iVar, continuation);
            }
        } else {
            dVar = new d(iVar, continuation);
        }
        Object recentTaskData$default = dVar.f15473h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = dVar.f15475j;
        if (i10 == 0) {
            uh.a.l0(recentTaskData$default);
            dVar.f15472e = iVar;
            dVar.f15475j = 1;
            recentTaskData$default = RecentTaskDataSource.DefaultImpls.getRecentTaskData$default(iVar.f15490h, false, dVar, 1, null);
            if (recentTaskData$default == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            iVar = dVar.f15472e;
            uh.a.l0(recentTaskData$default);
        }
        return GroupTask.Companion.convertTaskList((List) recentTaskData$default, iVar.f15489e);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0063  */
    /* JADX WARN: Code duplicated, block: B:25:0x0099  */
    /* JADX WARN: Code duplicated, block: B:27:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:30:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:32:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:37:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:39:0x0105 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:40:0x0106  */
    /* JADX WARN: Code duplicated, block: B:42:0x0116  */
    /* JADX WARN: Code duplicated, block: B:46:0x0070 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:47:0x007d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:49:0x005d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:50:0x005d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:54:0x00ba A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:34:0x00bd -> B:35:0x00c7). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:40:0x0106 -> B:41:0x0108). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object c(kotlin.coroutines.Continuation r15) {
        /*
            Method dump skipped, instruction units count: 288
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: jd.i.c(kotlin.coroutines.Continuation):java.lang.Object");
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f15496n;
    }
}
