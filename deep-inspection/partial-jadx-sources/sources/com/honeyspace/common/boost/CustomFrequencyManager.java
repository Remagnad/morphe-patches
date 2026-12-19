package com.honeyspace.common.boost;

import android.content.Context;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.lang.reflect.Method;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.jvm.internal.f;
import mm.d;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class CustomFrequencyManager implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final String SERVICE = "CustomFrequencyManagerService";
    private static final String SET_GPIS_HINT_METHOD = "setGpisHint";
    private final d customFreqManager$delegate;
    private final d methodSetGpisHint$delegate;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    @Inject
    public CustomFrequencyManager(@ApplicationContext Context context) {
        k.m(context, "context");
        this.tag = "CustomFrequencyManager";
        this.customFreqManager$delegate = k.G(new CustomFrequencyManager$customFreqManager$2(this, context));
        this.methodSetGpisHint$delegate = k.G(new CustomFrequencyManager$methodSetGpisHint$2(this));
    }

    private final Object getCustomFreqManager() {
        this.customFreqManager$delegate.getValue();
        return n.f17980a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Method getDeclaredMethodSetGpisHint() {
        Method declaredMethod = null;
        try {
            Object customFreqManager = getCustomFreqManager();
            declaredMethod = customFreqManager != null ? customFreqManager.getClass().getDeclaredMethod(SET_GPIS_HINT_METHOD, Boolean.TYPE) : null;
            if (declaredMethod != null) {
                declaredMethod.setAccessible(true);
            }
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "not support gpis hint: " + e3);
        }
        return declaredMethod;
    }

    private final Method getMethodSetGpisHint() {
        return (Method) this.methodSetGpisHint$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void getSystemService(Context context) {
        context.getSystemService(SERVICE);
    }

    public final void enableGpisHint(boolean z2) {
        try {
            LogTagBuildersKt.info(this, "enableGpisHint: " + z2);
            Method methodSetGpisHint = getMethodSetGpisHint();
            if (methodSetGpisHint != null) {
                methodSetGpisHint.invoke(getCustomFreqManager(), Boolean.valueOf(z2));
            }
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "Fail to set gpis hint: " + e3);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }
}
