package com.honeyspace.common.log;

import android.content.Context;
import android.os.Debug;
import android.util.Log;
import com.honeyspace.common.utils.DeviceType;
import gi.k;
import java.util.Date;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class LogTagBuildersKt {
    public static final String PREFIX = "HoneySpace";

    /* JADX INFO: renamed from: com.honeyspace.common.log.LogTagBuildersKt$infoToFile$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.log.LogTagBuildersKt$infoToFile$1", f = "LogTagBuilders.kt", i = {}, l = {96}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ Context $context;
        final /* synthetic */ CoroutineDispatcher $dispatcher;
        final /* synthetic */ String $logMsg;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(Context context, String str, CoroutineDispatcher coroutineDispatcher, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$context = context;
            this.$logMsg = str;
            this.$dispatcher = coroutineDispatcher;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$context, this.$logMsg, this.$dispatcher, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                FileLog fileLog = FileLog.INSTANCE;
                Context context = this.$context;
                String str = this.$logMsg;
                CoroutineDispatcher coroutineDispatcher = this.$dispatcher;
                this.label = 1;
                if (fileLog.infoLog(context, str, coroutineDispatcher, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final void debug(String str, String str2) {
        k.m(str, "<this>");
        k.m(str2, "msg");
        Log.d("HoneySpace.".concat(str), str2);
    }

    public static final void engDebug(String str, String str2) {
        k.m(str, "<this>");
        k.m(str2, "msg");
        if (DeviceType.Companion.getIS_DEBUG_DEVICE()) {
            Log.d("HoneySpace.".concat(str), str2);
        }
    }

    public static final void errorInfo(String str, String str2) {
        k.m(str, "<this>");
        k.m(str2, "msg");
        Log.e("HoneySpace.".concat(str), str2);
    }

    public static /* synthetic */ void errorInfo$default(String str, Throwable th2, boolean z2, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            z2 = false;
        }
        errorInfo(str, th2, z2);
    }

    public static final void info(String str, String str2) {
        k.m(str, "<this>");
        k.m(str2, "msg");
        Log.i("HoneySpace.".concat(str), str2);
    }

    public static final void infoToFile(LogTag logTag, Context context, CoroutineScope coroutineScope, String str, CoroutineDispatcher coroutineDispatcher) {
        k.m(logTag, "<this>");
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(str, "msg");
        k.m(coroutineDispatcher, "dispatcher");
        Log.i("HoneySpace." + logTag.getTag(), str);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, Dispatchers.getIO(), null, new AnonymousClass1(context, FileLog.INSTANCE.getDATE_FORMAT().format(new Date()) + " " + logTag.getTag() + " " + str, coroutineDispatcher, null), 2, null);
    }

    public static /* synthetic */ void infoToFile$default(LogTag logTag, Context context, CoroutineScope coroutineScope, String str, CoroutineDispatcher coroutineDispatcher, int i6, Object obj) {
        if ((i6 & 8) != 0) {
            coroutineDispatcher = Dispatchers.getIO();
        }
        infoToFile(logTag, context, coroutineScope, str, coroutineDispatcher);
    }

    public static final void secure(String str, um.a aVar) {
        k.m(str, "<this>");
        k.m(aVar, "msgBlock");
        if (Debug.semIsProductDev()) {
            info(str, "secure:: " + aVar.mo181invoke());
        }
    }

    public static final void verbose(String str, String str2) {
        k.m(str, "<this>");
        k.m(str2, "msg");
        Log.v("HoneySpace.".concat(str), str2);
    }

    public static final void warn(String str, String str2) {
        k.m(str, "<this>");
        k.m(str2, "msg");
        Log.w("HoneySpace.".concat(str), str2);
    }

    public static final void debug(LogTag logTag, String str) {
        k.m(logTag, "<this>");
        k.m(str, "msg");
        Log.d("HoneySpace." + logTag.getTag(), str);
    }

    public static final void errorInfo(LogTag logTag, String str) {
        k.m(logTag, "<this>");
        k.m(str, "msg");
        Log.e("HoneySpace." + logTag.getTag(), str);
    }

    public static /* synthetic */ void errorInfo$default(LogTag logTag, Throwable th2, boolean z2, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            z2 = false;
        }
        errorInfo(logTag, th2, z2);
    }

    public static final void info(LogTag logTag, String str) {
        k.m(logTag, "<this>");
        k.m(str, "msg");
        Log.i("HoneySpace." + logTag.getTag(), str);
    }

    public static final void verbose(LogTag logTag, String str) {
        k.m(logTag, "<this>");
        k.m(str, "msg");
        Log.v("HoneySpace." + logTag.getTag(), str);
    }

    public static final void warn(LogTag logTag, String str) {
        k.m(logTag, "<this>");
        k.m(str, "msg");
        Log.w("HoneySpace." + logTag.getTag(), str);
    }

    public static final void errorInfo(String str, Throwable th2, boolean z2) {
        k.m(str, "<this>");
        k.m(th2, "e");
        String message = th2.getMessage();
        if (message == null) {
            message = "Unknown error";
        }
        errorInfo(str, message);
        if (Debug.semIsProductDev() || z2) {
            th2.printStackTrace();
        }
    }

    public static final void secure(LogTag logTag, um.a aVar) {
        k.m(logTag, "<this>");
        k.m(aVar, "msgBlock");
        if (Debug.semIsProductDev()) {
            info(logTag, "secure:: " + aVar.mo181invoke());
        }
    }

    public static final void errorInfo(LogTag logTag, Throwable th2, boolean z2) {
        k.m(logTag, "<this>");
        k.m(th2, "e");
        String message = th2.getMessage();
        if (message == null) {
            message = "Unknown error";
        }
        errorInfo(logTag, message);
        if (Debug.semIsProductDev() || z2) {
            th2.printStackTrace();
        }
    }
}
