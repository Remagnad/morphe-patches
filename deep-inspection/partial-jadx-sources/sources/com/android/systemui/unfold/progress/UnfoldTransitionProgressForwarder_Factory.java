package com.android.systemui.unfold.progress;

import dagger.internal.Factory;

/* JADX INFO: loaded from: classes.dex */
public final class UnfoldTransitionProgressForwarder_Factory implements Factory<UnfoldTransitionProgressForwarder> {

    public static final class InstanceHolder {
        private static final UnfoldTransitionProgressForwarder_Factory INSTANCE = new UnfoldTransitionProgressForwarder_Factory();

        private InstanceHolder() {
        }
    }

    public static UnfoldTransitionProgressForwarder_Factory create() {
        return InstanceHolder.INSTANCE;
    }

    public static UnfoldTransitionProgressForwarder newInstance() {
        return new UnfoldTransitionProgressForwarder();
    }

    @Override // javax.inject.Provider
    public UnfoldTransitionProgressForwarder get() {
        return newInstance();
    }
}
