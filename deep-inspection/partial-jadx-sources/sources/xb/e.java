package xb;

import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.homescreen.presentation.HomeView;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends GestureDetector.SimpleOnGestureListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final um.a f25312e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public MotionEvent f25313h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HomeView f25314i;

    public e(HomeView homeView, n nVar) {
        this.f25314i = homeView;
        this.f25312e = nVar;
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
    public final boolean onDoubleTap(MotionEvent motionEvent) {
        gi.k.m(motionEvent, "e");
        LogTagBuildersKt.info(this.f25314i, "onDoubleTap");
        this.f25313h = motionEvent;
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x008f  */
    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
    public final boolean onDoubleTapEvent(MotionEvent motionEvent) {
        gi.k.m(motionEvent, "event");
        boolean z2 = true;
        if (motionEvent.getAction() == 1) {
            boolean zBooleanValue = ((Boolean) this.f25312e.mo181invoke()).booleanValue();
            HomeView homeView = this.f25314i;
            if (zBooleanValue) {
                LogTagBuildersKt.info(homeView, "isValidDoubleTap : in gesture event");
            } else {
                long eventTime = motionEvent.getEventTime();
                MotionEvent motionEvent2 = this.f25313h;
                gi.k.j(motionEvent2);
                long eventTime2 = eventTime - motionEvent2.getEventTime();
                long scaledDoubleTapSlop = ViewConfiguration.get(homeView.getContext()).getScaledDoubleTapSlop();
                if (eventTime2 > 300) {
                    LogTagBuildersKt.info(homeView, "isValidDoubleTap time out double tap");
                } else {
                    MotionEvent motionEvent3 = this.f25313h;
                    gi.k.j(motionEvent3);
                    int x2 = (int) (motionEvent3.getX() - motionEvent.getX());
                    MotionEvent motionEvent4 = this.f25313h;
                    gi.k.j(motionEvent4);
                    int y2 = (int) (motionEvent4.getY() - motionEvent.getY());
                    MotionEvent motionEvent5 = this.f25313h;
                    gi.k.j(motionEvent5);
                    if ((y2 * y2) + (x2 * x2) >= ((motionEvent5.getFlags() & 8) != 0 ? 0L : scaledDoubleTapSlop * scaledDoubleTapSlop)) {
                        LogTagBuildersKt.info(homeView, "isValidDoubleTap : touch slop exceed");
                    } else if (z2) {
                        homeView.g();
                    }
                }
            }
            z2 = false;
            if (z2) {
                homeView.g();
            }
        }
        return false;
    }
}
