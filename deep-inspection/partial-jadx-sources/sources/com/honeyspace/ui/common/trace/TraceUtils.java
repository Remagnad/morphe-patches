package com.honeyspace.ui.common.trace;

import android.os.Trace;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import um.a;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class TraceUtils {
    public static final TraceUtils INSTANCE = new TraceUtils();

    /* JADX INFO: renamed from: com.honeyspace.ui.common.trace.TraceUtils$setTagSuspend$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.trace.TraceUtils", f = "TraceUtils.kt", i = {}, l = {19}, m = "setTagSuspend", n = {}, s = {})
    public static final class AnonymousClass1<T> extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return TraceUtils.this.setTagSuspend(null, null, this);
        }
    }

    private TraceUtils() {
    }

    public final <T> T setTag(String str, a aVar) {
        k.m(str, "tag");
        k.m(aVar, "func");
        try {
            Trace.beginSection(str);
            return (T) aVar.mo181invoke();
        } finally {
            Trace.endSection();
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final <T> Object setTagSuspend(String str, c cVar, Continuation<? super T> continuation) {
        AnonymousClass1 anonymousClass1;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            int i6 = anonymousClass1.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i6 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object objInvoke = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = anonymousClass1.label;
        try {
            if (i10 == 0) {
                uh.a.l0(objInvoke);
                Trace.beginSection(str);
                anonymousClass1.label = 1;
                objInvoke = cVar.invoke(anonymousClass1);
                if (objInvoke == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(objInvoke);
            }
            Trace.endSection();
            return objInvoke;
        } catch (Throwable th2) {
            Trace.endSection();
            throw th2;
        }
    }
}
