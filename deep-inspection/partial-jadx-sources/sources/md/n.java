package md;

import android.content.Context;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends l {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f17811k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public List f17812l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(Context context, v vVar) {
        super(context, vVar);
        gi.k.m(context, "context");
        gi.k.m(vVar, "itemMaker");
        this.f17811k = "SuggestedAppsProvider[LatestItems]";
        this.f17812l = new ArrayList();
    }

    /* JADX WARN: Code duplicated, block: B:17:0x005c  */
    /* JADX WARN: Code duplicated, block: B:22:0x0097 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:23:0x0098  */
    /* JADX WARN: Code duplicated, block: B:28:0x0079 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:30:? A[LOOP:0: B:15:0x0056->B:30:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:23:0x0098 -> B:24:0x009d). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // md.l
    public final java.lang.Object a(java.util.Set r8, java.util.Set r9, java.util.Set r10, kotlin.coroutines.Continuation r11) {
        /*
            r7 = this;
            boolean r0 = r11 instanceof md.m
            if (r0 == 0) goto L13
            r0 = r11
            md.m r0 = (md.m) r0
            int r1 = r0.f17810o
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r3 = r1 & r2
            if (r3 == 0) goto L13
            int r1 = r1 - r2
            r0.f17810o = r1
            goto L18
        L13:
            md.m r0 = new md.m
            r0.<init>(r7, r11)
        L18:
            java.lang.Object r11 = r0.f17808m
            java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r2 = r0.f17810o
            r3 = 1
            if (r2 == 0) goto L43
            if (r2 != r3) goto L3b
            java.util.Set r7 = r0.f17807l
            java.util.Iterator r8 = r0.f17806k
            java.util.Set r9 = r0.f17805j
            java.util.Set r10 = r0.f17804i
            java.util.Set r2 = r0.f17803h
            md.n r4 = r0.f17802e
            uh.a.l0(r11)
            r6 = r9
            r9 = r7
            r7 = r4
            r4 = r1
            r1 = r0
            r0 = r6
            goto L9d
        L3b:
            java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
            java.lang.String r8 = "call to 'resume' before 'invoke' with coroutine"
            r7.<init>(r8)
            throw r7
        L43:
            uh.a.l0(r11)
            java.util.ArrayList r11 = new java.util.ArrayList
            java.util.List r2 = r7.f17812l
            r11.<init>(r2)
            java.util.Iterator r11 = r11.iterator()
            r6 = r9
            r9 = r8
            r8 = r11
            r11 = r10
            r10 = r6
        L56:
            boolean r2 = r8.hasNext()
            if (r2 == 0) goto La9
            java.lang.Object r2 = r8.next()
            od.a r2 = (od.a) r2
            java.lang.String r4 = "info"
            gi.k.l(r2, r4)
            md.v r4 = r7.f17799h
            r4.getClass()
            com.honeyspace.sdk.source.entity.AppItem r2 = r2.f18927a
            com.honeyspace.sdk.source.entity.ComponentKey r2 = r2.getComponent()
            boolean r4 = md.l.c(r2, r10, r11)
            if (r4 != 0) goto L79
            goto L56
        L79:
            java.lang.String r4 = r2.getPackageName()
            android.os.UserHandle r2 = r2.getUser()
            r0.f17802e = r7
            r0.f17803h = r9
            r0.f17804i = r10
            r0.f17805j = r11
            r0.f17806k = r8
            r0.f17807l = r9
            r0.f17810o = r3
            md.v r5 = r7.f17799h
            java.lang.Object r2 = r5.b(r4, r2, r0)
            if (r2 != r1) goto L98
            return r1
        L98:
            r4 = r1
            r1 = r0
            r0 = r11
            r11 = r2
            r2 = r9
        L9d:
            od.a r11 = (od.a) r11
            int r5 = r7.f17800i
            uh.a.b(r9, r11, r5)
            r11 = r0
            r0 = r1
            r9 = r2
            r1 = r4
            goto L56
        La9:
            mm.n r7 = mm.n.f17980a
            return r7
        */
        throw new UnsupportedOperationException("Method not decompiled: md.n.a(java.util.Set, java.util.Set, java.util.Set, kotlin.coroutines.Continuation):java.lang.Object");
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17811k;
    }
}
