package fa;

import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.DisplayType;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public List f10887e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public q f10888h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ItemGroupData f10889i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public DisplayType f10890j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Iterator f10891k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f10892l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f10893m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ q f10894n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ ItemGroupData f10895o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ CoroutineContext f10896p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ DisplayType f10897q;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(q qVar, ItemGroupData itemGroupData, CoroutineContext coroutineContext, DisplayType displayType, Continuation continuation) {
        super(2, continuation);
        this.f10894n = qVar;
        this.f10895o = itemGroupData;
        this.f10896p = coroutineContext;
        this.f10897q = displayType;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l(this.f10894n, this.f10895o, this.f10896p, this.f10897q, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x008f  */
    /* JADX WARN: Code duplicated, block: B:18:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:21:0x0104  */
    /* JADX WARN: Code duplicated, block: B:22:0x0106  */
    /* JADX WARN: Code duplicated, block: B:25:0x0121 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:36:0x012c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:37:0x00e5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:39:0x00c1 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:40:0x014a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:42:0x0089 A[SYNTHETIC] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x011f -> B:26:0x0122). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r19) {
        /*
            Method dump skipped, instruction units count: 332
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: fa.l.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
