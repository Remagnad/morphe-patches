package s9;

import com.honeyspace.search.ui.honeypot.presentation.content.ContentsViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class u0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ContentsViewModel f22291e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f22292h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f22293i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ContentsViewModel f22294j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f22295k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u0(ContentsViewModel contentsViewModel, Continuation continuation) {
        super(continuation);
        this.f22294j = contentsViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f22293i = obj;
        this.f22295k |= Integer.MIN_VALUE;
        return ContentsViewModel.a(null, this.f22294j, null, this);
    }
}
