package pf;

import android.content.pm.LauncherActivityInfo;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WorkspaceViewModel f20264e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ComponentKey f20265h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public LauncherActivityInfo f20266i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f20267j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Object f20268k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f20269l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20270m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ LauncherActivityInfo f20271n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ ComponentKey f20272o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(WorkspaceViewModel workspaceViewModel, LauncherActivityInfo launcherActivityInfo, ComponentKey componentKey, Continuation continuation) {
        super(2, continuation);
        this.f20270m = workspaceViewModel;
        this.f20271n = launcherActivityInfo;
        this.f20272o = componentKey;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new u(this.f20270m, this.f20271n, this.f20272o, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((u) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x009b  */
    /* JADX WARN: Code duplicated, block: B:23:0x00b8 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:25:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:26:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:28:0x00c9 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:29:0x00ca  */
    /* JADX WARN: Code duplicated, block: B:31:0x00e0 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:32:0x00e1  */
    /* JADX WARN: Code duplicated, block: B:35:0x0120 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:36:0x0121  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:23:0x00b8 -> B:38:0x012f). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:25:0x00bc -> B:38:0x012f). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:36:0x0121 -> B:37:0x0125). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:63:0x01ee -> B:46:0x0163). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r19) {
        /*
            Method dump skipped, instruction units count: 503
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: pf.u.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
