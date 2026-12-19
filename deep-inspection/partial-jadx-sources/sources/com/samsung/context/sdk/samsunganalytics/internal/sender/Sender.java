package com.samsung.context.sdk.samsunganalytics.internal.sender;

import android.content.Context;
import com.samsung.context.sdk.samsunganalytics.Configuration;
import com.samsung.context.sdk.samsunganalytics.internal.sender.DLS.DLSLogSender;
import com.samsung.context.sdk.samsunganalytics.internal.sender.DMA.DMALogSender;
import com.samsung.context.sdk.samsunganalytics.internal.util.Debug;
import com.samsung.context.sdk.samsunganalytics.internal.util.Utils;

/* JADX INFO: loaded from: classes2.dex */
public class Sender {
    private static Configuration configuration;
    private static LogSender logSender;

    public static LogSender get(Context context, int i6, Configuration configuration2) {
        if (logSender == null || Utils.isTcTypeChanged(context, configuration, configuration2)) {
            synchronized (Sender.class) {
                if (Utils.isTcTypeChanged(context, configuration, configuration2)) {
                    logSender = SenderHolder.getInstance(configuration2);
                    configuration = configuration2;
                }
                if (logSender == null) {
                    if (i6 == 0) {
                        logSender = new DLSLogSender(context, configuration2);
                    } else if (i6 == 2 || i6 == 3) {
                        logSender = new DMALogSender(context, configuration2);
                    } else {
                        Debug.logwingE("Sender type is invalid : " + i6);
                    }
                    SenderHolder.putInstance(logSender, configuration2);
                    configuration = configuration2;
                }
            }
        }
        return logSender;
    }
}
