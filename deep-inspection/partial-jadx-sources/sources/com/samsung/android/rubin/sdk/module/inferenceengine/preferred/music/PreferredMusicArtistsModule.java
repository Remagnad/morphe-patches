package com.samsung.android.rubin.sdk.module.inferenceengine.preferred.music;

import android.content.BroadcastReceiver;
import com.samsung.android.rubin.sdk.common.TpoContext;
import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.preferred.model.PreferredMusicArtist;
import java.util.List;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public interface PreferredMusicArtistsModule extends UsingUri {
    ApiResult<List<PreferredMusicArtist>, CommonCode> getPreferredMusicArtists();

    ApiResult<List<PreferredMusicArtist>, CommonCode> getPreferredMusicArtists(long j10);

    ApiResult<List<PreferredMusicArtist>, CommonCode> getPreferredMusicArtistsForAllConditions();

    ApiResult<List<PreferredMusicArtist>, CommonCode> getPreferredMusicArtistsForTimeRange(long j10);

    ApiResult<List<PreferredMusicArtist>, CommonCode> getPreferredMusicArtistsForTpoContext(TpoContext tpoContext);

    ApiResult<BroadcastReceiver, CommonCode> registerListener(a aVar);
}
