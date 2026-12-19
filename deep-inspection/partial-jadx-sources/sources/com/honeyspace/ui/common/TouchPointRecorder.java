package com.honeyspace.ui.common;

import android.graphics.PointF;
import android.os.SystemClock;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class TouchPointRecorder {
    private PointF first;
    private StringBuilder history;
    private PointF last;
    private long startTime;

    public TouchPointRecorder(PointF pointF, PointF pointF2) {
        k.m(pointF, "first");
        k.m(pointF2, "last");
        this.first = pointF;
        this.last = pointF2;
        this.history = new StringBuilder();
    }

    private final void saveHistory(float f10, float f11, long j10) {
        StringBuilder sb2 = this.history;
        sb2.append(f10);
        sb2.append(',');
        sb2.append(f11);
        sb2.append(',');
        sb2.append(j10 - this.startTime);
        sb2.append("ms");
        sb2.append('|');
    }

    public final void clear() {
        this.first.set(0.0f, 0.0f);
        this.last.set(0.0f, 0.0f);
        this.startTime = 0L;
        StringBuilder sb2 = this.history;
        k.m(sb2, "<this>");
        sb2.setLength(0);
    }

    public final float getDeltaX() {
        return this.last.x - this.first.x;
    }

    public final float getDeltaY() {
        return this.last.y - this.first.y;
    }

    public final StringBuilder getHistory() {
        return this.history;
    }

    public final float getLastX() {
        return this.last.x;
    }

    public final float getLastY() {
        return this.last.y;
    }

    public final long getStartTime() {
        return this.startTime;
    }

    public final void setFirst(float f10, float f11) {
        this.first.set(f10, f11);
        this.last.set(f10, f11);
        long jUptimeMillis = SystemClock.uptimeMillis();
        this.startTime = jUptimeMillis;
        saveHistory(f10, f11, jUptimeMillis);
    }

    public final void setHistory(StringBuilder sb2) {
        k.m(sb2, "<set-?>");
        this.history = sb2;
    }

    public final void setStartTime(long j10) {
        this.startTime = j10;
    }

    public String toString() {
        String string = this.history.toString();
        k.l(string, "history.toString()");
        return string;
    }

    public final void updateLast(float f10, float f11) {
        PointF pointF = this.last;
        pointF.x = f10;
        pointF.y = f11;
        saveHistory(f10, f11, SystemClock.uptimeMillis());
    }

    public /* synthetic */ TouchPointRecorder(PointF pointF, PointF pointF2, int i6, kotlin.jvm.internal.f fVar) {
        this(pointF, (i6 & 2) != 0 ? pointF : pointF2);
    }
}
