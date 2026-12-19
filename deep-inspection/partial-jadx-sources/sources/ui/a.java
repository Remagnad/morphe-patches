package ui;

import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public b f24101e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f24102h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f24103i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f24104j;

    public a(Continuation continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f24103i = obj;
        this.f24104j |= Integer.MIN_VALUE;
        return k9.c.Y0(null, null, this);
    }
}
