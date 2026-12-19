package com.honeyspace.transition.utils;

import android.app.ActivityOptions;
import android.os.Bundle;
import com.honeyspace.common.constants.ParserConstants;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class ActivityOptionsWrapper {
    private final RunnableList onEndCallback;
    private final ActivityOptions options;

    public ActivityOptionsWrapper(ActivityOptions activityOptions, RunnableList runnableList) {
        k.m(activityOptions, ParserConstants.ATTR_OPTIONS);
        k.m(runnableList, "onEndCallback");
        this.options = activityOptions;
        this.onEndCallback = runnableList;
    }

    public final ActivityOptions getOptions() {
        return this.options;
    }

    public final Bundle toBundle() {
        Bundle bundle = this.options.toBundle();
        k.l(bundle, "options.toBundle()");
        return bundle;
    }
}
