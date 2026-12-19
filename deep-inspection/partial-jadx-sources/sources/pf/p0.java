package pf;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class p0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WorkspaceViewModel f20221e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public FolderItem f20222h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f20223i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public AppItem f20224j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f20225k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ boolean f20226l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ BaseItem f20227m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ FolderItem f20228n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20229o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ lf.d0 f20230p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p0(boolean z2, BaseItem baseItem, FolderItem folderItem, WorkspaceViewModel workspaceViewModel, lf.d0 d0Var, Continuation continuation) {
        super(2, continuation);
        this.f20226l = z2;
        this.f20227m = baseItem;
        this.f20228n = folderItem;
        this.f20229o = workspaceViewModel;
        this.f20230p = d0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p0(this.f20226l, this.f20227m, this.f20228n, this.f20229o, this.f20230p, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x005d  */
    /* JADX WARN: Code duplicated, block: B:19:0x0098 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:20:0x0099  */
    /* JADX WARN: Code duplicated, block: B:23:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:26:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:28:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:31:0x00fd A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:32:0x00fe  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:32:0x00fe -> B:15:0x0057). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r21) {
        /*
            Method dump skipped, instruction units count: 333
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: pf.p0.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
