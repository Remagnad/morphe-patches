package zi;

import android.app.Dialog;
import android.content.Context;
import android.os.Bundle;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.reflection.WindowManagerLayoutParamReflection;
import com.honeyspace.transition.data.AppTransitionParams;
import gi.k;
import yi.m;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends Dialog implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f26393e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f26394h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public m f26395i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public View.OnTouchListener f26396j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f26397k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f26398l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(Context context, int i6, boolean z2) {
        super(context, i6);
        k.m(context, "context");
        this.f26393e = z2;
        this.f26394h = "AppsEdge.FolderDialog";
        this.f26397k = -2;
        this.f26398l = -2;
    }

    public abstract void a(View view);

    public final void b() {
        Window window = getWindow();
        if (window != null) {
            WindowManager.LayoutParams attributes = window.getAttributes();
            if (attributes != null) {
                if (this.f26393e) {
                    attributes.type = new WindowManagerLayoutParamReflection().getTypeEdgeOverlay();
                }
                window.setFlags(AppTransitionParams.TransitionParams.FLAG_ALPHA, AppTransitionParams.TransitionParams.FLAG_ALPHA);
                attributes.format = -3;
                attributes.token = null;
                attributes.windowAnimations = 0;
                attributes.setFitInsetsTypes(0);
                attributes.softInputMode = 48;
                attributes.layoutInDisplayCutoutMode = 3;
            }
            window.setStatusBarColor(0);
            window.setNavigationBarColor(0);
            window.setNavigationBarContrastEnforced(false);
            window.setDecorFitsSystemWindows(false);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f26394h;
    }

    @Override // android.app.Dialog
    public final void onBackPressed() {
        m mVar = this.f26395i;
        if (mVar != null) {
            ((yi.d) mVar).f26127a.mo181invoke();
        } else {
            LogTagBuildersKt.info(this, "Listener is null..");
            throw new IllegalStateException("kotlin.Unit");
        }
    }

    @Override // android.app.Dialog
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        b();
    }
}
