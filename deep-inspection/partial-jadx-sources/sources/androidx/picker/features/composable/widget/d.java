package androidx.picker.features.composable.widget;

import com.sec.android.app.launcher.R;
import e2.e;

/* JADX INFO: loaded from: classes.dex */
public enum d implements e {
    Switch(R.layout.picker_app_composable_frame_switch, ComposableSwitchViewHolder.class),
    AllAppsSwitch(R.layout.picker_app_composable_frame_switch, ComposableAllAppSwitchViewHolder.class),
    Action(R.layout.picker_app_composable_frame_actionbutton, ComposableActionViewHolder.class),
    Expander(R.layout.picker_app_composable_frame_expander, ComposableExpanderViewHolder.class);


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f2313e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Class f2314h;

    d(int i6, Class cls) {
        this.f2313e = i6;
        this.f2314h = cls;
    }

    @Override // e2.e
    public final int a() {
        return this.f2313e;
    }

    @Override // e2.e
    public final Class b() {
        return this.f2314h;
    }
}
