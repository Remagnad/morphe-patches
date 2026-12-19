package com.android.systemui.unfold.config;

import android.content.res.Resources;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import mm.d;
import um.a;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class ResourceUnfoldTransitionConfig implements UnfoldTransitionConfig {
    private final d isEnabled$delegate = k.G(AnonymousClass2.INSTANCE);
    private final d isHingeAngleEnabled$delegate = k.G(C01302.INSTANCE);
    private final d halfFoldedTimeoutMillis$delegate = k.G(ResourceUnfoldTransitionConfig$halfFoldedTimeoutMillis$2.INSTANCE);

    /* JADX INFO: renamed from: com.android.systemui.unfold.config.ResourceUnfoldTransitionConfig$isEnabled$2, reason: invalid class name */
    public static final class AnonymousClass2 extends kotlin.jvm.internal.k implements a {
        public static final AnonymousClass2 INSTANCE = new AnonymousClass2();

        public AnonymousClass2() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final Boolean mo181invoke() {
            return Boolean.valueOf(Resources.getSystem().getBoolean(Resources.getSystem().getIdentifier("config_unfoldTransitionEnabled", "bool", "android")));
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.unfold.config.ResourceUnfoldTransitionConfig$isHingeAngleEnabled$2, reason: invalid class name and case insensitive filesystem */
    public static final class C01302 extends kotlin.jvm.internal.k implements a {
        public static final C01302 INSTANCE = new C01302();

        public C01302() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final Boolean mo181invoke() {
            return Boolean.valueOf(Resources.getSystem().getBoolean(Resources.getSystem().getIdentifier("config_unfoldTransitionHingeAngle", "bool", "android")));
        }
    }

    @Inject
    public ResourceUnfoldTransitionConfig() {
    }

    @Override // com.android.systemui.unfold.config.UnfoldTransitionConfig
    public int getHalfFoldedTimeoutMillis() {
        return ((Number) this.halfFoldedTimeoutMillis$delegate.getValue()).intValue();
    }

    @Override // com.android.systemui.unfold.config.UnfoldTransitionConfig
    public boolean isEnabled() {
        return ((Boolean) this.isEnabled$delegate.getValue()).booleanValue();
    }

    @Override // com.android.systemui.unfold.config.UnfoldTransitionConfig
    public boolean isHingeAngleEnabled() {
        return ((Boolean) this.isHingeAngleEnabled$delegate.getValue()).booleanValue();
    }
}
