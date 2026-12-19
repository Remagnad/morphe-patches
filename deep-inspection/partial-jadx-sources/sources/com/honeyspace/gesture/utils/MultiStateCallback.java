package com.honeyspace.gesture.utils;

import android.os.Looper;
import android.util.SparseArray;
import androidx.appcompat.widget.b3;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.StringJoiner;
import java.util.function.Consumer;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class MultiStateCallback implements LogTag {
    private final SparseArray<LinkedList<Runnable>> callbacks;
    private final CoroutineScope scope;
    private final SparseArray<ArrayList<Consumer<Boolean>>> stateChangeListeners;
    private final String[] stateNames;
    private int states;
    private final String tag;

    /* JADX INFO: renamed from: com.honeyspace.gesture.utils.MultiStateCallback$setStateOnUiThread$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.utils.MultiStateCallback$setStateOnUiThread$1", f = "MultiStateCallback.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ int $stateFlag;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(int i6, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$stateFlag = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return MultiStateCallback.this.new AnonymousClass1(this.$stateFlag, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            MultiStateCallback.this.setState(this.$stateFlag);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public MultiStateCallback(String[] strArr, CoroutineScope coroutineScope) {
        k.m(strArr, "stateNames");
        k.m(coroutineScope, "scope");
        this.stateNames = strArr;
        this.scope = coroutineScope;
        this.tag = "MultiStateCallback";
        this.callbacks = new SparseArray<>();
        this.stateChangeListeners = new SparseArray<>();
    }

    private final String convertToFlagNames(int i6) {
        StringJoiner stringJoiner = new StringJoiner(", ", "[", b3.d(" (", i6, ")]"));
        int length = this.stateNames.length;
        for (int i10 = 0; i10 < length; i10++) {
            if (((1 << i10) & i6) != 0) {
                stringJoiner.add(this.stateNames[i10]);
            }
        }
        String string = stringJoiner.toString();
        k.l(string, "joiner.toString()");
        return string;
    }

    private final void notifyStateChangeListeners(int i6) {
        int size = this.stateChangeListeners.size();
        for (int i10 = 0; i10 < size; i10++) {
            int iKeyAt = this.stateChangeListeners.keyAt(i10);
            boolean z2 = (iKeyAt & i6) == iKeyAt;
            boolean z3 = (this.states & iKeyAt) == iKeyAt;
            if (z2 != z3) {
                Iterator<Consumer<Boolean>> it = this.stateChangeListeners.valueAt(i10).iterator();
                while (it.hasNext()) {
                    it.next().accept(Boolean.valueOf(z3));
                }
            }
        }
    }

    public final void addChangeListener(int i6, Consumer<Boolean> consumer) {
        k.m(consumer, "listener");
        ArrayList<Consumer<Boolean>> arrayList = this.stateChangeListeners.get(i6);
        if (arrayList == null) {
            arrayList = new ArrayList<>();
            this.stateChangeListeners.put(i6, arrayList);
        }
        arrayList.add(consumer);
    }

    public final void clearState(int i6) {
        int iIdentityHashCode = System.identityHashCode(this);
        String strConvertToFlagNames = convertToFlagNames(i6);
        String strConvertToFlagNames2 = convertToFlagNames(this.states);
        StringBuilder sbL = i4.e.l("[", iIdentityHashCode, "] Removing ", strConvertToFlagNames, " from ");
        sbL.append(strConvertToFlagNames2);
        LogTagBuildersKt.info(this, sbL.toString());
        int i10 = this.states;
        this.states = (~i6) & i10;
        notifyStateChangeListeners(i10);
    }

    public final int getState() {
        return this.states;
    }

    public final int getStates() {
        return this.states;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean hasState(int i6) {
        return (this.states & i6) == i6;
    }

    public final void runOnceAtState(int i6, Runnable runnable) {
        k.m(runnable, "runnable");
        if ((this.states & i6) == i6) {
            runnable.run();
            return;
        }
        LinkedList<Runnable> linkedList = this.callbacks.get(i6);
        if (linkedList == null) {
            linkedList = new LinkedList<>();
            this.callbacks.put(i6, linkedList);
        }
        linkedList.add(runnable);
    }

    public final void setState(int i6) {
        int iIdentityHashCode = System.identityHashCode(this);
        String strConvertToFlagNames = convertToFlagNames(i6);
        String strConvertToFlagNames2 = convertToFlagNames(this.states);
        StringBuilder sbL = i4.e.l("[", iIdentityHashCode, "] Adding ", strConvertToFlagNames, " to ");
        sbL.append(strConvertToFlagNames2);
        LogTagBuildersKt.info(this, sbL.toString());
        int i10 = this.states;
        this.states = i6 | i10;
        int size = this.callbacks.size();
        for (int i11 = 0; i11 < size; i11++) {
            int iKeyAt = this.callbacks.keyAt(i11);
            if ((this.states & iKeyAt) == iKeyAt) {
                LinkedList<Runnable> linkedListValueAt = this.callbacks.valueAt(i11);
                while (true) {
                    k.l(linkedListValueAt, "callback");
                    if (!linkedListValueAt.isEmpty()) {
                        linkedListValueAt.pollFirst().run();
                    }
                }
            }
        }
        notifyStateChangeListeners(i10);
    }

    public final void setStateOnUiThread(int i6) {
        if (k.d(Looper.myLooper(), Looper.getMainLooper())) {
            setState(i6);
        } else {
            BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new AnonymousClass1(i6, null), 3, null);
        }
    }

    public final void setStates(int i6) {
        this.states = i6;
    }
}
