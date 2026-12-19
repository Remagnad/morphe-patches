package md;

import android.content.Context;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Set;
import java.util.function.Consumer;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 extends l {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f17735k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f17736l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final n f17737m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(Context context, v vVar, CoroutineScope coroutineScope) {
        super(context, vVar);
        gi.k.m(context, "context");
        gi.k.m(vVar, "itemMaker");
        gi.k.m(coroutineScope, "scope");
        this.f17735k = "SuggestedAppsProvider";
        ArrayList arrayList = new ArrayList();
        this.f17736l = arrayList;
        n nVar = new n(context, vVar);
        this.f17737m = nVar;
        arrayList.add(new k(context, vVar, coroutineScope, new x(nVar)));
        arrayList.add(new e0(context, vVar));
        arrayList.add(new n(context, vVar));
        arrayList.add(new r(context, vVar));
    }

    @Override // md.l
    public final Object a(Set set, Set set2, Set set3, Continuation continuation) {
        return mm.n.f17980a;
    }

    @Override // md.l
    public final void b(final int i6) {
        this.f17800i = i6;
        this.f17736l.forEach(new Consumer() { // from class: md.w
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                ((l) obj).b(i6);
            }
        });
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // md.l
    public final Object d(Continuation continuation) {
        z zVar;
        Iterator it;
        if (continuation instanceof z) {
            zVar = (z) continuation;
            int i6 = zVar.f17864j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                zVar.f17864j = i6 - Integer.MIN_VALUE;
            } else {
                zVar = new z(this, continuation);
            }
        } else {
            zVar = new z(this, continuation);
        }
        Object obj = zVar.f17862h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = zVar.f17864j;
        if (i10 == 0) {
            uh.a.l0(obj);
            it = this.f17736l.iterator();
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = zVar.f17861e;
            uh.a.l0(obj);
        }
        while (it.hasNext()) {
            l lVar = (l) it.next();
            zVar.f17861e = it;
            zVar.f17864j = 1;
            if (lVar.d(zVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0057 A[PHI: r0 r1 r2 r8 r9 r10 r11
      0x0057: PHI (r0v4 java.util.Set) = (r0v3 java.util.Set), (r0v5 java.util.Set) binds: [B:14:0x0042, B:21:0x0095] A[DONT_GENERATE, DONT_INLINE]
      0x0057: PHI (r1v2 md.y) = (r1v1 md.y), (r1v3 md.y) binds: [B:14:0x0042, B:21:0x0095] A[DONT_GENERATE, DONT_INLINE]
      0x0057: PHI (r2v4 java.lang.Object) = (r2v3 java.lang.Object), (r2v5 java.lang.Object) binds: [B:14:0x0042, B:21:0x0095] A[DONT_GENERATE, DONT_INLINE]
      0x0057: PHI (r8v3 java.util.Iterator) = (r8v1 java.util.Iterator), (r8v4 java.util.Iterator) binds: [B:14:0x0042, B:21:0x0095] A[DONT_GENERATE, DONT_INLINE]
      0x0057: PHI (r9v4 md.a0) = (r9v1 md.a0), (r9v5 md.a0) binds: [B:14:0x0042, B:21:0x0095] A[DONT_GENERATE, DONT_INLINE]
      0x0057: PHI (r10v4 java.util.Set) = (r10v1 java.util.Set), (r10v5 java.util.Set) binds: [B:14:0x0042, B:21:0x0095] A[DONT_GENERATE, DONT_INLINE]
      0x0057: PHI (r11v5 java.util.Set) = (r11v2 java.util.Set), (r11v6 java.util.Set) binds: [B:14:0x0042, B:21:0x0095] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:17:0x005d  */
    /* JADX WARN: Code duplicated, block: B:19:0x0086 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:18:0x0084 -> B:20:0x0087). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object e(java.util.Set r9, java.util.Set r10, kotlin.coroutines.Continuation r11) {
        /*
            r8 = this;
            boolean r0 = r11 instanceof md.y
            if (r0 == 0) goto L13
            r0 = r11
            md.y r0 = (md.y) r0
            int r1 = r0.f17860n
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r3 = r1 & r2
            if (r3 == 0) goto L13
            int r1 = r1 - r2
            r0.f17860n = r1
            goto L18
        L13:
            md.y r0 = new md.y
            r0.<init>(r8, r11)
        L18:
            java.lang.Object r11 = r0.f17858l
            java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r2 = r0.f17860n
            r3 = 1
            if (r2 == 0) goto L42
            if (r2 != r3) goto L3a
            java.util.Iterator r8 = r0.f17857k
            java.util.Set r9 = r0.f17856j
            java.util.Set r10 = r0.f17855i
            java.util.Set r2 = r0.f17854h
            md.a0 r4 = r0.f17853e
            uh.a.l0(r11)
            r11 = r9
            r9 = r4
            r7 = r0
            r0 = r10
            r10 = r2
            r2 = r1
            r1 = r7
            goto L87
        L3a:
            java.lang.IllegalStateException r8 = new java.lang.IllegalStateException
            java.lang.String r9 = "call to 'resume' before 'invoke' with coroutine"
            r8.<init>(r9)
            throw r8
        L42:
            uh.a.l0(r11)
            java.util.LinkedHashSet r11 = new java.util.LinkedHashSet
            r11.<init>()
            java.util.ArrayList r2 = r8.f17736l
            java.util.Iterator r2 = r2.iterator()
            r7 = r9
            r9 = r8
            r8 = r2
            r2 = r1
            r1 = r0
            r0 = r10
            r10 = r7
        L57:
            boolean r4 = r8.hasNext()
            if (r4 == 0) goto L97
            java.lang.Object r4 = r8.next()
            md.l r4 = (md.l) r4
            java.lang.StringBuilder r5 = new java.lang.StringBuilder
            java.lang.String r6 = "Collecting Start : "
            r5.<init>(r6)
            r5.append(r4)
            java.lang.String r5 = r5.toString()
            com.honeyspace.common.log.LogTagBuildersKt.info(r9, r5)
            r1.f17853e = r9
            r1.f17854h = r10
            r1.f17855i = r0
            r1.f17856j = r11
            r1.f17857k = r8
            r1.f17860n = r3
            java.lang.Object r4 = r4.a(r11, r10, r0, r1)
            if (r4 != r2) goto L87
            return r2
        L87:
            ld.e r4 = new ld.e
            r4.<init>(r3)
            r11.removeIf(r4)
            int r4 = r11.size()
            int r5 = r9.f17800i
            if (r4 < r5) goto L57
        L97:
            java.util.ArrayList r8 = new java.util.ArrayList
            r8.<init>(r11)
            md.n r9 = r9.f17737m
            r9.getClass()
            java.util.ArrayList r10 = new java.util.ArrayList
            r10.<init>(r8)
            java.util.List r10 = java.util.Collections.synchronizedList(r10)
            java.lang.String r11 = "synchronizedList(ArrayList(items))"
            gi.k.l(r10, r11)
            r9.f17812l = r10
            return r8
        */
        throw new UnsupportedOperationException("Method not decompiled: md.a0.e(java.util.Set, java.util.Set, kotlin.coroutines.Continuation):java.lang.Object");
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17735k;
    }
}
