package com.honeyspace.ui.honeypots.homescreen.pageedit;

import android.content.Context;
import android.content.Intent;
import android.util.AttributeSet;
import android.view.View;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.transition.data.AppTransitionParams;
import dagger.hilt.EntryPoints;
import gi.k;
import mm.j;
import r9.b;
import wb.a;
import wb.c;

/* JADX INFO: loaded from: classes2.dex */
public final class HomeSettingButton extends c {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f6887j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneyGeneratedComponentManager f6888k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final j f6889l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final j f6890m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Intent f6891n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HomeSettingButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6887j = SALogging.Constants.Event.EDIT_ENTER_SETTINGS;
        this.f6888k = ((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(context.getApplicationContext(), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent();
        this.f6889l = k.G(new a(this));
        this.f6890m = k.G(new b(22, this));
        Intent intent = new Intent();
        intent.setClassName(context, ComponentConstants.HOMESCREEN_SETTING_CLASS);
        Intent intentAddFlags = intent.addFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
        k.l(intentAddFlags, "Intent().run {\n        s…CTIVITY_CLEAR_TASK)\n    }");
        this.f6891n = intentAddFlags;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final wb.b getHomeSettingButtonEntrypoint() {
        return (wb.b) this.f6889l.getValue();
    }

    private final HoneyScreenManager getHoneyScreenManager() {
        return (HoneyScreenManager) this.f6890m.getValue();
    }

    @Override // wb.c
    public String getClickEventId() {
        return this.f6887j;
    }

    public final HoneyGeneratedComponentManager<HoneySpaceComponent> getComponentManager() {
        return this.f6888k;
    }

    @Override // wb.c
    public final void onClick(View view) {
        k.m(view, "v");
        getContext().startActivity(this.f6891n);
        getHoneyScreenManager().setPreviousState(HomeScreen.Edit.INSTANCE);
    }
}
