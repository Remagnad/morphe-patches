package ue;

import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class w0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f23971e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f23972h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ TaskViewModel f23973i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f23974j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w0(TaskViewModel taskViewModel, Continuation continuation) {
        super(continuation);
        this.f23973i = taskViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f23972h = obj;
        this.f23974j |= Integer.MIN_VALUE;
        return TaskViewModel.a(this.f23973i, null, this);
    }
}
