package com.android.wm.shell.util;

import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.Looper;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.support.v4.media.e;
import android.util.Log;
import android.util.SparseArray;
import com.honeyspace.common.performance.BinderChecker;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class SplitScreenProxyMessenger {
    public static final int GET_RECENT_TASKS = 1000;
    public static final String KEY_RECENT_TASKS_FLAG = "recent_tasks_flag";
    public static final String KEY_RECENT_TASKS_MAX = "recent_tasks_max";
    public static final String KEY_RESPONSE = "response";
    public static final String KEY_USERID = "userid";
    private static final String TAG = "SplitScreenProxyMessenger";
    private static final int TIMEOUT_SECONDS = 10;
    private static HandlerThread sHandlerThread;
    private static int sMessageId;
    private static Messenger sMyMessenger;
    private final Messenger mTargetMessenger;
    private static final Object sInstanceLock = new Object();
    private static final Object sMessageIdLock = new Object();
    private static final SparseArray<CountDownLatch> sLockArray = new SparseArray<>();
    private static final SparseArray<Bundle> sMsgDataArray = new SparseArray<>();

    public class MessageHandler extends Handler {
        public MessageHandler(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            int i6 = message.arg1;
            Log.d(SplitScreenProxyMessenger.TAG, "Return msgId=" + i6);
            SplitScreenProxyMessenger.this.setResponse(message, i6);
            SplitScreenProxyMessenger.this.countDownLatch(i6);
        }
    }

    public SplitScreenProxyMessenger(IBinder iBinder) {
        String str = TAG;
        Log.d(str, "Constructor");
        synchronized (sInstanceLock) {
            if (sHandlerThread == null) {
                Log.d(str, "Start HandlerThread");
                HandlerThread handlerThread = new HandlerThread("SplitScreenProxy");
                sHandlerThread = handlerThread;
                handlerThread.start();
                sMyMessenger = new Messenger(new MessageHandler(sHandlerThread.getLooper()));
            }
        }
        this.mTargetMessenger = new Messenger(iBinder);
    }

    private void awaitLatch(int i6) {
        CountDownLatch countDownLatch = new CountDownLatch(1);
        SparseArray<CountDownLatch> sparseArray = sLockArray;
        synchronized (sparseArray) {
            sparseArray.put(i6, countDownLatch);
        }
        try {
            Log.d(TAG, "await=" + i6);
            countDownLatch.await(10L, TimeUnit.SECONDS);
        } catch (InterruptedException e3) {
            Log.d(TAG, "TimeOut=" + e3);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void countDownLatch(int i6) {
        String str = TAG;
        Log.d(str, "countDown=" + i6);
        SparseArray<CountDownLatch> sparseArray = sLockArray;
        synchronized (sparseArray) {
            try {
                CountDownLatch countDownLatch = sparseArray.get(i6);
                if (countDownLatch == null) {
                    Log.d(str, "latch is null");
                } else {
                    sparseArray.delete(i6);
                    countDownLatch.countDown();
                }
            } catch (Exception unused) {
            }
        }
    }

    private int getNextMessageId() {
        int i6;
        synchronized (sMessageIdLock) {
            i6 = sMessageId;
            if (i6 == Integer.MAX_VALUE) {
                sMessageId = 0;
            } else {
                sMessageId = i6 + 1;
            }
        }
        return i6;
    }

    private Bundle getResponse(int i6) {
        Bundle bundle;
        SparseArray<Bundle> sparseArray = sMsgDataArray;
        synchronized (sparseArray) {
            bundle = sparseArray.get(i6);
            sparseArray.delete(i6);
        }
        return bundle;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setResponse(Message message, int i6) {
        SparseArray<Bundle> sparseArray = sMsgDataArray;
        synchronized (sparseArray) {
            sparseArray.put(i6, message.getData());
        }
    }

    public GroupedRecentTaskInfo[] getRecentTasks(int i6, int i10, int i11) throws RemoteException {
        String str = TAG;
        StringBuilder sbS = e.s("getRecentTasks=", i6, BinderChecker.LINE_PREFIX, i10, BinderChecker.LINE_PREFIX);
        sbS.append(i11);
        Log.d(str, sbS.toString());
        int nextMessageId = getNextMessageId();
        Message messageObtain = Message.obtain(null, 1000, nextMessageId, 0);
        messageObtain.replyTo = sMyMessenger;
        Bundle bundle = new Bundle();
        bundle.putInt(KEY_RECENT_TASKS_MAX, i6);
        bundle.putInt(KEY_RECENT_TASKS_FLAG, i10);
        bundle.putInt("userid", i11);
        messageObtain.setData(bundle);
        send(messageObtain);
        awaitLatch(nextMessageId);
        try {
            Bundle response = getResponse(nextMessageId);
            if (response == null) {
                Log.d(str, "response is null");
                return null;
            }
            response.setClassLoader(GroupedRecentTaskInfo.class.getClassLoader());
            return (GroupedRecentTaskInfo[]) response.getParcelableArray(KEY_RESPONSE, GroupedRecentTaskInfo.class);
        } catch (Exception e3) {
            Log.d(TAG, "Parcel error =" + e3);
            return null;
        }
    }

    public void send(Message message) throws RemoteException {
        Log.d(TAG, "send");
        this.mTargetMessenger.send(message);
    }
}
