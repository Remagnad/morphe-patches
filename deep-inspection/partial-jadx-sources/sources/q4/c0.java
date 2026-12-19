package q4;

import android.content.ComponentName;
import com.honeyspace.sdk.source.ExternalMethodEvent;

/* JADX INFO: loaded from: classes.dex */
public final class c0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ComponentName f20511a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f20512b;

    public c0(ComponentName componentName, String str) {
        gi.k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        gi.k.m(str, "appName");
        this.f20511a = componentName;
        this.f20512b = str;
    }
}
