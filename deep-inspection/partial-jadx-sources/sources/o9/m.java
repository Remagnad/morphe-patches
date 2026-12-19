package o9;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class m implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineScope f18699e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineDispatcher f18700h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final MutableSharedFlow f18701i;

    @Inject
    public m(CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        gi.k.m(coroutineScope, "scope");
        gi.k.m(coroutineDispatcher, "dispatcher");
        this.f18699e = coroutineScope;
        this.f18700h = coroutineDispatcher;
        this.f18701i = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
    }

    public final void a(String str) {
        gi.k.m(str, "keyword");
        LogTagBuildersKt.info(this, "setKeyword: " + str.length());
        BuildersKt__Builders_commonKt.launch$default(this.f18699e, this.f18700h, null, new l(this, str, true, null), 2, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "KeywordSource";
    }
}
