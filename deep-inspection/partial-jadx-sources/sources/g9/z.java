package g9;

import android.util.Log;
import com.honeyspace.common.log.SALogging;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.JobKt;
import kotlinx.coroutines.TimeoutKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class z extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f12059e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f12060h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f12061i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public List f12062j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f12063k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f12064l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public /* synthetic */ Object f12065m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ f0 f12066n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ v f12067o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(v vVar, f0 f0Var, Continuation continuation) {
        super(2, continuation);
        this.f12066n = f0Var;
        this.f12067o = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        z zVar = new z(this.f12067o, this.f12066n, continuation);
        zVar.f12065m = obj;
        return zVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((z) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:26:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:31:0x00fd A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:32:0x00fe  */
    /* JADX WARN: Code duplicated, block: B:35:0x0106  */
    /* JADX WARN: Code duplicated, block: B:40:0x011a  */
    /* JADX WARN: Code duplicated, block: B:46:0x016d  */
    /* JADX WARN: Code duplicated, block: B:50:0x0130 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:52:? A[LOOP:0: B:38:0x0114->B:52:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:54:0x00e9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:56:? A[LOOP:1: B:24:0x00c9->B:56:?, LOOP_END, SYNTHETIC] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        long jA;
        v vVar;
        FlowCollector flowCollector;
        f0 f0Var;
        List list;
        Iterator it;
        long j10;
        FlowCollector flowCollector2;
        c9.w0 w0Var;
        List list2;
        Iterator it2;
        long jC;
        String str;
        c9.w0 w0Var2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f12064l;
        f0 f0Var2 = this.f12066n;
        if (i6 != 0) {
            if (i6 == 1) {
                jA = this.f12063k;
                v vVar2 = (v) this.f12060h;
                f0 f0Var3 = (f0) this.f12059e;
                FlowCollector flowCollector3 = (FlowCollector) this.f12065m;
                uh.a.l0(obj);
                f0Var = f0Var3;
                flowCollector = flowCollector3;
                vVar = vVar2;
            } else {
                if (i6 == 2) {
                    jA = this.f12063k;
                    list = this.f12062j;
                    it = this.f12061i;
                    vVar = (v) this.f12060h;
                    f0Var = (f0) this.f12059e;
                    flowCollector = (FlowCollector) this.f12065m;
                    uh.a.l0(obj);
                    while (it.hasNext()) {
                        w0Var = (c9.w0) it.next();
                        this.f12065m = flowCollector;
                        this.f12059e = f0Var;
                        this.f12060h = vVar;
                        this.f12061i = it;
                        this.f12062j = list;
                        this.f12063k = jA;
                        this.f12064l = 2;
                        if (flowCollector.emit(w0Var, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                    this.f12065m = flowCollector;
                    this.f12059e = null;
                    this.f12060h = null;
                    this.f12061i = null;
                    this.f12062j = null;
                    this.f12063k = jA;
                    this.f12064l = 3;
                    f0Var.getClass();
                    if (coroutine_suspended == null) {
                        return coroutine_suspended;
                    }
                    obj = null;
                    j10 = jA;
                    flowCollector2 = flowCollector;
                    list2 = (List) obj;
                    if (list2 != null) {
                        it2 = list2.iterator();
                    }
                    jA = j10;
                    jC = en.a.c(en.e.a(jA));
                    String str2 = f0Var2.f11734i;
                    int length = f0Var2.b().length();
                    StringBuilder sb2 = new StringBuilder("query: ");
                    str = f0Var2.f11732e;
                    sb2.append(str);
                    sb2.append(" takes ");
                    sb2.append(jC);
                    sb2.append(" ql=");
                    sb2.append(length);
                    Log.i(str2, sb2.toString());
                    if (jC > 3000) {
                        i9.c.f14208e.getClass();
                        i9.c.g(SALogging.Constants.Screen.SETTINGS_LIST, str, jC);
                    }
                    return mm.n.f17980a;
                }
                if (i6 == 3) {
                    j10 = this.f12063k;
                    FlowCollector flowCollector4 = (FlowCollector) this.f12065m;
                    uh.a.l0(obj);
                    flowCollector2 = flowCollector4;
                    list2 = (List) obj;
                    if (list2 != null && JobKt.isActive(getContext())) {
                        it2 = list2.iterator();
                    }
                    jA = j10;
                    jC = en.a.c(en.e.a(jA));
                    String str3 = f0Var2.f11734i;
                    int length2 = f0Var2.b().length();
                    StringBuilder sb3 = new StringBuilder("query: ");
                    str = f0Var2.f11732e;
                    sb3.append(str);
                    sb3.append(" takes ");
                    sb3.append(jC);
                    sb3.append(" ql=");
                    sb3.append(length2);
                    Log.i(str3, sb3.toString());
                    if (jC > 3000) {
                        i9.c.f14208e.getClass();
                        i9.c.g(SALogging.Constants.Screen.SETTINGS_LIST, str, jC);
                    }
                    return mm.n.f17980a;
                }
                if (i6 != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                j10 = this.f12063k;
                it2 = (Iterator) this.f12060h;
                list2 = (List) this.f12059e;
                flowCollector2 = (FlowCollector) this.f12065m;
                uh.a.l0(obj);
            }
            while (it2.hasNext()) {
                w0Var2 = (c9.w0) it2.next();
                this.f12065m = flowCollector2;
                this.f12059e = list2;
                this.f12060h = it2;
                this.f12063k = j10;
                this.f12064l = 4;
                if (flowCollector2.emit(w0Var2, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            jA = j10;
            jC = en.a.c(en.e.a(jA));
            String str4 = f0Var2.f11734i;
            int length3 = f0Var2.b().length();
            StringBuilder sb4 = new StringBuilder("query: ");
            str = f0Var2.f11732e;
            sb4.append(str);
            sb4.append(" takes ");
            sb4.append(jC);
            sb4.append(" ql=");
            sb4.append(length3);
            Log.i(str4, sb4.toString());
            if (jC > 3000) {
                i9.c.f14208e.getClass();
                i9.c.g(SALogging.Constants.Screen.SETTINGS_LIST, str, jC);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        FlowCollector flowCollector5 = (FlowCollector) this.f12065m;
        jA = en.d.a();
        vVar = this.f12067o;
        y yVar = new y(vVar, f0Var2, null);
        this.f12065m = flowCollector5;
        this.f12059e = f0Var2;
        this.f12060h = vVar;
        this.f12063k = jA;
        this.f12064l = 1;
        Object objWithTimeoutOrNull = TimeoutKt.withTimeoutOrNull(8000L, yVar, this);
        if (objWithTimeoutOrNull == coroutine_suspended) {
            return coroutine_suspended;
        }
        flowCollector = flowCollector5;
        obj = objWithTimeoutOrNull;
        f0Var = f0Var2;
        List listO = (List) obj;
        if (listO == null) {
            listO = uh.a.O(new c9.v0(f0Var.f11732e, f0Var.b()));
            Log.i(f0Var.f11734i, "queryImpl timeout " + f0Var.f11732e);
        }
        list = listO;
        if (JobKt.isActive(getContext())) {
            it = list.iterator();
            while (it.hasNext()) {
                w0Var = (c9.w0) it.next();
                this.f12065m = flowCollector;
                this.f12059e = f0Var;
                this.f12060h = vVar;
                this.f12061i = it;
                this.f12062j = list;
                this.f12063k = jA;
                this.f12064l = 2;
                if (flowCollector.emit(w0Var, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            this.f12065m = flowCollector;
            this.f12059e = null;
            this.f12060h = null;
            this.f12061i = null;
            this.f12062j = null;
            this.f12063k = jA;
            this.f12064l = 3;
            f0Var.getClass();
            if (coroutine_suspended == null) {
                return coroutine_suspended;
            }
            obj = null;
            j10 = jA;
            flowCollector2 = flowCollector;
            list2 = (List) obj;
            if (list2 != null) {
                it2 = list2.iterator();
                while (it2.hasNext()) {
                    w0Var2 = (c9.w0) it2.next();
                    this.f12065m = flowCollector2;
                    this.f12059e = list2;
                    this.f12060h = it2;
                    this.f12063k = j10;
                    this.f12064l = 4;
                    if (flowCollector2.emit(w0Var2, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
            jA = j10;
        }
        jC = en.a.c(en.e.a(jA));
        String str5 = f0Var2.f11734i;
        int length4 = f0Var2.b().length();
        StringBuilder sb5 = new StringBuilder("query: ");
        str = f0Var2.f11732e;
        sb5.append(str);
        sb5.append(" takes ");
        sb5.append(jC);
        sb5.append(" ql=");
        sb5.append(length4);
        Log.i(str5, sb5.toString());
        if (jC > 3000) {
            i9.c.f14208e.getClass();
            i9.c.g(SALogging.Constants.Screen.SETTINGS_LIST, str, jC);
        }
        return mm.n.f17980a;
    }
}
