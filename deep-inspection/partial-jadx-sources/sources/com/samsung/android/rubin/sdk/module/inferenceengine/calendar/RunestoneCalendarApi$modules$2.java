package com.samsung.android.rubin.sdk.module.inferenceengine.calendar;

import com.samsung.android.rubin.sdk.module.inferenceengine.calendar.calendarevent.CalendarEventModule;
import java.util.List;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneCalendarApi$modules$2 extends k implements a {
    final /* synthetic */ RunestoneCalendarApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneCalendarApi$modules$2(RunestoneCalendarApi runestoneCalendarApi) {
        super(0);
        this.this$0 = runestoneCalendarApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<CalendarEventModule> mo181invoke() {
        return uh.a.O(this.this$0.calendarEventModule);
    }
}
