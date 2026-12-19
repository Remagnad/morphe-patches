package l8;

import android.content.Context;
import android.view.Window;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.HoneyWindowController;
import gi.k;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class h implements HoneyWindowController, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f16765e = "HoneyWindowController";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HashMap f16766h = new HashMap();

    @Inject
    public h() {
    }

    @Override // com.honeyspace.sdk.HoneyWindowController
    public final void clearWindowInfo(Context context) {
        k.m(context, "context");
        this.f16766h.remove(Integer.valueOf(context.hashCode()));
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16765e;
    }

    @Override // com.honeyspace.sdk.HoneyWindowController
    public final Window getWindowInfo(Context context) {
        k.m(context, "context");
        WeakReference weakReference = (WeakReference) this.f16766h.get(Integer.valueOf(ContextExtensionKt.getHomeContext(context).hashCode()));
        if (weakReference != null) {
            return (Window) weakReference.get();
        }
        return null;
    }

    @Override // com.honeyspace.sdk.HoneyWindowController
    public final WindowManager.LayoutParams getWindowLayoutParam(Context context) {
        Window window;
        k.m(context, "context");
        Context homeContext = ContextExtensionKt.getHomeContext(context);
        HashMap map = this.f16766h;
        WeakReference weakReference = (WeakReference) map.get(Integer.valueOf(homeContext.hashCode()));
        LogTagBuildersKt.info(this, "windowMap[it.hashCode()]?.get()=" + (weakReference != null ? (Window) weakReference.get() : null));
        WeakReference weakReference2 = (WeakReference) map.get(Integer.valueOf(homeContext.hashCode()));
        if (weakReference2 == null || (window = (Window) weakReference2.get()) == null) {
            return null;
        }
        return window.getAttributes();
    }

    @Override // com.honeyspace.sdk.HoneyWindowController
    public final void setWindowInfo(Context context, Window window) {
        WindowInsetsController windowInsetsController;
        k.m(context, "context");
        k.m(window, "window");
        if (k.d(context, ContextExtensionKt.getHomeContext(context)) && (windowInsetsController = window.getDecorView().getWindowInsetsController()) != null) {
            windowInsetsController.setSystemBarsBehavior(2);
        }
        this.f16766h.put(Integer.valueOf(context.hashCode()), new WeakReference(window));
    }

    @Override // com.honeyspace.sdk.HoneyWindowController
    public final void setWindowLayoutParam(Context context, WindowManager.LayoutParams layoutParams) {
        k.m(context, "context");
        k.m(layoutParams, "layoutParams");
        LogTagBuildersKt.info(this, "setWindowLayoutParam layoutParams=" + layoutParams);
        WeakReference weakReference = (WeakReference) this.f16766h.get(Integer.valueOf(ContextExtensionKt.getHomeContext(context).hashCode()));
        Window window = weakReference != null ? (Window) weakReference.get() : null;
        if (window == null) {
            return;
        }
        window.setAttributes(layoutParams);
    }
}
