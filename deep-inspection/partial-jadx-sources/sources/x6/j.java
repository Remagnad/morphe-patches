package x6;

/* JADX INFO: loaded from: classes.dex */
public abstract class j {
    public static final int DISMISS_EVENT_ACTION = 1;
    public static final int DISMISS_EVENT_CONSECUTIVE = 4;
    public static final int DISMISS_EVENT_MANUAL = 3;
    public static final int DISMISS_EVENT_SWIPE = 0;
    public static final int DISMISS_EVENT_TIMEOUT = 2;

    public abstract void onDismissed(Object obj, int i6);

    public void onShown(Object obj) {
    }
}
