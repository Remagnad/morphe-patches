package jc;

import com.honeyspace.sdk.source.entity.AddFolderItemEventData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HotseatViewModel f15236e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AddFolderItemEventData f15237h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public kotlin.jvm.internal.v f15238i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f15239j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public fc.i f15240k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Iterator f15241l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public AppItem f15242m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public /* synthetic */ Object f15243n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15244o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f15245p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(continuation);
        this.f15244o = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15243n = obj;
        this.f15245p |= Integer.MIN_VALUE;
        return this.f15244o.s(null, this);
    }
}
