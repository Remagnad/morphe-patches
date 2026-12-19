package com.honeyspace.sdk.source;

import com.honeyspace.sdk.source.entity.TaskbarEvent;
import kotlinx.coroutines.flow.Flow;

/* JADX INFO: loaded from: classes.dex */
public interface TaskbarEventSource {
    Flow<TaskbarEvent> getTaskbarEvent();
}
