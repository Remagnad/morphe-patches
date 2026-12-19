package com.honeyspace.sdk.source;

import com.android.wm.shell.util.GroupedRecentTaskInfo;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public interface RecentTaskDataSource {

    public static final class DefaultImpls {
        public static /* synthetic */ Object getRecentTaskData$default(RecentTaskDataSource recentTaskDataSource, boolean z2, Continuation continuation, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getRecentTaskData");
            }
            if ((i6 & 1) != 0) {
                z2 = false;
            }
            return recentTaskDataSource.getRecentTaskData(z2, continuation);
        }
    }

    StateFlow<List<GroupedRecentTaskInfo>> getCachedList();

    Object getRecentTaskData(boolean z2, Continuation<? super List<? extends GroupedRecentTaskInfo>> continuation);
}
