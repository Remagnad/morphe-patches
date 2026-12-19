package jf;

import com.honeyspace.sdk.database.entity.PostPositionHomeData;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.entity.ComponentKey;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public List f15595e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f15596h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public q f15597i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f15598j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ComponentKey f15599k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Iterator f15600l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public PostPositionHomeData f15601m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f15602n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ DisplayType f15603o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ q f15604p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(DisplayType displayType, q qVar, Continuation continuation) {
        super(2, continuation);
        this.f15603o = displayType;
        this.f15604p = qVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m(this.f15603o, this.f15604p, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x005b  */
    /* JADX WARN: Code duplicated, block: B:24:0x009f  */
    /* JADX WARN: Code duplicated, block: B:38:0x0159 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:39:0x00bd A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:43:0x0099 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:47:0x0069 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:49:0x0075 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:50:0x008e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:52:0x0055 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:53:0x0055 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:54:0x0055 A[SYNTHETIC] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:21:0x008e -> B:22:0x0099). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:34:0x0126 -> B:35:0x012a). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:22:0x0099
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r22) {
        /*
            Method dump skipped, instruction units count: 351
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: jf.m.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
