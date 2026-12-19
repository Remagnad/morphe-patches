package com.samsung.app.honeyspace.edge.controller.traystate;

import android.content.Context;
import android.os.IBinder;
import android.util.Log;
import android.view.InputEvent;
import android.view.MotionEvent;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public class InjectorReflection {
    private static final String TAG = "Edge.InjectorReflection";
    private final IBinder mBinder;
    private final Context mContext;
    private MotionEvent mDownEvent;
    private int mDownX;
    private int mDownY;
    private boolean mIsInjected;
    private final ArrayList<InputEvent> mMotionEvents = new ArrayList<>();
    private ek.b mSpenGestureManagerReflection;

    public InjectorReflection(Context context, IBinder iBinder) {
        this.mBinder = iBinder;
        this.mContext = context;
        try {
            this.mSpenGestureManagerReflection = new ek.b();
        } catch (NoClassDefFoundError e3) {
            e3.printStackTrace();
        }
    }

    public void forceInject(MotionEvent motionEvent) {
        synchronized (this) {
            MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
            try {
                try {
                    motionEventObtain.setLocation(motionEventObtain.getRawX(), motionEventObtain.getRawY());
                    this.mMotionEvents.clear();
                    this.mMotionEvents.add(motionEventObtain);
                    ek.b bVar = this.mSpenGestureManagerReflection;
                    if (bVar != null) {
                        int i6 = this.mDownX;
                        int i10 = this.mDownY;
                        ArrayList<InputEvent> arrayList = this.mMotionEvents;
                        IBinder iBinder = this.mBinder;
                        bk.b bVarA = tm.a.A();
                        Context context = this.mContext;
                        this.mSpenGestureManagerReflection.getClass();
                        bVar.b(i6, i10, arrayList, iBinder, bVarA.c(context, ek.b.a(context)));
                    }
                    if (!this.mIsInjected) {
                        Log.i(TAG, "forceInject :" + motionEventObtain);
                        this.mIsInjected = true;
                    }
                } catch (Exception e3) {
                    Log.e(TAG, "forceInject error :" + e3);
                    if (motionEventObtain != null) {
                    }
                }
                motionEventObtain.recycle();
            } catch (Throwable th2) {
                if (motionEventObtain != null) {
                    motionEventObtain.recycle();
                }
                throw th2;
            }
        }
    }

    public void inject(MotionEvent motionEvent) {
        MotionEvent motionEvent2;
        synchronized (this) {
            if (!this.mIsInjected && (motionEvent2 = this.mDownEvent) != null) {
                forceInject(motionEvent2);
            }
            forceInject(motionEvent);
        }
    }

    public void setDownEvent(MotionEvent motionEvent) {
        Log.i(TAG, "setDownEvent :" + motionEvent);
        this.mIsInjected = false;
        this.mDownEvent = MotionEvent.obtain(motionEvent);
        this.mDownX = (int) motionEvent.getRawX();
        this.mDownY = (int) motionEvent.getRawY();
    }
}
