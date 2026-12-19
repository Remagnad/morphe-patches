package com.google.api.client.googleapis.notifications;

import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public interface UnparsedNotificationCallback extends Serializable {
    void onNotification(StoredChannel storedChannel, UnparsedNotification unparsedNotification);
}
