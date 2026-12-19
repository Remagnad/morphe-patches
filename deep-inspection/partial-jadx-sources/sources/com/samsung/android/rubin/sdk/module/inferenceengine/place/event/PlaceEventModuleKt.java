package com.samsung.android.rubin.sdk.module.inferenceengine.place.event;

import java.util.List;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class PlaceEventModuleKt {
    public static final String COUNTRY_EVENT_COMMAND_LAST = "LAST";
    private static final List<Class<? extends PlaceEventModule>> placeEventModules = a.P(V10PlaceEventModule.class, V35PlaceEventModule.class);

    public static final List<Class<? extends PlaceEventModule>> getPlaceEventModules() {
        return placeEventModules;
    }
}
