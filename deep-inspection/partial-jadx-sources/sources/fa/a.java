package fa;

import com.honeyspace.sdk.database.entity.ItemGroupData;
import ha.r;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f10812e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f10813h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Object f10814i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public r f10815j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Iterator f10816k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ItemGroupData f10817l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Iterator f10818m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f10819n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f10820o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f10821p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f10822q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public /* synthetic */ Object f10823r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ boolean f10824s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ q f10825t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final /* synthetic */ int f10826u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final /* synthetic */ r f10827v;
    public final /* synthetic */ int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final /* synthetic */ boolean f10828x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final /* synthetic */ boolean f10829y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final /* synthetic */ boolean f10830z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(boolean z2, q qVar, int i6, r rVar, int i10, boolean z3, boolean z9, boolean z10, Continuation continuation) {
        super(2, continuation);
        this.f10824s = z2;
        this.f10825t = qVar;
        this.f10826u = i6;
        this.f10827v = rVar;
        this.w = i10;
        this.f10828x = z3;
        this.f10829y = z9;
        this.f10830z = z10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a aVar = new a(this.f10824s, this.f10825t, this.f10826u, this.f10827v, this.w, this.f10828x, this.f10829y, this.f10830z, continuation);
        aVar.f10823r = obj;
        return aVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:113:0x02f2  */
    /* JADX WARN: Code duplicated, block: B:121:0x030b  */
    /* JADX WARN: Code duplicated, block: B:124:0x0326 A[LOOP:3: B:119:0x0305->B:124:0x0326, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:129:0x0332  */
    /* JADX WARN: Code duplicated, block: B:132:0x033c  */
    /* JADX WARN: Code duplicated, block: B:138:0x035d  */
    /* JADX WARN: Code duplicated, block: B:141:0x036a  */
    /* JADX WARN: Code duplicated, block: B:146:0x0381  */
    /* JADX WARN: Code duplicated, block: B:151:0x0397  */
    /* JADX WARN: Code duplicated, block: B:155:0x03ba  */
    /* JADX WARN: Code duplicated, block: B:157:0x03c7  */
    /* JADX WARN: Code duplicated, block: B:158:0x03cc  */
    /* JADX WARN: Code duplicated, block: B:161:0x03d6  */
    /* JADX WARN: Code duplicated, block: B:162:0x03db  */
    /* JADX WARN: Code duplicated, block: B:166:0x03e4  */
    /* JADX WARN: Code duplicated, block: B:167:0x03f8 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:168:0x03fa  */
    /* JADX WARN: Code duplicated, block: B:170:0x0408  */
    /* JADX WARN: Code duplicated, block: B:185:0x044e  */
    /* JADX WARN: Code duplicated, block: B:187:0x0473  */
    /* JADX WARN: Code duplicated, block: B:189:0x0476 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:190:0x0478  */
    /* JADX WARN: Code duplicated, block: B:197:0x0488  */
    /* JADX WARN: Code duplicated, block: B:199:0x048f A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:202:0x0497  */
    /* JADX WARN: Code duplicated, block: B:275:0x0329 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:276:0x032d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:277:0x0352 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:280:0x01a4 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:38:0x0198 A[LOOP:5: B:27:0x015e->B:38:0x0198, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:83:0x0276  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:202:0x0497 -> B:241:0x057f). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:239:0x0575 -> B:240:0x0577). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r26) {
        /*
            Method dump skipped, instruction units count: 1590
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: fa.a.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
