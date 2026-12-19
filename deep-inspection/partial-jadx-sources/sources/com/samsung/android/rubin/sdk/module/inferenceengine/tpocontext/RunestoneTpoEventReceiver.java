package com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext;

import com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext.model.TpoContextEvent;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public interface RunestoneTpoEventReceiver {
    void onReceived(TpoContextEvent tpoContextEvent, List<TpoContextEvent> list);
}
