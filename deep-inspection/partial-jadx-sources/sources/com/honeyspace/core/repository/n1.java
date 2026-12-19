package com.honeyspace.core.repository;

import android.os.UserHandle;
import com.honeyspace.sdk.source.entity.PackageOperation;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class n1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public q1 f6022e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public UserHandle f6023h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f6024i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String[] f6025j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f6026k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f6027l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f6028m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public /* synthetic */ Object f6029n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ q1 f6030o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n1(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f6030o = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        n1 n1Var = new n1(this.f6030o, continuation);
        n1Var.f6029n = obj;
        return n1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n1) create((PackageOperation) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:43:0x016a  */
    /* JADX WARN: Code duplicated, block: B:46:0x0181 A[LOOP:0: B:44:0x017b->B:46:0x0181, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:49:0x01ab A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:48:0x01a9 -> B:50:0x01ac). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r14) {
        /*
            Method dump skipped, instruction units count: 596
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.core.repository.n1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
