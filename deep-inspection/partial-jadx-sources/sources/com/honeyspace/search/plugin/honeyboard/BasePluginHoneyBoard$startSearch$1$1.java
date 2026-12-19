package com.honeyspace.search.plugin.honeyboard;

import android.content.Context;
import android.os.CancellationSignal;
import android.util.Log;
import c9.i0;
import c9.v0;
import c9.w0;
import g9.f0;
import g9.v;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.MainCoroutineDispatcher;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard$startSearch$1$1", f = "BasePluginHoneyBoard.kt", i = {0}, l = {176, 185, 185}, m = "invokeSuspend", n = {"$this$launch"}, s = {"L$0"})
public final class BasePluginHoneyBoard$startSearch$1$1 extends SuspendLambda implements e {
    final /* synthetic */ BasePluginHoneyBoard.SearchCallback $callback;
    final /* synthetic */ f0 $engine;
    final /* synthetic */ boolean $isPreview;
    final /* synthetic */ Context $it;
    final /* synthetic */ int $limit;
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ BasePluginHoneyBoard this$0;

    /* JADX INFO: renamed from: com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard$startSearch$1$1$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard$startSearch$1$1$1", f = "BasePluginHoneyBoard.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;
        final /* synthetic */ BasePluginHoneyBoard this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(BasePluginHoneyBoard basePluginHoneyBoard, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.this$0 = basePluginHoneyBoard;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.this$0, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            this.this$0.updateResultView(0);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public BasePluginHoneyBoard$startSearch$1$1(Context context, f0 f0Var, BasePluginHoneyBoard basePluginHoneyBoard, BasePluginHoneyBoard.SearchCallback searchCallback, boolean z2, int i6, Continuation<? super BasePluginHoneyBoard$startSearch$1$1> continuation) {
        super(2, continuation);
        this.$it = context;
        this.$engine = f0Var;
        this.this$0 = basePluginHoneyBoard;
        this.$callback = searchCallback;
        this.$isPreview = z2;
        this.$limit = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        BasePluginHoneyBoard$startSearch$1$1 basePluginHoneyBoard$startSearch$1$1 = new BasePluginHoneyBoard$startSearch$1$1(this.$it, this.$engine, this.this$0, this.$callback, this.$isPreview, this.$limit, continuation);
        basePluginHoneyBoard$startSearch$1$1.L$0 = obj;
        return basePluginHoneyBoard$startSearch$1$1;
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0078 A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        AnonymousClass2 anonymousClass2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 != 0) {
            if (i6 == 1) {
                coroutineScope = (CoroutineScope) this.L$0;
                uh.a.l0(obj);
            } else if (i6 == 2) {
                uh.a.l0(obj);
                anonymousClass2 = new AnonymousClass2(this.this$0, this.$callback, this.$isPreview, this.$limit);
                this.label = 3;
                if (((Flow) obj).collect(anonymousClass2, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
        uh.a.l0(obj);
        coroutineScope = (CoroutineScope) this.L$0;
        MainCoroutineDispatcher main = Dispatchers.getMain();
        AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, null);
        this.L$0 = coroutineScope;
        this.label = 1;
        if (BuildersKt.withContext(main, anonymousClass1, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        v vVar = new v(this.$it, new CancellationSignal(), coroutineScope, null);
        f0 f0Var = this.$engine;
        this.L$0 = null;
        this.label = 2;
        obj = f0Var.f(vVar);
        if (obj == coroutine_suspended) {
            return coroutine_suspended;
        }
        anonymousClass2 = new AnonymousClass2(this.this$0, this.$callback, this.$isPreview, this.$limit);
        this.label = 3;
        if (((Flow) obj).collect(anonymousClass2, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((BasePluginHoneyBoard$startSearch$1$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }

    /* JADX INFO: renamed from: com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard$startSearch$1$1$2, reason: invalid class name */
    public static final class AnonymousClass2<T> implements FlowCollector {
        final /* synthetic */ BasePluginHoneyBoard.SearchCallback $callback;
        final /* synthetic */ boolean $isPreview;
        final /* synthetic */ int $limit;
        final /* synthetic */ BasePluginHoneyBoard this$0;

        /* JADX INFO: renamed from: com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard$startSearch$1$1$2$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard$startSearch$1$1$2$1", f = "BasePluginHoneyBoard.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass1 extends SuspendLambda implements e {
            final /* synthetic */ BasePluginHoneyBoard.SearchCallback $callback;
            int label;
            final /* synthetic */ BasePluginHoneyBoard this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(BasePluginHoneyBoard basePluginHoneyBoard, BasePluginHoneyBoard.SearchCallback searchCallback, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.this$0 = basePluginHoneyBoard;
                this.$callback = searchCallback;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.this$0, this.$callback, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                this.this$0.updateResultView(1);
                this.this$0.updateNoResultText(this.$callback.getNoResultStr(false));
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        /* JADX INFO: renamed from: com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard$startSearch$1$1$2$5, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard$startSearch$1$1$2$5", f = "BasePluginHoneyBoard.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass5 extends SuspendLambda implements e {
            final /* synthetic */ BasePluginHoneyBoard.SearchCallback $callback;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass5(BasePluginHoneyBoard.SearchCallback searchCallback, Continuation<? super AnonymousClass5> continuation) {
                super(2, continuation);
                this.$callback = searchCallback;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass5(this.$callback, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                this.$callback.onSearchFinished();
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((AnonymousClass5) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        public AnonymousClass2(BasePluginHoneyBoard basePluginHoneyBoard, BasePluginHoneyBoard.SearchCallback searchCallback, boolean z2, int i6) {
            this.this$0 = basePluginHoneyBoard;
            this.$callback = searchCallback;
            this.$isPreview = z2;
            this.$limit = i6;
        }

        /* JADX WARN: Code duplicated, block: B:37:0x00c3 A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:7:0x0013  */
        public final Object emit(w0 w0Var, Continuation<? super n> continuation) {
            BasePluginHoneyBoard$startSearch$1$1$2$emit$1 basePluginHoneyBoard$startSearch$1$1$2$emit$1;
            MainCoroutineDispatcher main;
            AnonymousClass5 anonymousClass5;
            if (continuation instanceof BasePluginHoneyBoard$startSearch$1$1$2$emit$1) {
                basePluginHoneyBoard$startSearch$1$1$2$emit$1 = (BasePluginHoneyBoard$startSearch$1$1$2$emit$1) continuation;
                int i6 = basePluginHoneyBoard$startSearch$1$1$2$emit$1.label;
                if ((i6 & Integer.MIN_VALUE) != 0) {
                    basePluginHoneyBoard$startSearch$1$1$2$emit$1.label = i6 - Integer.MIN_VALUE;
                } else {
                    basePluginHoneyBoard$startSearch$1$1$2$emit$1 = new BasePluginHoneyBoard$startSearch$1$1$2$emit$1(this, continuation);
                }
            } else {
                basePluginHoneyBoard$startSearch$1$1$2$emit$1 = new BasePluginHoneyBoard$startSearch$1$1$2$emit$1(this, continuation);
            }
            Object obj = basePluginHoneyBoard$startSearch$1$1$2$emit$1.result;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i10 = basePluginHoneyBoard$startSearch$1$1$2$emit$1.label;
            n nVar = n.f17980a;
            if (i10 == 0) {
                uh.a.l0(obj);
                if ((w0Var instanceof v0) || w0Var.f4272e.isEmpty()) {
                    Log.i(this.this$0.TAG, "startSearch invalid or empty");
                    MainCoroutineDispatcher main2 = Dispatchers.getMain();
                    AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, this.$callback, null);
                    basePluginHoneyBoard$startSearch$1$1$2$emit$1.label = 1;
                    return BuildersKt.withContext(main2, anonymousClass1, basePluginHoneyBoard$startSearch$1$1$2$emit$1) == coroutine_suspended ? coroutine_suspended : nVar;
                }
                ArrayList arrayList = w0Var.f4272e;
                BasePluginHoneyBoard.SearchCallback searchCallback = this.$callback;
                ArrayList arrayList2 = new ArrayList();
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    BeeContent beeContentMakeBeeContent = searchCallback.makeBeeContent((i0) it.next());
                    if (beeContentMakeBeeContent != null) {
                        arrayList2.add(beeContentMakeBeeContent);
                    }
                }
                boolean z2 = this.$isPreview;
                int i11 = this.$limit;
                List listSubList = arrayList2;
                if (z2) {
                    listSubList = arrayList2.subList(0, Integer.min(i11, arrayList2.size()));
                }
                BasePluginHoneyBoard basePluginHoneyBoard = this.this$0;
                BasePluginHoneyBoard.SearchCallback searchCallback2 = this.$callback;
                MainCoroutineDispatcher main3 = Dispatchers.getMain();
                BasePluginHoneyBoard$startSearch$1$1$2$4$1 basePluginHoneyBoard$startSearch$1$1$2$4$1 = new BasePluginHoneyBoard$startSearch$1$1$2$4$1(basePluginHoneyBoard, listSubList, searchCallback2, null);
                basePluginHoneyBoard$startSearch$1$1$2$emit$1.L$0 = this;
                basePluginHoneyBoard$startSearch$1$1$2$emit$1.L$1 = listSubList;
                basePluginHoneyBoard$startSearch$1$1$2$emit$1.label = 2;
                if (BuildersKt.withContext(main3, basePluginHoneyBoard$startSearch$1$1$2$4$1, basePluginHoneyBoard$startSearch$1$1$2$emit$1) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                main = Dispatchers.getMain();
                anonymousClass5 = new AnonymousClass5(this.$callback, null);
                basePluginHoneyBoard$startSearch$1$1$2$emit$1.L$0 = null;
                basePluginHoneyBoard$startSearch$1$1$2$emit$1.L$1 = null;
                basePluginHoneyBoard$startSearch$1$1$2$emit$1.label = 3;
                if (BuildersKt.withContext(main, anonymousClass5, basePluginHoneyBoard$startSearch$1$1$2$emit$1) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 == 1) {
                    uh.a.l0(obj);
                }
                if (i10 == 2) {
                    this = (AnonymousClass2) basePluginHoneyBoard$startSearch$1$1$2$emit$1.L$0;
                    uh.a.l0(obj);
                    main = Dispatchers.getMain();
                    anonymousClass5 = new AnonymousClass5(this.$callback, null);
                    basePluginHoneyBoard$startSearch$1$1$2$emit$1.L$0 = null;
                    basePluginHoneyBoard$startSearch$1$1$2$emit$1.L$1 = null;
                    basePluginHoneyBoard$startSearch$1$1$2$emit$1.label = 3;
                    if (BuildersKt.withContext(main, anonymousClass5, basePluginHoneyBoard$startSearch$1$1$2$emit$1) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i10 != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
            }
            return nVar;
        }

        @Override // kotlinx.coroutines.flow.FlowCollector
        public /* bridge */ /* synthetic */ Object emit(Object obj, Continuation continuation) {
            return emit((w0) obj, (Continuation<? super n>) continuation);
        }
    }
}
