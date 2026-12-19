package pf;

import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class j0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f20121e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public WorkspaceViewModel f20122h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f20123i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ItemData f20124j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f20125k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ ItemData f20126l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f20127m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20128n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ int f20129o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j0(ItemData itemData, kotlin.jvm.internal.z zVar, WorkspaceViewModel workspaceViewModel, int i6, Continuation continuation) {
        super(2, continuation);
        this.f20126l = itemData;
        this.f20127m = zVar;
        this.f20128n = workspaceViewModel;
        this.f20129o = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j0(this.f20126l, this.f20127m, this.f20128n, this.f20129o, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:18:0x006b  */
    /* JADX WARN: Code duplicated, block: B:20:0x007f  */
    /* JADX WARN: Code duplicated, block: B:27:0x00af A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:28:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:38:0x00c6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:39:0x0093 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:40:0x0089 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:41:0x0081 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:42:0x00ba A[EDGE_INSN: B:42:0x00ba->B:30:0x00ba BREAK  A[LOOP:0: B:16:0x0065->B:43:0x0065], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:44:0x0065 A[SYNTHETIC] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:23:0x0090 -> B:30:0x00ba). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:28:0x00b0 -> B:29:0x00b5). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:41:0x0081
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r26) {
        /*
            Method dump skipped, instruction units count: 312
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: pf.j0.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
