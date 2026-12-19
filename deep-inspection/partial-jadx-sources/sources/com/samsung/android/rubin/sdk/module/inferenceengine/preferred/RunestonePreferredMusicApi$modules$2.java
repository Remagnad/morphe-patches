package com.samsung.android.rubin.sdk.module.inferenceengine.preferred;

import com.samsung.android.rubin.sdk.common.UsingUri;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestonePreferredMusicApi$modules$2 extends k implements a {
    final /* synthetic */ RunestonePreferredMusicApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestonePreferredMusicApi$modules$2(RunestonePreferredMusicApi runestonePreferredMusicApi) {
        super(0);
        this.this$0 = runestonePreferredMusicApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<UsingUri> mo181invoke() {
        return uh.a.P(this.this$0.preferredMusicModule, this.this$0.preferredMusicArtistsModule, this.this$0.preferredMusicGenreModule);
    }
}
