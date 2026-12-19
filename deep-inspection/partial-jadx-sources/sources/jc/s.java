package jc;

import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f15380e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f15381h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public kotlin.jvm.internal.x f15382i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f15383j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public BaseItem f15384k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public HotseatViewModel f15385l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public CoroutineScope f15386m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f15387n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f15388o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f15389p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public /* synthetic */ Object f15390q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ ArrayList f15391r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15392s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ boolean f15393t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final /* synthetic */ um.a f15394u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final /* synthetic */ int f15395v;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(ArrayList arrayList, HotseatViewModel hotseatViewModel, boolean z2, um.a aVar, int i6, Continuation continuation) {
        super(2, continuation);
        this.f15391r = arrayList;
        this.f15392s = hotseatViewModel;
        this.f15393t = z2;
        this.f15394u = aVar;
        this.f15395v = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        s sVar = new s(this.f15391r, this.f15392s, this.f15393t, this.f15394u, this.f15395v, continuation);
        sVar.f15390q = obj;
        return sVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((s) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0086  */
    /* JADX WARN: Code duplicated, block: B:20:0x0099 A[PHI: r9 r10 r11 r12 r13 r14
      0x0099: PHI (r9v4 com.honeyspace.sdk.source.entity.BaseItem) = 
      (r9v3 com.honeyspace.sdk.source.entity.BaseItem)
      (r9v3 com.honeyspace.sdk.source.entity.BaseItem)
      (r9v3 com.honeyspace.sdk.source.entity.BaseItem)
      (r9v3 com.honeyspace.sdk.source.entity.BaseItem)
      (r9v3 com.honeyspace.sdk.source.entity.BaseItem)
      (r9v3 com.honeyspace.sdk.source.entity.BaseItem)
      (r9v3 com.honeyspace.sdk.source.entity.BaseItem)
      (r9v3 com.honeyspace.sdk.source.entity.BaseItem)
      (r9v7 com.honeyspace.sdk.source.entity.BaseItem)
     binds: [B:31:0x00ea, B:33:0x00f0, B:38:0x010b, B:40:0x0114, B:41:0x0116, B:36:0x00f6, B:30:0x00e2, B:29:0x00d7, B:19:0x0097] A[DONT_GENERATE, DONT_INLINE]
      0x0099: PHI (r10v5 java.util.Iterator) = 
      (r10v4 java.util.Iterator)
      (r10v4 java.util.Iterator)
      (r10v4 java.util.Iterator)
      (r10v4 java.util.Iterator)
      (r10v4 java.util.Iterator)
      (r10v4 java.util.Iterator)
      (r10v4 java.util.Iterator)
      (r10v4 java.util.Iterator)
      (r10v7 java.util.Iterator)
     binds: [B:31:0x00ea, B:33:0x00f0, B:38:0x010b, B:40:0x0114, B:41:0x0116, B:36:0x00f6, B:30:0x00e2, B:29:0x00d7, B:19:0x0097] A[DONT_GENERATE, DONT_INLINE]
      0x0099: PHI (r11v3 kotlin.jvm.internal.x) = 
      (r11v2 kotlin.jvm.internal.x)
      (r11v2 kotlin.jvm.internal.x)
      (r11v2 kotlin.jvm.internal.x)
      (r11v2 kotlin.jvm.internal.x)
      (r11v2 kotlin.jvm.internal.x)
      (r11v2 kotlin.jvm.internal.x)
      (r11v2 kotlin.jvm.internal.x)
      (r11v2 kotlin.jvm.internal.x)
      (r11v5 kotlin.jvm.internal.x)
     binds: [B:31:0x00ea, B:33:0x00f0, B:38:0x010b, B:40:0x0114, B:41:0x0116, B:36:0x00f6, B:30:0x00e2, B:29:0x00d7, B:19:0x0097] A[DONT_GENERATE, DONT_INLINE]
      0x0099: PHI (r12v3 java.util.List) = 
      (r12v2 java.util.List)
      (r12v2 java.util.List)
      (r12v2 java.util.List)
      (r12v2 java.util.List)
      (r12v2 java.util.List)
      (r12v2 java.util.List)
      (r12v2 java.util.List)
      (r12v2 java.util.List)
      (r12v6 java.util.List)
     binds: [B:31:0x00ea, B:33:0x00f0, B:38:0x010b, B:40:0x0114, B:41:0x0116, B:36:0x00f6, B:30:0x00e2, B:29:0x00d7, B:19:0x0097] A[DONT_GENERATE, DONT_INLINE]
      0x0099: PHI (r13v3 java.util.ArrayList) = 
      (r13v2 java.util.ArrayList)
      (r13v2 java.util.ArrayList)
      (r13v2 java.util.ArrayList)
      (r13v2 java.util.ArrayList)
      (r13v2 java.util.ArrayList)
      (r13v2 java.util.ArrayList)
      (r13v2 java.util.ArrayList)
      (r13v2 java.util.ArrayList)
      (r13v7 java.util.ArrayList)
     binds: [B:31:0x00ea, B:33:0x00f0, B:38:0x010b, B:40:0x0114, B:41:0x0116, B:36:0x00f6, B:30:0x00e2, B:29:0x00d7, B:19:0x0097] A[DONT_GENERATE, DONT_INLINE]
      0x0099: PHI (r14v2 kotlinx.coroutines.CoroutineScope) = 
      (r14v1 kotlinx.coroutines.CoroutineScope)
      (r14v1 kotlinx.coroutines.CoroutineScope)
      (r14v1 kotlinx.coroutines.CoroutineScope)
      (r14v1 kotlinx.coroutines.CoroutineScope)
      (r14v1 kotlinx.coroutines.CoroutineScope)
      (r14v1 kotlinx.coroutines.CoroutineScope)
      (r14v1 kotlinx.coroutines.CoroutineScope)
      (r14v1 kotlinx.coroutines.CoroutineScope)
      (r14v5 kotlinx.coroutines.CoroutineScope)
     binds: [B:31:0x00ea, B:33:0x00f0, B:38:0x010b, B:40:0x0114, B:41:0x0116, B:36:0x00f6, B:30:0x00e2, B:29:0x00d7, B:19:0x0097] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:21:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:23:0x00cb A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:24:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:27:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:29:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:30:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:31:0x00ea  */
    /* JADX WARN: Code duplicated, block: B:32:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:36:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:37:0x0109  */
    /* JADX WARN: Code duplicated, block: B:39:0x010d  */
    /* JADX WARN: Code duplicated, block: B:41:0x0116  */
    /* JADX WARN: Code duplicated, block: B:44:0x0126  */
    /* JADX WARN: Code duplicated, block: B:46:0x014b  */
    /* JADX WARN: Code duplicated, block: B:48:0x016c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:51:0x0171  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:43:0x0124 -> B:11:0x0036). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:45:0x0149 -> B:11:0x0036). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:47:0x016a -> B:11:0x0036). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:48:0x016c
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r17) {
        /*
            Method dump skipped, instruction units count: 508
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: jc.s.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
