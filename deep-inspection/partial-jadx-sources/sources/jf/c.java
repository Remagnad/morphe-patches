package jf;

import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.x;
import kotlinx.coroutines.flow.FlowCollector;
import lf.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f15512e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f15513h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public x f15514i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public mf.a f15515j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public q f15516k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public HoneyState f15517l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Iterator f15518m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ItemGroupData f15519n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Iterator f15520o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public i0 f15521p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f15522q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f15523r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public /* synthetic */ Object f15524s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ mf.a f15525t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final /* synthetic */ q f15526u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final /* synthetic */ int f15527v;
    public final /* synthetic */ int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final /* synthetic */ HoneyState f15528x;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(mf.a aVar, q qVar, int i6, int i10, HoneyState honeyState, Continuation continuation) {
        super(2, continuation);
        this.f15525t = aVar;
        this.f15526u = qVar;
        this.f15527v = i6;
        this.w = i10;
        this.f15528x = honeyState;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c cVar = new c(this.f15525t, this.f15526u, this.f15527v, this.w, this.f15528x, continuation);
        cVar.f15524s = obj;
        return cVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:140:0x05ac  */
    /* JADX WARN: Code duplicated, block: B:142:0x05e2 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:143:0x05e3  */
    /* JADX WARN: Multi-variable type inference failed */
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
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:144:0x05ea -> B:138:0x05a6). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:153:0x062d -> B:189:0x0799). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:187:0x0783 -> B:188:0x0787). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r32) {
        /*
            Method dump skipped, instruction units count: 2258
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: jf.c.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
